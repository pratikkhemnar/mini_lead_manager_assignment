import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/lead.dart';
import '../providers/lead_provider.dart';
import 'add_edit_lead_screen.dart';
import '../widgets/status_badge.dart';
import 'package:intl/intl.dart';

class LeadDetailScreen extends StatelessWidget {
  final Lead lead;
  const LeadDetailScreen({super.key, required this.lead});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<LeadProvider>(context, listen: false);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lead Details'),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () async {
              final changed = await Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => AddEditLeadScreen(lead: lead)));
              if (changed == true) provider.loadLeads();
            },
          ),
          IconButton(
            icon: const Icon(Icons.delete),
            onPressed: () async {
              final ok = await showDialog<bool>(
                  context: context,
                  builder: (_) => AlertDialog(
                    title: const Text('Delete lead?'),
                    content: const Text('This action cannot be undone.'),
                    actions: [
                      TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Cancel')),
                      ElevatedButton(onPressed: () => Navigator.pop(context, true), child: const Text('Delete')),
                    ],
                  ));
              if (ok == true) {
                await provider.deleteLead(lead.id!);
                Navigator.pop(context, true);
              }
            },
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(lead.name, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              StatusBadge(status: lead.status),
            ],
          ),
          const SizedBox(height: 8),
          Text('Contact: ${lead.contact}', style: const TextStyle(fontSize: 16)),
          const SizedBox(height: 12),
          Text('Notes:', style: TextStyle(fontWeight: FontWeight.bold, color: Theme.of(context).colorScheme.primary)),
          const SizedBox(height: 6),
          Text(lead.notes.isEmpty ? '— No notes' : lead.notes),
          const SizedBox(height: 12),
          Text('Created: ${DateFormat.yMMMd().add_jm().format(lead.createdAt)}'),
          const SizedBox(height: 20),
          const Text('Change status', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            children: ['New', 'Contacted', 'Converted', 'Lost'].map((s) {
              return ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: s == lead.status ? Theme.of(context).colorScheme.secondary : null,
                ),
                onPressed: () async {
                  final newLead = Lead(
                    id: lead.id,
                    name: lead.name,
                    contact: lead.contact,
                    notes: lead.notes,
                    status: s,
                    createdAt: lead.createdAt,
                  );
                  await provider.updateLead(newLead);
                  Navigator.pop(context, true);
                },
                child: Text(s),
              );
            }).toList(),
          )
        ]),
      ),
    );
  }
}
