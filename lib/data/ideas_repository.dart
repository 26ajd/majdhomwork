import '../models/idea.dart';

class IdeasRepository {
  static List<Idea> getInitialIdeas() {
    return [
      Idea(
        id: '1',
        title: 'فكرة للمشروع الجديد',
        content: 'إنشاء تطبيق يساعد الأشخاص على تنظيم أفكارهم اليومية وتحويلها إلى مشاريع قابلة للتنفيذ. يمكن أن يحتوي على ميزات مثل التذكيرات والمشاركة مع الآخرين.',
        createdAt: DateTime.now().subtract(Duration(days: 2)),
        category: 'عمل',
      ),
    ];
  }
}

