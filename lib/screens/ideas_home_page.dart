import 'package:flutter/material.dart';
import '../models/idea.dart';
import '../data/ideas_repository.dart';
import '../widgets/idea_card.dart';
import '../widgets/search_and_filter_bar.dart';
import 'add_edit_idea_page.dart';

class IdeasHomePage extends StatefulWidget {
  const IdeasHomePage({Key? key}) : super(key: key);

  @override
  State<IdeasHomePage> createState() => _IdeasHomePageState();
}

class _IdeasHomePageState extends State<IdeasHomePage> {
  late List<Idea> ideas;
  late List<Idea> filteredIdeas;
  final TextEditingController searchController = TextEditingController();
  String selectedCategory = 'الكل';

  @override
  void initState() {
    super.initState();
    ideas = IdeasRepository.getInitialIdeas();
    filteredIdeas = ideas;
    searchController.addListener(_filterIdeas);
  }

  void _filterIdeas() {
    setState(() {
      filteredIdeas = ideas.where((idea) {
        final query = searchController.text.toLowerCase();
        final matchesSearch = idea.title.toLowerCase().contains(query) ||
            idea.content.toLowerCase().contains(query);
        final matchesCategory =
            selectedCategory == 'الكل' || idea.category == selectedCategory;
        return matchesSearch && matchesCategory;
      }).toList();
    });
  }

  void _addIdea() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AddEditIdeaPage(onSave: _handleIdeaSave),
      ),
    );
  }

  void _editIdea(Idea idea) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AddEditIdeaPage(
          idea: idea,
          onSave: _handleIdeaUpdate,
        ),
      ),
    );
  }

  void _handleIdeaSave(Idea idea) {
    setState(() {
      ideas.add(idea);
      _filterIdeas();
    });
  }

  void _handleIdeaUpdate(Idea updatedIdea) {
    setState(() {
      final index = ideas.indexWhere((i) => i.id == updatedIdea.id);
      if (index != -1) {
        ideas[index] = updatedIdea;
        _filterIdeas();
      }
    });
  }

  void _deleteIdea(String id) {
    setState(() {
      ideas.removeWhere((idea) => idea.id == id);
      _filterIdeas();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: _buildAppBar(),
      body: Column(
        children: [
          SearchAndFilterBar(
            searchController: searchController,
            selectedCategory: selectedCategory,
            onCategoryChanged: (category) {
              setState(() {
                selectedCategory = category;
                _filterIdeas();
              });
            },
          ),
          Expanded(child: _buildIdeasList()),
        ],
      ),
      floatingActionButton: _buildFloatingActionButton(),
    );
  }

  AppBar _buildAppBar() {
    return AppBar(
      title: const Text('مدونة أفكاري', style: TextStyle(color: Colors.white)),
      backgroundColor: Colors.blue[700],
      elevation: 0,
    );
  }

  Widget _buildIdeasList() {
    if (filteredIdeas.isEmpty) return _buildEmptyState();

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: filteredIdeas.length,
      itemBuilder: (context, index) {
        final idea = filteredIdeas[index];
        return IdeaCard(
          idea: idea,
          onEdit: () => _editIdea(idea),
          onDelete: () => _showDeleteDialog(idea.id),
        );
      },
    );
  }

  Widget _buildEmptyState() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.lightbulb_outline, size: 64, color: Colors.grey),
          SizedBox(height: 16),
          Text('لا توجد أفكار بعد',
              style: TextStyle(fontSize: 18, color: Colors.grey)),
          Text('اضغط على + لإضافة فكرة جديدة',
              style: TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }

  FloatingActionButton _buildFloatingActionButton() {
    return FloatingActionButton(
      onPressed: _addIdea,
      backgroundColor: Colors.blue[700],
      child: const Icon(Icons.add, color: Colors.white),
    );
  }

  void _showDeleteDialog(String id) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('حذف الفكرة', textDirection: TextDirection.rtl),
        content: const Text('هل أنت متأكد من حذف هذه الفكرة؟',
            textDirection: TextDirection.rtl),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('إلغاء'),
          ),
          TextButton(
            onPressed: () {
              _deleteIdea(id);
              Navigator.pop(context);
            },
            child: const Text('حذف', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }
}
