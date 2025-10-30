// lib/main.dart
import 'package:camera/camera.dart';
import 'package:cardsnap/blocs/contacts/contacts_event.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:path_provider/path_provider.dart';

import 'app_router.dart';
import 'blocs/contacts/contacts_bloc.dart';
import 'blocs/scan/scan_bloc.dart';
import 'models/contact_model.dart';
import 'repositories/contacts_repository.dart';
import 'repositories/scan_repository.dart';
import 'services/text_recognition_service.dart';

late List<CameraDescription> cameras;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize cameras
  cameras = await availableCameras();

  // Initialize Hive
  await Hive.initFlutter();
  Hive.registerAdapter(ContactAdapter());

  final dir = await getApplicationDocumentsDirectory();
  await Hive.openBox<Contact>('contacts', path: dir.path);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider(create: (context) => TextRecognitionService()),
        RepositoryProvider(create: (context) => ScanRepository()),
        RepositoryProvider(create: (context) => ContactsRepository()),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) => ScanBloc(context.read<ScanRepository>()),
          ),
          BlocProvider(
            create: (context) =>
                ContactsBloc(context.read<ContactsRepository>())
                  ..add(LoadContacts()),
          ),
        ],
        child: MaterialApp.router(
          title: 'Business Card Scanner',
          debugShowCheckedModeBanner: false,
          theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.blue),
          routerConfig: appRouter,
        ),
      ),
    );
  }
}
