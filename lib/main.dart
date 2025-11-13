import 'package:flutter/material.dart';
import 'splash_screen.dart';
import 'archive_screen.dart';
import 'job_listing_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Smartr Clone',
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/archive': (context) => const ArchiveScreen(),
        '/listing': (context) => const JobListingScreen(),
      },
    );
  }
}
