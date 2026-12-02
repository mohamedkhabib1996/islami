# Islami

تطبيق Flutter لواجب Route، يضم خمس صفحات تعريفية وشاشة سبحة. يمكن التنقل بين الصفحات بالسحب أو بأزرار Next وBack، ثم فتح السبحة من Finish.

تزيد ضغطة السبحة العداد وتحرك الحبات. بعد 33 ضغطة ينتقل الذكر من «سبحان الله» إلى «الحمد لله»، ثم «الله أكبر». يبدأ التطبيق من جديد عند إعادة تشغيله. الأيقونات الأخرى في الشريط السفلي جزء من التصميم فقط.

## التشغيل

استُخدم Flutter 3.50.1. بعد توصيل جهاز Android أو تشغيل محاكي:

```bash
flutter pub get
flutter run
```

## فيديو التطبيق

[demo.mp4](demo.mp4) تسجيل مباشر لشاشة محاكي Android 15 بعد تثبيت التطبيق، باستخدام `adb shell screenrecord`. مدته نحو دقيقة، ويعرض صفحات التعريف والتنقل بينها، ثم عداد السبحة وتغيير الذكر بعد 33 ضغطة.

نُفذت الضغطات داخل المحاكي باستخدام ADB آليًا. التقط الفيديو شاشة المحاكي أثناء تشغيل التطبيق؛ لم تُركّب مشاهده من صور اختبارات Flutter. [سجل تشغيل المحاكي والتسجيل](https://github.com/mohamedkhabib1996/islami/actions/runs/46620387274).

## مصادر التصميم والأصول

التصميم من [ملف Islami في Figma](https://www.figma.com/design/rYIdiZRmbIhvvoGbLPQ9Al/Islami?node-id=150-30).

صور التعريف والمسجد، وأيقونات الشريط السفلي، وخطّا Janna LT Bold وKamali من [ملفات الواجب](https://drive.google.com/drive/folders/118acHzejJXWgfvfXqSvRo8wlSVFdcoUi?usp=sharing). حُوّلت أيقونات SVG إلى PNG.

صور `welcome_calligraphy` و`sebha_body` و`sebha_head` و`sebha_background`، بنسختي 1x و3x، من [fatmanagaa/Quranic-Flutter-App](https://github.com/fatmanagaa/Quranic-Flutter-App/tree/b309c56ef850428f01bacdd12723af9cd6f82aaa)، دون تعديل محتوى الصور.
