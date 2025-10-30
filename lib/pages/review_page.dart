import 'package:cardsnap/blocs/contacts/contacts_event.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../blocs/contacts/contacts_bloc.dart';
import '../models/contact_model.dart';

class ReviewPage extends StatelessWidget {
  final Contact contact;
  const ReviewPage({super.key, required this.contact});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Extracted Text'),
        backgroundColor: Colors.blue[50],
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black87),
          onPressed: () {
            context.go('/'); // Go back to Home (discard)
          },
          tooltip: 'Back to Home',
        ),
        actions: [
          // Optional: Save in AppBar too
          IconButton(
            icon: const Icon(Icons.save, color: Colors.blue),
            onPressed: () {
              context.read<ContactsBloc>().add(SaveContact(contact));
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Saved!'),
                  backgroundColor: Colors.green,
                ),
              );
              context.go('/');
            },
            tooltip: 'Save',
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Extracted Text
            Expanded(
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.grey[50],
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey[300]!),
                ),
                child: SingleChildScrollView(
                  child: SelectableText(
                    contact.rawText.isEmpty ? 'No text detected.' : contact.rawText,
                    style: const TextStyle(
                      fontSize: 16,
                      fontFamily: 'monospace',
                      height: 1.5,
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Save Button (Bottom)
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton.icon(
                onPressed: () {
                  context.read<ContactsBloc>().add(SaveContact(contact));
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Contact saved!'),
                      backgroundColor: Colors.green,
                    ),
                  );
                  context.go('/');
                },
                icon: const Icon(Icons.save),
                label: const Text('Save Contact', style: TextStyle(fontSize: 18)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}