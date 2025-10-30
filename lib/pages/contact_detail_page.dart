import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../repositories/contacts_repository.dart';

class ContactDetailPage extends StatelessWidget {
  final String id;
  const ContactDetailPage({super.key, required this.id});

  @override
  Widget build(BuildContext context) {
    final repository = context.read<ContactsRepository>();
    final contact = repository.getContactById(id);

    if (contact == null) {
      return const Scaffold(body: Center(child: Text('Contact not found')));
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Saved Contact'),
        backgroundColor: Colors.blue[50],
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black87),
          onPressed: () => context.go('/'), // Back to Home
          tooltip: 'Back to Home',
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete, color: Colors.red),
            onPressed: () {
              repository.deleteContact(id);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Contact deleted'),
                  backgroundColor: Colors.red,
                ),
              );
              context.go('/');
            },
            tooltip: 'Delete',
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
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
              contact.rawText,
              style: const TextStyle(
                fontSize: 16,
                fontFamily: 'monospace',
                height: 1.6,
              ),
            ),
          ),
        ),
      ),
    );
  }
}