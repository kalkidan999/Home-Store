// lib/main.dart
import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'features/detail/presentation/pages/listing_detail_page.dart';
import 'features/listings/presentation/pages/listings_page.dart';
import 'injection/injection.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await setupDI();
  runApp(const HomeListApp());
}

class HomeListApp extends StatelessWidget {
  const HomeListApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'HomeList',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: '/',
      onGenerateRoute: (settings) {
        if (settings.name == '/') {
          return MaterialPageRoute(
            builder: (_) => const ListingsPage(),
          );
        }

        // /listing/:id
        final uri = Uri.parse(settings.name ?? '/');
        if (uri.pathSegments.length == 2 &&
            uri.pathSegments.first == 'listing') {
          final id = uri.pathSegments[1];
          return MaterialPageRoute(
            builder: (_) => ListingDetailPage(listingId: id),
          );
        }

        return MaterialPageRoute(builder: (_) => const ListingsPage());
      },
    );
  }
}
