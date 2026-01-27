import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:myapp/providers/daily_plan_provider.dart';
import 'package:provider/provider.dart';
import 'package:myapp/models/vitamin.dart';

class DailyPlanScreen extends StatelessWidget {
  const DailyPlanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final planProvider = Provider.of<DailyPlanProvider>(context);
    final vitamins = planProvider.vitamins;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        title: const Text('Your Daily Plan'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: vitamins.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.sentiment_dissatisfied, size: 80, color: Colors.grey),
                  const SizedBox(height: 20),
                  Text('Your daily plan is empty.', style: Theme.of(context).textTheme.headlineSmall),
                  const SizedBox(height: 10),
                  Text('Add some vitamins to get started.', style: Theme.of(context).textTheme.bodyLarge),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16.0),
              itemCount: vitamins.length,
              itemBuilder: (context, index) {
                final vitamin = vitamins[index];
                return _buildVitaminCard(context, vitamin, planProvider, colorScheme);
              },
            ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.go('/home/daily-plan/add-vitamin'),
        label: const Text('Add Vitamin'),
        icon: const Icon(Icons.add),
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
      ),
    );
  }

  Widget _buildVitaminCard(BuildContext context, Vitamin vitamin, DailyPlanProvider planProvider, ColorScheme colorScheme) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(vertical: 8.0),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      color: colorScheme.surfaceContainerHighest, // Use a more distinct background color
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 12.0),
        title: Text(vitamin.name, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text('${vitamin.dosage} - ${vitamin.time}'),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Checkbox(
              value: vitamin.isTaken,
              onChanged: (bool? value) {
                if (value != null) {
                  planProvider.toggleVitaminTaken(vitamin.id, value);
                }
              },
              activeColor: colorScheme.primary,
            ),
            IconButton(
              icon: const Icon(Icons.edit, color: Colors.grey),
              onPressed: () => context.go('/home/daily-plan/edit-vitamin', extra: vitamin),
            ),
            IconButton(
              icon: const Icon(Icons.delete, color: Colors.redAccent),
              onPressed: () => _showDeleteConfirmation(context, planProvider, vitamin.name, colorScheme),
            ),
          ],
        ),
      ),
    );
  }

  void _showDeleteConfirmation(BuildContext context, DailyPlanProvider planProvider, String vitaminName, ColorScheme colorScheme) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Confirm Deletion'),
          content: Text('Are you sure you want to delete $vitaminName from your plan?'),
          backgroundColor: colorScheme.surface, // Use theme color for dialog background
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          actions: <Widget>[
            TextButton(
              child: Text('Cancel', style: TextStyle(color: colorScheme.onSurface.withAlpha(153))), // 0.6 opacity
              onPressed: () => Navigator.of(context).pop(),
            ),
            TextButton(
              child: const Text('Delete', style: TextStyle(color: Colors.redAccent)),
              onPressed: () {
                planProvider.removeVitamin(vitaminName);
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }
}
