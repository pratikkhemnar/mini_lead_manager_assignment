import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/lead_provider.dart';
import '../models/lead.dart';
import '../widgets/lead_tile.dart';
import 'add_edit_lead_screen.dart';
import 'lead_detail_screen.dart';

class LeadListScreen extends StatefulWidget {
  const LeadListScreen({super.key});

  @override
  State<LeadListScreen> createState() => _LeadListScreenState();
}

class _LeadListScreenState extends State<LeadListScreen> {
  final TextEditingController _searchController = TextEditingController();
  final _statusFilters = ['All', 'New', 'Contacted', 'Converted', 'Lost'];

  @override
  void initState() {
    super.initState();
    _searchController.addListener(_onSearchChanged);
  }

  void _onSearchChanged() {
    context.read<LeadProvider>().setSearch(_searchController.text);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _navigateToAddLead() async {
    final added = await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const AddEditLeadScreen()),
    );
    if (added == true) {
      context.read<LeadProvider>().loadLeads();
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<LeadProvider>();
    final leads = provider.filteredLeads;
    final isEmpty = leads.isEmpty;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Lead Manager'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(provider.themeMode == ThemeMode.light
                ? Icons.dark_mode_outlined
                : Icons.light_mode_outlined),
            onPressed: provider.toggleTheme,
            tooltip: 'Toggle theme',
          ),
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: _navigateToAddLead,
            tooltip: 'Add new lead',
          ),
        ],
      ),
      body: Column(
        children: [
          // Search and Filter Section
          _buildSearchFilterSection(provider),

          // Leads List
          Expanded(
            child: isEmpty
                ? _buildEmptyState(provider)
                : _buildLeadsList(leads, provider),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _navigateToAddLead,
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildSearchFilterSection(LeadProvider provider) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceVariant.withOpacity(0.3),
        border: Border(
          bottom: BorderSide(
            color: Theme.of(context).dividerColor.withOpacity(0.1),
          ),
        ),
      ),
      child: Column(
        children: [
          // Search Bar
          TextField(
            controller: _searchController,
            decoration: InputDecoration(
              hintText: 'Search leads...',
              prefixIcon: const Icon(Icons.search),
              suffixIcon: _searchController.text.isNotEmpty
                  ? IconButton(
                icon: const Icon(Icons.clear),
                onPressed: () {
                  _searchController.clear();
                  provider.setSearch('');
                },
              )
                  : null,
              filled: true,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const SizedBox(height: 12),

          // Status Filter Chips
          SizedBox(
            height: 40,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: _statusFilters.map((status) {
                final isSelected = provider.filterStatus == status;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: FilterChip(
                    label: Text(status),
                    selected: isSelected,
                    onSelected: (_) => provider.setFilter(status),
                    backgroundColor: Theme.of(context).colorScheme.surface,
                    selectedColor: Theme.of(context).colorScheme.primaryContainer,
                    labelStyle: TextStyle(
                      color: isSelected
                          ? Theme.of(context).colorScheme.onPrimaryContainer
                          : Theme.of(context).colorScheme.onSurface,
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState(LeadProvider provider) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.people_outline,
              size: 64,
              color: Theme.of(context).colorScheme.outline,
            ),
            const SizedBox(height: 16),
            Text(
              provider.searchQuery.isNotEmpty || provider.filterStatus != 'All'
                  ? 'No matching leads found'
                  : 'No leads yet',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              provider.searchQuery.isNotEmpty || provider.filterStatus != 'All'
                  ? 'Try adjusting your search or filter'
                  : 'Start by adding your first lead',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).colorScheme.outline,
              ),
            ),
            const SizedBox(height: 24),
            if (provider.searchQuery.isEmpty && provider.filterStatus == 'All')
              FilledButton.icon(
                onPressed: _navigateToAddLead,
                icon: const Icon(Icons.add),
                label: const Text('Add First Lead'),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildLeadsList(List<Lead> leads, LeadProvider provider) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      child: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: leads.length,
        separatorBuilder: (_, __) => const SizedBox(height: 8),
        itemBuilder: (context, index) {
          final lead = leads[index];
          return LeadTile(
            lead: lead,
            onTap: () async {
              final changed = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => LeadDetailScreen(lead: lead),
                ),
              );
              if (changed == true) {
                provider.loadLeads();
              }
            },
          );
        },
      ),
    );
  }
}