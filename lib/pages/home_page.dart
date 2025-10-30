
import 'package:cardsnap/blocs/contacts/contacts_event.dart';
import 'package:cardsnap/blocs/contacts/contacts_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../blocs/contacts/contacts_bloc.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Business Card Scanner')),
      body: BlocBuilder<ContactsBloc, ContactsState>(
        builder: (context, state) {
          if (state is ContactsLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is ContactsLoaded) {
            return ListView.builder(
              itemCount: state.contacts.length,
              itemBuilder: (context, index) {
                final contact = state.contacts[index];
                return ListTile(
                  // Inside ListTile
                  title: Text(
                    contact.rawText
                        .split('\n')
                        .firstWhere(
                          (line) => line.trim().isNotEmpty,
                          orElse: () => 'Empty Card',
                        ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  subtitle: const Text('Tap to view full text'),
                  onTap: () => context.go('/contact/${contact.id}'),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () => context.read<ContactsBloc>().add(
                      DeleteContact(contact.id),
                    ),
                  ),
                );
              },
            );
          } else if (state is ContactsError) {
            return Center(child: Text(state.message));
          }
          return const Center(child: Text('No contacts yet. Scan one!'));
        },
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.camera_alt),
        onPressed: () => context.go('/scan'),
      ),
    );
  }
}
