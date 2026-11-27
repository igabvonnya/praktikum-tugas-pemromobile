
import 'package:flutter/material.dart';
import '../lib/theme/app_theme.dart';
import '../lib/widgets/app_button.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Personal Profile Card',
      theme: AppTheme.theme,
      home: const ProfilePage(),
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Card(
            color: Colors.white,
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(17),
            ),
            child: Padding(
              padding: const EdgeInsets.all(25),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: 58,
                      height: 58,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.teal,
                      ),
                      child: const Icon(
                        Icons.person,
                        size: 32,
                        color: Colors.white,
                      ),
                    ),
                  ),

                  const SizedBox(height: 17),

                  const Center(
                    child: Text('Gabriel Yannov'),
                  ),

                  const SizedBox(height: 17),

                  const Text('NIM: 20250801269'),

                  const SizedBox(height: 8),

                  const Text('Program Studi: Teknik Informatika'),

                  const SizedBox(height: 8),

                  const Text(
                    'Saya mahasiswa yang tertarik pada pemrograman, '
                        'pengembangan aplikasi, dan teknologi. Saya ingin '
                        'terus mengembangkan kemampuan melalui proyek '
                        'dan pembelajaran.',
                  ),

                  const SizedBox(height: 20),

                  AppButton(
                    label: 'Kunjungi GitHub Saya',
                    icon: Icons.code,
                    url: 'https://github.com/igabvonnya',
                    height: 49,
                    borderRadius: 13,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}