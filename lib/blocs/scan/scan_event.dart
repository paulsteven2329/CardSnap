import 'dart:io';

abstract class ScanEvent {}

class PickImageEvent extends ScanEvent {}

class TakePhotoEvent extends ScanEvent {}

class ProcessImageEvent extends ScanEvent {
  final File imageFile;
  ProcessImageEvent(this.imageFile);
}