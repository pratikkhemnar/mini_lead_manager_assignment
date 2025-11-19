import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/lead.dart';
import '../providers/lead_provider.dart';

class AddEditLeadScreen extends StatefulWidget {
  final Lead? lead;
  const AddEditLeadScreen({super.key, this.lead});

  @override
  State<AddEditLeadScreen> createState() => _AddEditLeadScreenState();
}

class _AddEditLeadScreenState extends State<AddEditLeadScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _contactController;
  late final TextEditingController _notesController;
  late String _status;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.lead?.name ?? '');
    _contactController = TextEditingController(text: widget.lead?.contact ?? '');
    _notesController = TextEditingController(text: widget.lead?.notes ?? '');
    _status = widget.lead?.status ?? 'New';
  }

  @override
  void dispose() {
    _nameController.dispose();
    _contactController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _saveLead() async {
    if (!_formKey.currentState!.validate()) return;

    final provider = context.read<LeadProvider>();
    final lead = Lead(
      id: widget.lead?.id,
      name: _nameController.text.trim(),
      contact: _contactController.text.trim(),
      notes: _notesController.text.trim(),
      status: _status,
      createdAt: widget.lead?.createdAt,
    );

    if (widget.lead == null) {
      await provider.addLead(lead);
    } else {
      await provider.updateLead(lead);
    }

    if (mounted) {
      Navigator.pop(context, true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.lead != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEdit ? 'Edit Lead' : 'Add Lead'),
        actions: [
          IconButton(
            icon: const Icon(Icons.save),
            onPressed: _saveLead,
            tooltip: 'Save lead',
          ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // Status Dropdown
            DropdownButtonFormField<String>(
              value: _status,
              decoration: const InputDecoration(
                labelText: 'Status',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.flag),
              ),
              items: ['New', 'Contacted', 'Converted', 'Lost']
                  .map((status) => DropdownMenuItem(
                value: status,
                child: Text(status),
              ))
                  .toList(),
              onChanged: (value) => setState(() => _status = value!),
            ),
            const SizedBox(height: 16),

            // Name Field
            TextFormField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Full Name *',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.person),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Please enter a name';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),

            // Contact Field
            TextFormField(
              controller: _contactController,
              decoration: const InputDecoration(
                labelText: 'Contact *',
                hintText: 'Phone or email',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.contact_phone),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Please enter contact information';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),

            // Notes Field
            TextFormField(
              controller: _notesController,
              decoration: const InputDecoration(
                labelText: 'Notes',
                border: OutlineInputBorder(),
                alignLabelWithHint: true,
                prefixIcon: Icon(Icons.notes),
              ),
              maxLines: 4,
            ),
            const SizedBox(height: 24),

            // Save Button
            FilledButton(
              onPressed: _saveLead,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Text(
                  isEdit ? 'Update Lead' : 'Create Lead',
                  style: const TextStyle(fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}