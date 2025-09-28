import 'package:flutter/material.dart';
import '../models/idea.dart';
import '../utils/constants.dart';

class AddEditIdeaPage extends StatefulWidget {
  final Idea? idea;
  final ValueChanged<Idea> onSave;

  const AddEditIdeaPage({Key? key, this.idea, required this.onSave}) : super(key: key);

  @override
  State<AddEditIdeaPage> createState() => _AddEditIdeaPageState();
}

class _AddEditIdeaPageState extends State<AddEditIdeaPage> {
  final _titleController = TextEditingController();
  final _contentController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  String _selectedCategory = 'شخصي';

  @override
  void initState() {
    super.initState();
    if (widget.idea != null) {
      _titleController.text = widget.idea!.title;
      _contentController.text = widget.idea!.content;
      _selectedCategory = widget.idea!.category;
    }
  }

  void _saveIdea() {
    if (_formKey.currentState?.validate() != true) return;

    final idea = Idea(
      id: widget.idea?.id ?? DateTime.now().millisecondsSinceEpoch.toString(),
      title: _titleController.text.trim(),
      content: _contentController.text.trim(),
      createdAt: widget.idea?.createdAt ?? DateTime.now(),
      category: _selectedCategory,
    );

    widget.onSave(idea);
    Navigator.pop(context);
  }

  bool get _isEditing => widget.idea != null;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: _buildForm(),
    );
  }

  AppBar _buildAppBar() {
    return AppBar(
      title: Text(_isEditing ? 'تعديل الفكرة' : 'إضافة فكرة جديدة'),
      backgroundColor: Colors.blue[700],
      foregroundColor: Colors.white,
      actions: [
        TextButton(
          onPressed: _saveIdea,
          child: const Text(
            'حفظ',
            style: TextStyle(color: Colors.white, fontSize: 16),
          ),
        ),
      ],
    );
  }

  Widget _buildForm() {
    return Form(
      key: _formKey,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildTitleField(),
            const SizedBox(height: 16),
            _buildCategoryDropdown(),
            const SizedBox(height: 16),
            _buildContentField(),
          ],
        ),
      ),
    );
  }

  Widget _buildTitleField() {
    return TextFormField(
      controller: _titleController,
      textDirection: TextDirection.rtl,
      decoration: InputDecoration(
        labelText: 'عنوان الفكرة',
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
      validator: (value) =>
          (value == null || value.trim().isEmpty) ? 'يرجى إدخال عنوان الفكرة' : null,
    );
  }

  Widget _buildCategoryDropdown() {
    return DropdownButtonFormField<String>(
      value: _selectedCategory,
      decoration: InputDecoration(
        labelText: 'التصنيف',
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
      items: AppConstants.getCategoriesWithoutAll()
          .map((category) => DropdownMenuItem(value: category, child: Text(category)))
          .toList(),
      onChanged: (value) => setState(() => _selectedCategory = value ?? 'شخصي'),
    );
  }

  Widget _buildContentField() {
    return Expanded(
      child: TextFormField(
        controller: _contentController,
        textDirection: TextDirection.rtl,
        maxLines: null,
        expands: true,
        textAlignVertical: TextAlignVertical.top,
        decoration: InputDecoration(
          labelText: 'محتوى الفكرة',
          alignLabelWithHint: true,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        ),
        validator: (value) =>
            (value == null || value.trim().isEmpty) ? 'يرجى إدخال محتوى الفكرة' : null,
      ),
    );
  }

  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    super.dispose();
  }
}
