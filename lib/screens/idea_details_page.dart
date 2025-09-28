import 'package:flutter/material.dart';
import '../models/idea.dart';
import '../utils/date_formatter.dart';

class IdeaDetailsPage extends StatelessWidget {
  final Idea idea;
  final VoidCallback onEdit;

  IdeaDetailsPage({required this.idea, required this.onEdit});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: _buildBody(),
    );
  }

  AppBar _buildAppBar() {
    return AppBar(
      title: Text('تفاصيل الفكرة'),
      backgroundColor: Colors.blue[700],
      foregroundColor: Colors.white,
      actions: [
        IconButton(
          icon: Icon(Icons.edit),
          onPressed: onEdit,
        ),
      ],
    );
  }

  Widget _buildBody() {
    return Padding(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTitle(),
          SizedBox(height: 8),
          _buildMetadata(),
          SizedBox(height: 16),
          _buildContent(),
        ],
      ),
    );
  }

  Widget _buildTitle() {
    return Text(
      idea.title,
      style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
      textDirection: TextDirection.rtl,
    );
  }

  Widget _buildMetadata() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Chip(
          label: Text(idea.category),
          backgroundColor: Colors.blue[50],
        ),
        Text(
          'تم الإنشاء: ${DateFormatter.formatDate(idea.createdAt)}',
          style: TextStyle(color: Colors.grey[600]),
        ),
      ],
    );
  }

  Widget _buildContent() {
    return Expanded(
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.grey[50],
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey[200]!),
        ),
        child: SingleChildScrollView(
          child: Text(
            idea.content,
            style: TextStyle(fontSize: 16, height: 1.5),
            textDirection: TextDirection.rtl,
          ),
        ),
      ),
    );
  }
}