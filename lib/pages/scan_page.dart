// lib/pages/scan_page.dart
import 'package:cardsnap/blocs/scan/scan_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../blocs/scan/scan_bloc.dart';     // Bloc
import '../blocs/scan/scan_event.dart';     // ADD THIS LINE
import '../widgets/camera_preview_widget.dart';

class ScanPage extends StatelessWidget {
  const ScanPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Scan Business Card')),
      body: BlocListener<ScanBloc, ScanState>(
        listener: (context, state) {
          if (state is ScanSuccess) {
            context.go('/review', extra: state.contact);
          } else if (state is ScanFailure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.exception.message)),
            );
          }
        },
        child: Column(
          children: [
            const Expanded(child: CameraPreviewWidget()),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Padding(
                padding: const EdgeInsets.only(bottom: 30),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ElevatedButton(
                      onPressed: () => context.read<ScanBloc>().add(TakePhotoEvent()),
                      child: const Text('Take Photo'),
                    ),
                    ElevatedButton(
                      onPressed: () => context.read<ScanBloc>().add(PickImageEvent()),
                      child: const Text('Pick from Gallery'),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}