# موقع إيمان صالحة – Flutter Web

موقع البورتفوليو الشخصي بتصميم أسود وبيج، مبني بـ Flutter Web، باللغة الإنجليزية.

> النصوص في `lib/content.dart` مكتوبة بصيغة `Tx('English', 'عربي')`. الموقع يعرض النص الإنجليزي فقط، فعدّلي الجزء الأول دائماً.

---

## 1) أول تشغيل

افتحي مجلد المشروع في VS Code أو Android Studio، ثم شغّلي هذه الأوامر في الـ Terminal:

```bash
flutter create . --platforms web --project-name eman_portfolio
flutter pub get
flutter run -d chrome
```

الأمر الأول يُنشئ الملفات الناقصة فقط، مثل أيقونة الموقع (favicon) وملف manifest، ولا يغيّر ملفاتك الموجودة.

---

## 2) إضافة الفيديوهات 🎬

ضعي ملف الفيديو (mp4) في مجلد `assets/videos/` فقط، فيظهر تلقائياً في قسم **See it in action** داخل إطار جوال، بدون أي تعديل في الكود.

- **العنوان** يُؤخذ من اسم الملف: `satr_my_orders.mp4` يظهر باسم **Satr My Orders**.
- **صورة الغلاف (اختيارية):** ضعي صورة بنفس اسم الفيديو بجانبه، مثل `satr_my_orders.jpg`.
- **لعنوان أجمل أو وصف:** أضيفي في `lib/content.dart` داخل `demoVideos`:

```dart
DemoVideo(
  title: Tx('SATR – My Orders', ''),
  description: Tx('Placing and tracking an order.', ''),
  video: 'assets/videos/satr_my_orders.mp4',
),
```

بعد إضافة الفيديو أوقفي التطبيق وشغّليه من جديد (`flutter run -d chrome`).
**نصائح:** اجعلي الفيديو بين 30 و90 ثانية، وأقل من 25 ميغابايت، وعمودياً من شاشة الجوال.

---

## 3) إضافة لقطات شاشة سطر

1. انسخي الصور إلى `assets/satr/`.
2. في `lib/content.dart` ابحثي عن `satrShots`، واكتبي مسار كل صورة في `image:`:

```dart
Shot('orders', Tx('My Orders', 'طلباتي'), image: 'assets/satr/my_orders.png'),
```

أسماء الأقسام المتاحة: `auth`، `onboard`، `home`، `shop`، `orders`، `tracking`، `driver`، `extra`.

---

## 4) تعديلات أخرى (كلها في `lib/content.dart`)

| ما تريدين تغييره | أين تجدينه في الملف |
|---|---|
| الصورة الشخصية | `Profile.portrait`، والصورة نفسها في `assets/images/` |
| السيرة الذاتية (يظهر زر التحميل تلقائياً) | `Profile.cv`، والملف في `assets/cv/` |
| المشاريع | `projects` |
| مستودعات GitHub | `repos` |
| المهارات | `skillGroups` |
| الخبرة والخط الزمني | `experience`، `journey` |
| كل نصوص الصفحة | الكلاس `S` في آخر الملف |

بعد إضافة ملفات جديدة إلى مجلدات `assets`، أوقفي التطبيق وشغّليه من جديد بالأمر `flutter run -d chrome`.

---

## 5) النشر على الإنترنت مجاناً (GitHub Pages)

1. أنشئي مستودعاً جديداً على GitHub، مثلاً باسم `eman_portfolio`، وارفعي عليه المشروع كاملاً.
2. على GitHub ادخلي إلى **Settings ← Pages ← Source** واختاري **GitHub Actions**.
3. بعد ذلك، كل مرة ترفعين فيها تعديلاً (push) يُبنى الموقع ويُنشر تلقائياً على هذا الرابط:
   `https://emansalha.github.io/eman_portfolio/`

**البديل اليدوي:** شغّلي الأمر التالي، ثم ارفعي محتوى مجلد `build/web` إلى أي استضافة (Firebase Hosting أو Netlify مثلاً):

```bash
flutter build web --release --base-href /eman_portfolio/
```

إذا كان الموقع سيُنشر على نطاق رئيسي مباشرة (وليس داخل مجلد فرعي)، استخدمي `--base-href /`.
