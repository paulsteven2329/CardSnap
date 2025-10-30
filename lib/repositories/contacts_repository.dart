import 'package:hive_flutter/hive_flutter.dart'; // USE THIS

import '../models/contact_model.dart';

class ContactsRepository {
  final Box<Contact> _contactsBox = Hive.box<Contact>('contacts');

  Future<void> saveContact(Contact contact) async {
    await _contactsBox.put(contact.id, contact);
  }

  List<Contact> getAllContacts() {
    return _contactsBox.values.toList();
  }

  Contact? getContactById(String id) {
    return _contactsBox.get(id);
  }

  Future<void> deleteContact(String id) async {
    await _contactsBox.delete(id);
  }
}