// lib/blocs/scan/scan_bloc.dart
import 'package:bloc/bloc.dart';

import '../../core/errors/app_exceptions.dart';
import '../../repositories/scan_repository.dart';
import 'scan_event.dart';
import 'scan_state.dart';

class ScanBloc extends Bloc<ScanEvent, ScanState> {
  final ScanRepository _repository;

  ScanBloc(this._repository) : super(ScanInitial()) {
    on<PickImageEvent>(_onPickImage);
    on<TakePhotoEvent>(_onTakePhoto);
    on<ProcessImageEvent>(_onProcessImage);
  }

  Future<void> _onPickImage(PickImageEvent event, Emitter<ScanState> emit) async {
    emit(ScanLoading());
    try {
      final file = await _repository.pickImageFromGallery();
      if (file != null) {
        add(ProcessImageEvent(file));
      } else {
        emit(ScanInitial());
      }
    } catch (e) {
      emit(ScanFailure(AppException('Failed to pick image: $e')));
    }
  }

  Future<void> _onTakePhoto(TakePhotoEvent event, Emitter<ScanState> emit) async {
    emit(ScanLoading());
    try {
      final file = await _repository.takePhoto();
      if (file != null) {
        add(ProcessImageEvent(file));
      } else {
        emit(ScanInitial());
      }
    } catch (e) {
      emit(ScanFailure(AppException('Failed to take photo: $e')));
    }
  }

  Future<void> _onProcessImage(ProcessImageEvent event, Emitter<ScanState> emit) async {
    emit(ScanLoading());
    try {
      final contact = await _repository.processImage(event.imageFile.path);
      emit(ScanSuccess(contact));
    } catch (e) {
      emit(ScanFailure(AppException('Failed to process image: $e')));
    }
  }
}