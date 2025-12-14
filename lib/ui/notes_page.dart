import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/notes_provider.dart';

class NotesPage extends StatelessWidget {
  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<NotesProvider>(context);

    return Scaffold(
      appBar: AppBar(title: Text('Нотатки')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: _controller,
              decoration: InputDecoration(
                labelText: 'Введіть нотатку',
                suffixIcon: IconButton(
                  icon: Icon(Icons.add),
                  onPressed: () {
                    provider.addNote(_controller.text);
                    _controller.clear();
                  },
                ),
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: provider.notes.length,
              itemBuilder: (context, index) {
                final note = provider.notes[index];
                return ListTile(
                  title: Text(note.text),
                  subtitle: Text(note.createdAt),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}