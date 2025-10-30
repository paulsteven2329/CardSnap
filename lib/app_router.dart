import 'package:go_router/go_router.dart';

import 'pages/home_page.dart';
import 'pages/scan_page.dart';
import 'pages/review_page.dart';
import 'pages/contact_detail_page.dart';
import 'models/contact_model.dart';

final GoRouter appRouter = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const HomePage(),
    ),
    GoRoute(
      path: '/scan',
      builder: (context, state) => const ScanPage(),
    ),
    GoRoute(
      path: '/review',
      builder: (context, state) {
        final contact = state.extra as Contact?;
        return ReviewPage(contact: contact ?? Contact(id: DateTime.now().millisecondsSinceEpoch.toString(), rawText: ''));
      },
    ),
    GoRoute(
      path: '/contact/:id',
      builder: (context, state) {
        final id = state.pathParameters['id']!;
        return ContactDetailPage(id: id);
      },
    ),
  ],
);