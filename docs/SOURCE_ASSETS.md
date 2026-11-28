# مصادر الصور والخطوط

المرجع البصري هو [ملف Islami في Figma](https://www.figma.com/design/rYIdiZRmbIhvvoGbLPQ9Al/Islami?node-id=150-30)، الذي تمت مراجعته بصلاحية **View only**. مصادر تنزيل الأصول هي [مجلد Islami Files المرفق مع الواجب](https://drive.google.com/drive/folders/118acHzejJXWgfvfXqSvRo8wlSVFdcoUi?usp=sharing) والمستودع العام الموثق أدناه.

يسجل [ASSET_MANIFEST.tsv](ASSET_MANIFEST.tsv) الملفات العشرين المضمنة فعليًا في `assets/`، وحجم كل ملف، وأبعاد الصور، وبصمة SHA-256، ورابط المصدر وطريقة التحويل. يحتفظ [ASSET_PROVENANCE.json](ASSET_PROVENANCE.json) بالتفاصيل نفسها بصيغة قابلة للمعالجة، مع مسارات نسبية داخل المشروع ونسخة المستودع المثبتة. البصمات تخص ملفات الحزمة النهائية؛ وللأصول المنقولة مباشرة يمكن مقارنتها ببصمة الأصل.

## صور PNG الأصلية من Drive

| ملف الحزمة | استخدامه | أبعاد الأصل بالبكسل | المصدر |
| --- | --- | --- | --- |
| `kabba.png` | صفحة Welcome To Islami، الثانية | 2997 × 2874 | [ملف Drive](https://drive.google.com/file/d/12CMj4OSgfEVlfiNZk2oDV_DfN7Rnn5dX/view?usp=drivesdk) |
| `welcome.png` | صفحة Reading the Quran، الثالثة | 2551 × 3637 | [ملف Drive](https://drive.google.com/file/d/149TUogVLjCA0T50a8mY_ZNQeDQTkG00U/view?usp=drivesdk) |
| `bearish.png` | صفحة Bearish، الرابعة | 2529 × 3521 | [ملف Drive](https://drive.google.com/file/d/12fjfQCc5SS5a-fP1lEuNH2hbmwk0IWuT/view?usp=drivesdk) |
| `radio.png` | صفحة Holy Quran Radio، الخامسة | 1723 × 3239 | [ملف Drive](https://drive.google.com/file/d/136-okVVJp95TzC-PQmY5jEI3w2QYv7PH/view?usp=drivesdk) |
| `Mosque-01.png` | صورة المسجد في الترويسة المشتركة | 925 × 611 | [ملف Drive](https://drive.google.com/file/d/13ALTdtGtIpvZiNfWWMWsMexKxsambq5s/view?usp=drivesdk) |

هذه الملفات منقولة دون تغيير في محتواها. صورة القراءة المستخدمة هي `welcome.png` بحسب المطابقة البصرية؛ `reading.png` ليست من أصول هذه النسخة.

## ترويسة Islami الأصلية

الترويسة تركيب داخل Flutter في `lib/widgets/islami_header.dart`. تستخدم صورة `Mosque-01.png` الأصلية بشفافيتها، مع نص `Islami` بخط Kamali الأصلي. إطار المكوّن 291 × 171 وإطار المسجد 291 × 151. يبدأ النص عند 63،75 بحجم خط 80 وارتفاع 96؛ عرض إطاره في Figma هو 166، بينما يمتد قناع الرسم إلى 180 ليغطي طرف الحرف الأخير دون تحريك النص أو تغيير حجمه. التدرج الرأسي للنص هو `#C0A37C` إلى `#FFD482`، وفق خصائص التصميم المرجعي.

## صور مطابقة للتصميم من مستودع GitHub

المصدر الفعلي لتنزيل الصور الأربع التالية ونسخها 3x هو المستودع العام [fatmanagaa/Quranic-Flutter-App](https://github.com/fatmanagaa/Quranic-Flutter-App/tree/b309c56ef850428f01bacdd12723af9cd6f82aaa)، عند commit **`b309c56ef850428f01bacdd12723af9cd6f82aaa`**. تُنسب هذه النسخ إلى مصدرها هنا؛ Figma هو مرجع مطابقتها بصريًا وبالأبعاد، وليس مصدر التنزيل المباشر لهذه الملفات.

| ملف الحزمة | الاستخدام | أبعاد 1x | أبعاد 3x | روابط المصدر المثبتة |
| --- | --- | --- | --- | --- |
| `welcome_calligraphy.png` | الخط الزخرفي في صفحة التعريف الأولى | 398 × 415 | 1194 × 1245 | [1x](https://raw.githubusercontent.com/fatmanagaa/Quranic-Flutter-App/b309c56ef850428f01bacdd12723af9cd6f82aaa/assets/images/intro0.png) · [3x](https://raw.githubusercontent.com/fatmanagaa/Quranic-Flutter-App/b309c56ef850428f01bacdd12723af9cd6f82aaa/assets/images/3.0x/intro0%403x.png) |
| `sebha_body.png` | جسم السبحة وحباتها، وهو الجزء الذي يدور | 379 × 381 | 1137 × 1143 | [1x](https://raw.githubusercontent.com/fatmanagaa/Quranic-Flutter-App/b309c56ef850428f01bacdd12723af9cd6f82aaa/assets/images/SebhaBody%201.png) · [3x](https://raw.githubusercontent.com/fatmanagaa/Quranic-Flutter-App/b309c56ef850428f01bacdd12723af9cd6f82aaa/assets/images/3.0x/SebhaBody%201%403x.png) |
| `sebha_head.png` | رأس السبحة الثابت | 145 × 86 | 435 × 258 | [1x](https://raw.githubusercontent.com/fatmanagaa/Quranic-Flutter-App/b309c56ef850428f01bacdd12723af9cd6f82aaa/assets/images/sebha_head.png) · [3x](https://raw.githubusercontent.com/fatmanagaa/Quranic-Flutter-App/b309c56ef850428f01bacdd12723af9cd6f82aaa/assets/images/3.0x/sebha_head3x.png) |
| `sebha_background.png` | خلفية شاشة السبحة | 430 × 852 | 1290 × 2556 | [1x](https://raw.githubusercontent.com/fatmanagaa/Quranic-Flutter-App/b309c56ef850428f01bacdd12723af9cd6f82aaa/assets/images/sebhaBackground.png) · [3x](https://raw.githubusercontent.com/fatmanagaa/Quranic-Flutter-App/b309c56ef850428f01bacdd12723af9cd6f82aaa/assets/images/3.0x/sebhaBackground%403x.png) |

حُفظت نسخ 1x في `assets/images/` ونسخ 3x في `assets/images/3.0x/` بالأسماء نفسها ليختار Flutter النسخة المناسبة لكثافة الشاشة. نُقلت بايتات الصور دون تعديل؛ اقتصر التغيير على أسماء بعض الملفات ومساراتها. صور الخط الزخرفي والجسم والرأس تتضمن شفافية أصلية، أما خلفية السبحة فمعتمة كما هي في المصدر. أحجام العرض والمواضع يحددها كود Flutter، والمطابقة البصرية لا تُعد ادعاءً بتطابق بكسلي مثبت على كل جهاز.

## أيقونات الشريط السفلي

أصل الأيقونات ملفات SVG من حزمة الواجب. حُولت إلى PNG بقياس **240 × 240** لتعمل عبر `Image.asset` دون حزمة SVG إضافية، ثم تُعرض بقياس أصغر داخل الشريط. الكود يحدد اللون الذهبي المحيط، ويُلون الأيقونة المحددة بالأبيض وبقية الأيقونات باللون الداكن.

| ملف الحزمة | اسم SVG الأصلي | المصدر |
| --- | --- | --- |
| `nav_quran.png` | `quran-svgrepo-com.svg` | [ملف Drive](https://drive.google.com/file/d/11W5Lw4zTZThMQDHksdG6_qOq9FM1zLyA/view?usp=drivesdk) |
| `nav_hadith.png` | `book-1-svgrepo-com.svg` | [ملف Drive](https://drive.google.com/file/d/11mcrC06WaRHRk7z4JzaFI4jLKT8qRWLV/view?usp=drivesdk) |
| `nav_sebha.png` | `pearl-necklace-with-diamond-pendant-svgrepo-com.svg` | [ملف Drive](https://drive.google.com/file/d/11W82fXqkn_xPdKui4zEuuy30L9_vtCck/view?usp=drivesdk) |
| `nav_radio.png` | `radio-minimalistic-svgrepo-com.svg` | [ملف Drive](https://drive.google.com/file/d/11SEbsQVZ6xKRGx2lzgUGk8LeT56OouRX/view?usp=drivesdk) |
| `nav_time.png` | `activity-svgrepo-com.svg` | [ملف Drive](https://drive.google.com/file/d/1214F7eRvofz4vOBGQtAKbkNWU1LLBYmE/view?usp=drivesdk) |

اختيار السبحة ظاهر باسم **Sebha**. التبويبات الأربعة الأخرى شكلية في نطاق هذا الواجب.

## الخطوط

الملف [Janna LT Bold.ttf](https://drive.google.com/file/d/1AWX6g_VfAK85iR7T-e9Y4mp3dPROapOS/view?usp=drivesdk) من مجلد الخطوط في الحزمة الأصلية. حُفظ في المشروع باسم `assets/fonts/JannaLT-Bold.ttf`؛ تغيير الاسم فقط، دون تعديل محتوى الخط. عائلة الخط داخل Flutter هي `JannaLT` ووزنه 700.

الملف [KamaliRegular-pg81r.ttf](https://drive.google.com/file/d/1AW0Jfh1qH0bgcGq23v0_qKv3bn01zkL0/view?usp=drivesdk) من مجلد الخطوط نفسه. حُفظ باسم `assets/fonts/Kamali-Regular.ttf` دون تغيير محتواه، وسُجل بعائلة `Kamali` ووزن 400 لرسم كلمة Islami في الترويسة.

## النصوص المرجعية

ترتيب الصور هو: `welcome_calligraphy.png` المطابقة للخط الزخرفي المرجعي، ثم `kabba.png`، ثم `welcome.png`، ثم `bearish.png`، ثم `radio.png`. بقي النصان `Islmi` و`Bearish` كما ظهرا في صفحات التعريف المرجعية. تفاصيل النصوص المستخدمة موجودة في [شرح الكود](EXPLAIN_IN_ARABIC.md).
