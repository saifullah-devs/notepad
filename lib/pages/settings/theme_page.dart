import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:notepad/providers/theme_provider.dart';
import 'package:notepad/utils/app_colors.dart';
import 'package:notepad/utils/app_style.dart';

class ThemePage extends ConsumerWidget {
  const ThemePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeState = ref.watch(themeProvider);
    final notifier = ref.read(themeProvider.notifier);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Theme Settings'),
        centerTitle: true,
        backgroundColor: themeState.isDarkMode
            ? AppColors.darkPrimary
            : AppColors.lightPrimary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Choose Theme', style: AppStyle.title(context)),
            const SizedBox(height: 16),

            // Light Mode Option
            RadioListTile<bool>(
              value: false,
              groupValue: themeState.isDarkMode,
              title: Text('Light Mode', style: AppStyle.body(context)),
              secondary: const Icon(Icons.wb_sunny, color: Colors.orange),
              activeColor: AppColors.lightPrimary,
              onChanged: (value) => notifier.setTheme(value!),
            ),

            // Dark Mode Option
            RadioListTile<bool>(
              value: true,
              groupValue: themeState.isDarkMode,
              title: Text('Dark Mode', style: AppStyle.body(context)),
              secondary: const Icon(Icons.nights_stay, color: Colors.blueGrey),
              activeColor: AppColors.darkPrimary,
              onChanged: (value) => notifier.setTheme(value!),
            ),

            const Divider(height: 40),
            Text('Preview Tiles', style: AppStyle.subtitle(context)),
            const SizedBox(height: 10),

            Expanded(
              child: ListView.builder(
                itemCount: 3,
                itemBuilder: (context, index) {
                  return Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: AppStyle.getTileColor(context, index),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      'This is a preview of Tile #$index',
                      style: AppStyle.body(context),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
