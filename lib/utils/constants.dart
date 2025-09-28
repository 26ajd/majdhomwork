class AppConstants {
  static const List<String> categories = ['الكل', 'شخصي', 'عمل', 'إبداع', 'أخرى'];
  
  static List<String> getCategoriesWithoutAll() {
    return categories.where((c) => c != 'الكل').toList();
  }
}

