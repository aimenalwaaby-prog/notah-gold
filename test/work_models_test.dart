import 'package:flutter_test/flutter_test.dart';
import 'package:notah_gold/shared/models/work_models.dart';

void main() {
  test('task starts incomplete and can be completed', () {
    final task = TaskItem(title: 'اختبار المهمة');
    expect(task.done, isFalse);
    task.done = true;
    expect(task.done, isTrue);
  });

  test('note keeps its title and preview', () {
    final note = NoteItem(title: 'عنوان', preview: 'محتوى مختصر', pinned: true);
    expect(note.title, 'عنوان');
    expect(note.preview, 'محتوى مختصر');
    expect(note.pinned, isTrue);
  });
}
