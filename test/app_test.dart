import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:islami_onboarding_sebha/main.dart';
import 'package:islami_onboarding_sebha/screens/onboarding_screen.dart';
import 'package:islami_onboarding_sebha/screens/sebha_screen.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(() async {
    final janna = FontLoader('JannaLT')
      ..addFont(rootBundle.load('assets/fonts/JannaLT-Bold.ttf'));
    final kamali = FontLoader('Kamali')
      ..addFont(rootBundle.load('assets/fonts/Kamali-Regular.ttf'));
    await Future.wait([janna.load(), kamali.load()]);
  });

  void useScreen(WidgetTester tester, Size size) {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = size;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
  }

  Future<void> tapNext(WidgetTester tester) async {
    final next = find.byKey(const Key('onboardingNextButton'));
    await tester.ensureVisible(next);
    await tester.tap(next);
    await tester.pumpAndSettle();
  }

  Future<void> openSebha(WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: ThemeData(fontFamily: 'JannaLT'),
        home: const SebhaScreen(),
      ),
    );
    await tester.pumpAndSettle();
  }

  String count(WidgetTester tester) =>
      tester.widget<Text>(find.byKey(const Key('counterValue'))).data!;
  String dhikr(WidgetTester tester) =>
      tester.widget<Text>(find.byKey(const Key('dhikrText'))).data!;

  testWidgets('Next and Back show the original onboarding pages',
      (tester) async {
    useScreen(tester, const Size(430, 932));
    await tester.pumpWidget(const IslamiApp());
    await tester.pumpAndSettle();
    expect(find.text('Welcome To Islmi App'), findsOneWidget);
    expect(find.byKey(const Key('onboardingBackButton')), findsNothing);

    await tapNext(tester);
    expect(find.text('Welcome To Islami').hitTestable(), findsOneWidget);
    await tester.tap(find.byKey(const Key('onboardingBackButton')));
    await tester.pumpAndSettle();
    expect(find.text('Welcome To Islmi App').hitTestable(), findsOneWidget);
    expect(find.byKey(const Key('onboardingBackButton')), findsNothing);
  });

  testWidgets('Swiping changes the active page and keeps Next synchronized', (
    tester,
  ) async {
    useScreen(tester, const Size(430, 932));
    await tester.pumpWidget(const IslamiApp());
    await tester.pumpAndSettle();
    await tester.drag(
      find.byKey(const Key('onboardingPages')),
      const Offset(-360, 0),
    );
    await tester.pumpAndSettle();
    expect(find.text('Welcome To Islami').hitTestable(), findsOneWidget);
    await tapNext(tester);
    expect(find.text('Reading the Quran').hitTestable(), findsOneWidget);
  });

  testWidgets('All five pages lead to a single fresh Sebha screen',
      (tester) async {
    useScreen(tester, const Size(430, 932));
    await tester.pumpWidget(const IslamiApp());
    await tester.pumpAndSettle();
    for (final title in [
      'Welcome To Islmi App',
      'Welcome To Islami',
      'Reading the Quran',
      'Bearish',
      'Holy Quran Radio',
    ]) {
      expect(find.text(title).hitTestable(), findsOneWidget);
      await tapNext(tester);
    }
    expect(find.byType(SebhaScreen), findsOneWidget);
    expect(find.byType(OnboardingScreen), findsNothing);
    expect(count(tester), '0');
    expect(dhikr(tester), 'سبحان الله');
    expect(tester.takeException(), isNull);
  });

  testWidgets('Small phone and enlarged text keep the complete flow reachable',
      (
    tester,
  ) async {
    useScreen(tester, const Size(320, 568));
    tester.platformDispatcher.textScaleFactorTestValue = 1.4;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await tester.pumpWidget(const IslamiApp());
    await tester.pumpAndSettle();
    for (var page = 0; page < 5; page++) {
      await tapNext(tester);
      expect(tester.takeException(), isNull);
    }
    await tester.tap(find.byKey(const Key('sebhaTapArea')));
    await tester.pumpAndSettle();
    expect(count(tester), '1');
  });

  testWidgets('Sebha increments once per tap and rotates its body',
      (tester) async {
    useScreen(tester, const Size(430, 932));
    await openSebha(tester);
    expect(count(tester), '0');
    await tester.tap(find.byKey(const Key('sebhaTapArea')));
    await tester.pumpAndSettle();
    expect(count(tester), '1');
    expect(tester.widget<AnimatedRotation>(find.byType(AnimatedRotation)).turns,
        closeTo(1 / 33, .00001));
    expect(tester.takeException(), isNull);
  });

  testWidgets('33-count boundaries change dhikr and complete a full cycle', (
    tester,
  ) async {
    useScreen(tester, const Size(430, 932));
    await openSebha(tester);
    const milestones = {
      1: ('1', 'سبحان الله'),
      33: ('33', 'سبحان الله'),
      34: ('1', 'الحمد لله'),
      66: ('33', 'الحمد لله'),
      67: ('1', 'الله أكبر'),
      99: ('33', 'الله أكبر'),
      100: ('1', 'سبحان الله'),
    };
    for (var tap = 1; tap <= 100; tap++) {
      await tester.tap(find.byKey(const Key('sebhaTapArea')));
      await tester.pump(const Duration(milliseconds: 200));
      final expected = milestones[tap];
      if (expected != null) {
        expect(count(tester), expected.$1, reason: 'tap $tap');
        expect(dhikr(tester), expected.$2, reason: 'tap $tap');
      }
    }
    expect(tester.takeException(), isNull);
  });

  testWidgets('Head and bead body both count, including in landscape',
      (tester) async {
    useScreen(tester, const Size(844, 390));
    await openSebha(tester);
    final area = tester.getRect(find.byKey(const Key('sebhaTapArea')));
    await tester.tapAt(Offset(area.center.dx, area.top + area.height * .08));
    await tester.pumpAndSettle();
    await tester.tapAt(Offset(area.center.dx, area.top + area.height * .8));
    await tester.pumpAndSettle();
    expect(count(tester), '2');
    expect(tester.takeException(), isNull);
  });

  testWidgets('Accessible Sebha control announces the current dhikr and count',
      (
    tester,
  ) async {
    useScreen(tester, const Size(430, 932));
    final semantics = tester.ensureSemantics();
    await openSebha(tester);
    await tester.tap(find.byKey(const Key('sebhaTapArea')));
    await tester.pumpAndSettle();
    expect(
      tester.getSemantics(find.byKey(const Key('sebhaTapArea'))),
      matchesSemantics(
        label: 'سبّح',
        value: 'سبحان الله، 1',
        isButton: true,
        hasTapAction: true,
      ),
    );
    semantics.dispose();
  });
}
