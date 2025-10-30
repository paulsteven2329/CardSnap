

import 'package:cardsnap/models/contact_model.dart';

import '../../core/errors/app_exceptions.dart';

abstract class ScanState {}

class ScanInitial extends ScanState {}

class ScanLoading extends ScanState {}

class ScanSuccess extends ScanState {
  final Contact contact;
  ScanSuccess(this.contact);
}

class ScanFailure extends ScanState {
  final AppException exception;
  ScanFailure(this.exception);
}