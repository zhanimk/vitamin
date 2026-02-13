
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:myapp/models/vitamin.dart';
import 'package:myapp/providers/daily_plan_provider.dart';
import 'package:provider/provider.dart';

class AddEditVitaminScreen extends StatefulWidget {
  final Vitamin? vitamin;

  const AddEditVitaminScreen({super.key, this.vitamin});

  @override
  State<AddEditVitaminScreen> createState() => _AddEditVitaminScreenState();
}

class _AddEditVitaminScreenState extends State<AddEditVitaminScreen> {
  final _formKey = GlobalKey<FormState>();
  late String _name;
  late String _dosage;
  late String _time;
  late String _icon;

  final Map<String, IconData> _iconMap = {
    'wb_sunny_outlined': Icons.wb_sunny_outlined,
    'waves_outlined': Icons.waves_outlined,
    'light_mode_outlined': Icons.light_mode_outlined,
    'bedtime_outlined': Icons.bedtime_outlined,
  };

  @override
  void initState() {
    super.initState();
    _name = widget.vitamin?.name ?? '';
    _dosage = widget.vitamin?.dosage ?? '';
    _time = widget.vitamin?.time ?? 'Morning';
    _icon = widget.vitamin?.icon ?? 'wb_sunny_outlined';
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.vitamin != null;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        title: Text(isEditing ? 'Edit Vitamin' : 'Add Vitamin'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: <Widget>[
              _buildTextFormField(
                label: 'Vitamin Name',
                initialValue: _name,
                onSaved: (value) => _name = value!,
              ),
              const SizedBox(height: 16),
              _buildTextFormField(
                label: 'Dosage (e.g., 500mg, 1 tablet)',
                initialValue: _dosage,
                onSaved: (value) => _dosage = value!,
              ),
              const SizedBox(height: 16),
              _buildTimeDropdown(),
              const SizedBox(height: 16),
              _buildIconDropdown(),
              const SizedBox(height: 32),
              ElevatedButton(
                 style: ElevatedButton.styleFrom(
                  backgroundColor: colorScheme.primary,
                  foregroundColor: colorScheme.onPrimary,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    _formKey.currentState!.save();
                    final newVitamin = Vitamin(
                      id: widget.vitamin?.id ?? DateTime.now().toString(),
                      name: _name,
                      dosage: _dosage,
                      time: _time,
                      icon: _icon,
                      isTaken: widget.vitamin?.isTaken ?? false,
                    );

                    final provider = Provider.of<DailyPlanProvider>(context, listen: false);
                    if (isEditing) {
                      provider.updateVitamin(widget.vitamin!.id, newVitamin);
                    } else {
                      provider.addVitamin(newVitamin);
                    }
                    context.pop();
                  }
                },
                child: Text(isEditing ? 'Update Vitamin' : 'Add Vitamin'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextFormField({required String label, required String initialValue, required FormFieldSetter<String> onSaved}) {
    return TextFormField(
      initialValue: initialValue,
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
      validator: (value) => value == null || value.isEmpty ? 'Please enter a value' : null,
      onSaved: onSaved,
    );
  }

  Widget _buildTimeDropdown() {
    return DropdownButtonFormField<String>(
      initialValue: _time,
      decoration: InputDecoration(
        labelText: 'Time of Day',
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
      items: <String>['Morning', 'Afternoon', 'Evening']
          .map<DropdownMenuItem<String>>((String value) {
        return DropdownMenuItem<String>(
          value: value,
          child: Text(value),
        );
      }).toList(),
      onChanged: (String? newValue) {
        setState(() {
          _time = newValue!;
        });
      },
    );
  }

  Widget _buildIconDropdown() {
    return DropdownButtonFormField<String>(
      initialValue: _icon,
      decoration: InputDecoration(
        labelText: 'Icon',
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
      items: _iconMap.entries.map<DropdownMenuItem<String>>((entry) {
        return DropdownMenuItem<String>(
          value: entry.key,
          child: Row(
            children: [
              Icon(entry.value),
              const SizedBox(width: 10),
              Text(entry.key),
            ],
          ),
        );
      }).toList(),
      onChanged: (String? newValue) {
        setState(() {
          _icon = newValue!;
        });
      },
    );
  }
}
