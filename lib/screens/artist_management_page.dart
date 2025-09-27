import 'package:flutter/material.dart';
import '../models/artist.dart';
import '../widgets/artist_card.dart';
import 'login_page.dart';

class ArtistManagementPage extends StatefulWidget {
  @override
  _ArtistManagementPageState createState() => _ArtistManagementPageState();
}

class _ArtistManagementPageState extends State<ArtistManagementPage> {
  List<Artist> _artists = [];
  int _nextId = 1;

  final _nameController = TextEditingController();
  final _descriptionController = TextEditingController();

  void _addArtist() {
    if (_nameController.text.isNotEmpty &&
        _descriptionController.text.isNotEmpty) {
      setState(() {
        _artists.add(
          Artist(
            id: _nextId++,
            name: _nameController.text,
            description: _descriptionController.text,
            createdAt: DateTime.now(),
          ),
        );
      });
      _nameController.clear();
      _descriptionController.clear();
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('تمت إضافة الفنان بنجاح'), backgroundColor: Colors.green),
      );
    }
  }

  void _editArtist(Artist artist) {
    _nameController.text = artist.name;
    _descriptionController.text = artist.description;

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text('تعديل الفنان'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: _nameController, decoration: InputDecoration(labelText: 'الاسم')),
            SizedBox(height: 10),
            TextField(controller: _descriptionController, decoration: InputDecoration(labelText: 'الوصف'), maxLines: 3),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text('إلغاء')),
          ElevatedButton(
            onPressed: () {
              setState(() {
                artist.name = _nameController.text;
                artist.description = _descriptionController.text;
              });
              _nameController.clear();
              _descriptionController.clear();
              Navigator.pop(context);
            },
            child: Text('حفظ'),
          ),
        ],
      ),
    );
  }

  void _deleteArtist(Artist artist) {
    setState(() => _artists.remove(artist));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('تم حذف الفنان'), backgroundColor: Colors.red),
    );
  }

  void _showAddDialog() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text('إضافة فنان جديد'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: _nameController, decoration: InputDecoration(labelText: 'الاسم')),
            SizedBox(height: 10),
            TextField(controller: _descriptionController, decoration: InputDecoration(labelText: 'الوصف'), maxLines: 3),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text('إلغاء')),
          ElevatedButton(onPressed: _addArtist, child: Text('إضافة')),
        ],
      ),
    );
  }

  void _logout() {
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => LoginPage()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('إدارة الفنانين'),
        actions: [IconButton(onPressed: _logout, icon: Icon(Icons.logout))],
      ),
      body: _artists.isEmpty
          ? Center(child: Text('لا يوجد فنانين حالياً'))
          : ListView.builder(
              padding: EdgeInsets.all(10),
              itemCount: _artists.length,
              itemBuilder: (context, index) {
                final artist = _artists[index];
                return ArtistCard(
                  artist: artist,
                  onEdit: () => _editArtist(artist),
                  onDelete: () => _deleteArtist(artist),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddDialog,
        child: Icon(Icons.add),
      ),
    );
  }
}
