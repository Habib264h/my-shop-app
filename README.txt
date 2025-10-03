# My Shop App - Flutter + Firebase (Scaffold)

هذا الملف يحتوي على مشروع Flutter مبسط جاهز لكي ترفعه إلى Android Studio ثم توصل Firebase وتبني APK بنفسك.

**ملفات مهمة موجودة في هذا الأرشيف:**
- pubspec.yaml
- lib/main.dart
- lib/screens/*.dart
- lib/services/firebase_service.dart

**ملاحظات هامة:**
- هذا Scaffold لا يحتوي على ملف `android` الكامل. لإنشاء مشروع Flutter كامل:
  1. شغّل `flutter create my_shop_app` على حاسوبك.
  2. انسخ مجلد `lib/` و `pubspec.yaml` من هذا الأرشيف إلى المشروع الذي أنشأته.
  3. افتح المشروع في Android Studio أو VS Code.
  4. أضف `google-services.json` في `android/app/` بعد إنشاء مشروع Firebase وإضافة تطبيق Android هناك.
  5. نفّذ `flutter pub get`.
  6. شغّل التطبيق لاختبار: `flutter run`.
  7. لبناء APK موقّع: اتبع خطوات إنشاء keystore ثم:
     `flutter build apk --release`

**لماذا لم أرفق APK جاهز؟**
- بيئة هذه الخدمة لا تملك أدوات Flutter/Android لبناء APK. لكن زودتك بكل كود المشروع لتستطيع بسهولة بناء APK على جهازك.

**أحتاج مساعدة إضافية؟**
- أقدر أجهز لك المشروع كاملًا وأرشدك خطوة بخطوة لبناء الـ APK عبر مشاركة شاشة (إذا توفر) أو تعليمات مفصّلة. كما أستطيع مساعدة برفع APK إلى Google Drive أو GitHub Releases بعد أن تبنيه.