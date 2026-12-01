#!/usr/bin/env python3
"""Record a real Android emulator display while ADB scripts app interactions."""

import argparse
import hashlib
import json
import re
import subprocess
import sys
import time
import xml.etree.ElementTree as ET
from pathlib import Path


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--serial", help="Defaults to the only running Android emulator")
    parser.add_argument("--output", "--output-dir", dest="output_dir", default="artifacts")
    args = parser.parse_args()
    if not args.serial:
        devices = subprocess.run(["adb", "devices"], capture_output=True, text=True,
                                 timeout=10, check=True).stdout
        serials = re.findall(r"^(emulator-\d+)\s+device$", devices, re.MULTILINE)
        if len(serials) != 1:
            parser.error("Pass --serial when there is not exactly one running emulator")
        args.serial = serials[0]
    output = Path(args.output_dir)
    output.mkdir(parents=True, exist_ok=True)
    adb_prefix = ["adb", "-s", args.serial]
    package = "com.example.islami"
    remote_video = "/sdcard/islami-android-emulator-scripted.mp4"
    local_video = output / "islami-android-emulator-scripted.mp4"
    start = time.monotonic()
    deadline = start + 180
    recorder = None
    recorder_pid = None
    recording_start = None
    receipt = {
        "capture": "Android adb shell screenrecord; unmodified emulator display",
        "interaction": "Scripted ADB taps, not a student's manual demonstration",
        "serial": args.serial,
        "package": package,
        "verified_states": [],
        "success": False,
    }

    def adb(*parts, timeout=15):
        remaining = deadline - time.monotonic()
        if remaining <= 0:
            raise TimeoutError("The 180-second session budget was exceeded")
        result = subprocess.run(adb_prefix + list(parts), capture_output=True,
                                text=True, timeout=min(timeout, remaining),
                                check=True)
        return result.stdout.strip()

    def assert_recording():
        if recorder is not None:
            if recorder.poll() is not None:
                raise RuntimeError("screenrecord stopped before the demonstration finished")
            if time.monotonic() - recording_start > 108:
                raise TimeoutError("The demonstration exceeded the recording budget")

    def tree():
        assert_recording()
        adb("shell", "uiautomator", "dump", "/sdcard/islami-review-window.xml")
        xml = adb("exec-out", "cat", "/sdcard/islami-review-window.xml")
        root = ET.fromstring(xml)
        if not any(n.get("package") == package for n in root.iter("node")):
            raise RuntimeError("The target app is not present in the UI hierarchy")
        return root, xml

    def label(node):
        value = " ".join((node.get("text", ""), node.get("content-desc", "")))
        return " ".join(re.sub(r"[\u200e\u200f\u202a-\u202e\u2066-\u2069]", "", value).split())

    def find(root, text, exact=False):
        return [n for n in root.iter("node")
                if (label(n) == text if exact else text in label(n))
                and n.get("package") == package]

    def center(node):
        numbers = [int(n) for n in re.findall(r"\d+", node.get("bounds", ""))]
        if len(numbers) != 4:
            raise RuntimeError("The UI node has no usable on-screen bounds")
        x1, y1, x2, y2 = numbers
        if x2 <= x1 or y2 <= y1:
            raise RuntimeError("The UI node is not visible")
        return (x1 + x2) // 2, (y1 + y2) // 2

    def tap(node):
        assert_recording()
        x, y = center(node)
        adb("shell", "input", "tap", str(x), str(y))

    def verify(name, predicate):
        limit = time.monotonic() + 14
        last_xml = ""
        while time.monotonic() < limit:
            root, last_xml = tree()
            if predicate(root):
                (output / f"{name}.xml").write_text(last_xml, encoding="utf-8")
                receipt["verified_states"].append(name)
                print(f"{time.monotonic() - start:5.1f}s  verified {name}", flush=True)
                return root
            time.sleep(0.35)
        (output / "unexpected-ui.xml").write_text(last_xml, encoding="utf-8")
        raise RuntimeError(f"Expected UI state was not observed: {name}")

    titles = ["Welcome To Islmi App", "Welcome To Islami", "Reading the Quran",
              "Bearish", "Holy Quran Radio"]

    def page(number, suffix=""):
        return verify(f"page-{number}{suffix}", lambda root:
                      bool(find(root, f"Page {number} of 5"))
                      and bool(find(root, titles[number - 1], exact=True)))

    def button(root, name):
        nodes = find(root, name, exact=True)
        if len(nodes) != 1:
            raise RuntimeError(f"Expected one visible {name!r} button, found {len(nodes)}")
        tap(nodes[0])
        time.sleep(0.55)

    def sebha(count, dhikr):
        def matches(root):
            nodes = find(root, "سبّح")
            return any(dhikr in label(n) and re.search(rf"(?<!\d){count}(?!\d)", label(n))
                       for n in nodes)
        root = verify(f"sebha-{len(receipt['verified_states'])}-{count}", matches)
        nodes = find(root, "سبّح")
        if len(nodes) != 1:
            raise RuntimeError("Expected one visible Sebha tap area")
        return nodes[0]

    try:
        if adb("shell", "getprop", "ro.kernel.qemu") != "1":
            raise RuntimeError("This script expects an Android emulator, not a physical device")
        receipt["android_version"] = adb("shell", "getprop", "ro.build.version.release")
        receipt["device_model"] = adb("shell", "getprop", "ro.product.model")
        existing = subprocess.run(adb_prefix + ["shell", "pidof", "screenrecord"],
                                  capture_output=True, text=True, timeout=10)
        if existing.stdout.strip():
            raise RuntimeError("Another screen recording is already running")
        adb("shell", "am", "force-stop", package)
        adb("shell", "am", "start", "-W", "-n", package + "/.MainActivity", timeout=25)
        root = page(1)
        with (output / "screenrecord.log").open("w", encoding="utf-8") as log:
            recorder = subprocess.Popen(adb_prefix + ["shell", "screenrecord", "--time-limit", "115",
                                        "--bit-rate", "4000000", remote_video], stdout=log, stderr=log)
            recording_start = time.monotonic()
            time.sleep(0.8)
            pids = adb("shell", "pidof", "screenrecord").split()
            if len(pids) != 1 or not pids[0].isdigit():
                raise RuntimeError("Could not identify this screenrecord process")
            recorder_pid = pids[0]
            time.sleep(2)
            for number in range(2, 6):
                button(root, "Next")
                root = page(number)
                time.sleep(2)
                if number == 3:
                    button(root, "Back")
                    root = page(2, "-back")
                    time.sleep(1)
                    button(root, "Next")
                    root = page(3, "-return")
            button(root, "Finish")
            beads = sebha(0, "سبحان الله")
            time.sleep(2)
            tap(beads)
            beads = sebha(1, "سبحان الله")
            time.sleep(1)
            for _ in range(32):
                tap(beads)
                time.sleep(0.2)
            beads = sebha(33, "سبحان الله")
            time.sleep(2)
            tap(beads)
            sebha(1, "الحمد لله")
            time.sleep(3)
            assert_recording()
            receipt["success"] = True
    except Exception as exc:
        receipt["error"] = str(exc)
        print(f"Recording failed: {exc}", file=sys.stderr, flush=True)
    finally:
        if recorder_pid:
            subprocess.run(adb_prefix + ["shell", "kill", "-2", recorder_pid],
                           capture_output=True, timeout=10, check=False)
        if recorder:
            try:
                recorder.wait(timeout=15)
            except subprocess.TimeoutExpired:
                recorder.terminate()
                recorder.wait(timeout=5)
                receipt["success"] = False
                receipt["error"] = "screenrecord did not finish cleanly"
            pulled = subprocess.run(adb_prefix + ["pull", remote_video, str(local_video)],
                                    capture_output=True, text=True, timeout=20)
            if pulled.returncode or not local_video.is_file() or local_video.stat().st_size < 10000:
                receipt["success"] = False
                receipt["error"] = "Could not retrieve a nonempty emulator recording"
            elif local_video.is_file():
                receipt["video_bytes"] = local_video.stat().st_size
                receipt["video_sha256"] = hashlib.sha256(local_video.read_bytes()).hexdigest()
        receipt["elapsed_seconds"] = round(time.monotonic() - start, 1)
        (output / "recording.json").write_text(json.dumps(receipt, ensure_ascii=False, indent=2) + "\n",
                                                encoding="utf-8")
    return 0 if receipt["success"] else 1


if __name__ == "__main__":
    sys.exit(main())
