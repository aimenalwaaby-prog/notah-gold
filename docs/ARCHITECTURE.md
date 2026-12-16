# Architecture

يعتمد Notah Gold على Feature-First مع فصل Data / Domain / Presentation داخل كل ميزة عند توسعها.

## المرحلة التأسيسية

- واجهة Flutter Material 3 عربية RTL.
- ثيم ذهبي قابل للتبديل بين الوضع الليلي والنهاري.
- حالة مؤقتة للعرض الأولي داخل `AppState`.
- اتصال SQLite دائم عبر Drift و`NativeDatabase.createInBackground` مع حقنه عبر Riverpod.
- شاشات Dashboard وNotes وTasks وSettings.

## الخطوة التالية

1. نقل `AppState` إلى Riverpod providers منفصلة.
2. إضافة Drift database والجداول: notebooks, notes, tags, projects, tasks, calendar_events, reminders.
3. إضافة migrations وحفظ تلقائي واختبارات repository.
4. إضافة GoRouter للشاشات العميقة.
5. إضافة الإشعارات المحلية بعد اختبار Android فعلي.

## حدود مهمة

المتصفح، المزامنة، مزودات الذكاء الاصطناعي والتصدير ليست مفعلة في النسخة الحالية. ستضاف كميزات مستقلة مع واجهات مزودات واضحة، دون ربط أسرار ثابتة داخل التطبيق.
