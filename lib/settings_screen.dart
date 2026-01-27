import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:myapp/main.dart';
import 'package:provider/provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: Colors.transparent, // Use gradient background
      appBar: AppBar(
        title: Text('Settings', style: GoogleFonts.playfairDisplay(textStyle: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold))),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Appearance',
              style: GoogleFonts.lato(
                textStyle: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Choose your preferred light or dark interface.',
              style: GoogleFonts.lato(
                textStyle: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurface.withOpacity(0.7)),
              ),
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildThemeChoiceCard(
                  context,
                  label: 'Light',
                  icon: Icons.wb_sunny_outlined,
                  isSelected: themeProvider.themeMode == ThemeMode.light,
                  onTap: () => themeProvider.setTheme(ThemeMode.light),
                ),
                _buildThemeChoiceCard(
                  context,
                  label: 'Dark',
                  icon: Icons.nightlight_round,
                  isSelected: themeProvider.themeMode == ThemeMode.dark,
                  onTap: () => themeProvider.setTheme(ThemeMode.dark),
                ),
                _buildThemeChoiceCard(
                  context,
                  label: 'System',
                  icon: Icons.settings_brightness_outlined,
                  isSelected: themeProvider.themeMode == ThemeMode.system,
                  onTap: () => themeProvider.setTheme(ThemeMode.system),
                ),
              ],
            ),
            const Divider(height: 50, thickness: 1),
            // Future settings can be added here
          ],
        ),
      ),
    );
  }

  Widget _buildThemeChoiceCard(
    BuildContext context, {
    required String label,
    required IconData icon,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          margin: const EdgeInsets.symmetric(horizontal: 6.0),
          padding: const EdgeInsets.symmetric(vertical: 24),
          decoration: BoxDecoration(
            color: isSelected
                ? colorScheme.primary.withOpacity(0.2)
                : colorScheme.surface.withOpacity(0.8),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: isSelected ? colorScheme.primary : Colors.transparent,
              width: 2.5,
            ),
            boxShadow: isSelected ? [
              BoxShadow(
                color: colorScheme.primary.withOpacity(0.3),
                blurRadius: 10,
                spreadRadius: 2,
              )
            ] : [],
          ),
          child: Column(
            children: [
              Icon(icon, size: 32, color: isSelected ? colorScheme.primary : colorScheme.onSurface),
              const SizedBox(height: 12),
              Text(
                label,
                style: GoogleFonts.lato(
                  fontWeight: FontWeight.bold,
                   fontSize: 16,
                  color: isSelected ? colorScheme.primary : colorScheme.onSurface,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}