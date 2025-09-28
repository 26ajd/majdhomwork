import 'package:flutter/material.dart';
import '../utils/constants.dart';

class SearchAndFilterBar extends StatelessWidget {
  final TextEditingController searchController;
  final String selectedCategory;
  final Function(String) onCategoryChanged;

  SearchAndFilterBar({
    required this.searchController,
    required this.selectedCategory,
    required this.onCategoryChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 3,
          ),
        ],
      ),
      child: Column(
        children: [
          _buildSearchField(),
          SizedBox(height: 10),
          _buildCategoryFilters(),
        ],
      ),
    );
  }

  Widget _buildSearchField() {
    return TextField(
      controller: searchController,
      textDirection: TextDirection.rtl,
      decoration: InputDecoration(
        hintText: 'البحث في الأفكار...',
        prefixIcon: Icon(Icons.search),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(25),
          borderSide: BorderSide.none,
        ),
        filled: true,
        fillColor: Colors.grey[100],
      ),
    );
  }

  Widget _buildCategoryFilters() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: AppConstants.categories.map((category) {
          return Padding(
            padding: EdgeInsets.only(right: 8),
            child: FilterChip(
              label: Text(category),
              selected: selectedCategory == category,
              onSelected: (selected) => onCategoryChanged(category),
              selectedColor: Colors.blue[100],
            ),
          );
        }).toList(),
      ),
    );
  }
}

