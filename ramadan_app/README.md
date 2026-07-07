# Ramadan App

تطبيق Flutter عربي مصمم لمساعدة المستخدمين خلال شهر رمضان على متابعة الأنشطة الإسلامية اليومية بسهولة وسلاسة. يقدم التطبيق مجموعة من الخدمات مثل قراءة القرآن، الأذكار، التسبيح، الأدعية، الصلاة، الإمساكية، الزكاة، والصدقة، مع واجهة بسيطة ومريحة.

## المميزات

- واجهة عربية حديثة وسهلة الاستخدام
- قسم القرآن مع قراءة السور
- الأذكار اليومية والأدعية
- عداد تسبيح مخصص
- معلومات الصلاة والامساكية
- دعم تسجيل الدخول والتسجيل عبر Firebase
- حفظ التقدم والبيانات الخاصة بالمستخدم

## التقنيات المستخدمة

- Flutter
- Dart
- Firebase Auth
- Cloud Firestore
- Flutter BLoC
- SharedPreferences
- Lottie
- Intl

## المتطلبات

قبل البدء، تأكد من تثبيت ما يلي:

- Flutter SDK 3.10.3 أو أعلى
- Dart SDK
- Android Studio أو VS Code مع امتداد Flutter
- حساب Firebase جاهز

## التثبيت والتشغيل

1. استنساخ المشروع:

   ```bash
   git clone https://github.com/your-username/ramadan-app.git
   cd ramadan-app
   ```

2. تثبيت الحزم:

   ```bash
   flutter pub get
   ```

3. تشغيل التطبيق:

   ```bash
   flutter run
   ```

## الإعداد الخاص بـ Firebase

هذا المشروع يستخدم Firebase للتسجيل وتخزين البيانات. إذا كنت تريد تشغيله مع حساب Firebase خاص بك:

1. أنشئ مشروع Firebase جديد
2. شغّل الأمر:

   ```bash
   flutterfire configure
   ```

3. تأكد من وجود ملفات الإعداد الخاصة بـ Firebase داخل المشروع

## بنية المشروع

- lib/main.dart: نقطة البداية للتطبيق
- lib/features: includes features such as auth, quran, athkar, prayer, tracker, and home
- assets: الصور والرسوم المتحركة والملفات الثابتة

## المساهمة

إذا رغبت في المساهمة في المشروع، يمكنك فتح Pull Request أو الإبلاغ عن المشكلة عبر Issues.

## الترخيص

هذا المشروع مفتوح المصدر ومتاح للاستخدام وفق بنود الترخيص المناسبة.
