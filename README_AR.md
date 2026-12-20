# SERVER VPN

هذا مشروع Flutter أولي لواجهة تطبيق Android باسم SERVER VPN.

## محتويات النسخة
- واجهة رئيسية داكنة.
- زر اتصال تجريبي.
- اختيار YouTube وSnapchat وأخرى كتصنيفات داخل الواجهة.
- أقسام VLESS وVMess وTrojan كعناصر واجهة فقط.
- صفحات السرعة والسجلات والإعدادات (واجهات أولية).

## تنبيه مهم
هذه النسخة ليست VPN فعلياً. زر الاتصال تجريبي ولا ينشئ نفقاً ولا يتجاوز قيود شركة الاتصالات. يلزم إضافة محرك VPN متوافق وإعدادات سيرفر تملك تصريحاً باستخدامه قبل إصدار نسخة تشغيل حقيقية.

## البناء
باستخدام بيئة Flutter:
1. flutter create . --platforms=android
2. flutter pub get
3. flutter build apk --release

ملف APK الناتج عادةً:
build/app/outputs/flutter-apk/app-release.apk
