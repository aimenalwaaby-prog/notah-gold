# Database plan

ستستخدم النسخة التالية Drift فوق SQLite مع UUID وطوابع زمنية وحذف منطقي للسجلات المهمة.

الجداول الأولى: `notebooks`, `notes`, `tags`, `note_tags`, `projects`, `tasks`, `calendar_events`, `reminders`, `attachments`, `app_settings`.

يجب أن تكون كل ترقية عبر migration مرقمة، مع اختبار فتح قاعدة قديمة وترقيتها دون فقدان البيانات. البحث النصي عبر FTS5 يضاف بعد التحقق من دعم بيئة Android المستهدفة.
