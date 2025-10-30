import '../../models/contact_model.dart';

abstract class ContactsEvent {}

class LoadContacts extends ContactsEvent {}

class SaveContact extends ContactsEvent {
  final Contact contact;
  SaveContact(this.contact);
}

class DeleteContact extends ContactsEvent {
  final String id;
  DeleteContact(this.id);
}