// ... same imports ...

import 'package:cardsnap/blocs/contacts/contacts_event.dart';
import 'package:cardsnap/blocs/contacts/contacts_state.dart';
import 'package:cardsnap/repositories/contacts_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ContactsBloc extends Bloc<ContactsEvent, ContactsState> {
  final ContactsRepository _repository;

  ContactsBloc(this._repository) : super(ContactsInitial()) {
    on<LoadContacts>(_onLoad);
    on<SaveContact>(_onSave);
    on<DeleteContact>(_onDelete);
  }

  Future<void> _onLoad(LoadContacts event, Emitter<ContactsState> emit) async {
    emit(ContactsLoading());
    try {
      final contacts = _repository.getAllContacts();
      emit(ContactsLoaded(contacts));
    } catch (e) {
      emit(ContactsError('Failed to load: $e'));
    }
  }

  Future<void> _onSave(SaveContact event, Emitter<ContactsState> emit) async {
    try {
      await _repository.saveContact(event.contact);
      add(LoadContacts());
    } catch (e) {
      emit(ContactsError('Failed to save: $e'));
    }
  }

  Future<void> _onDelete(DeleteContact event, Emitter<ContactsState> emit) async {
    try {
      await _repository.deleteContact(event.id);
      add(LoadContacts());
    } catch (e) {
      emit(ContactsError('Failed to delete: $e'));
    }
  }
}