import 'package:flutter/material.dart';
import '../db/database_helper.dart';
import '../models/lead.dart';

class LeadProvider extends ChangeNotifier {
  List<Lead> _leads = [];
  String _filterStatus = 'All';
  String _searchQuery = '';
  ThemeMode _themeMode = ThemeMode.light;

  List<Lead> get leads => _leads;
  String get filterStatus => _filterStatus;
  String get searchQuery => _searchQuery;
  ThemeMode get themeMode => _themeMode;

  final DatabaseHelper _db = DatabaseHelper.instance;

  Future<void> loadLeads() async {
    _leads = await _db.getAllLeads();
    notifyListeners();
  }

  Future<void> addLead(Lead lead) async {
    await _db.insertLead(lead);
    await loadLeads();
  }

  Future<void> updateLead(Lead lead) async {
    await _db.updateLead(lead);
    await loadLeads();
  }

  Future<void> deleteLead(int id) async {
    await _db.deleteLead(id);
    await loadLeads();
  }

  void setFilter(String status) {
    _filterStatus = status;
    notifyListeners();
  }

  void setSearch(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  List<Lead> get filteredLeads {
    var filtered = _leads;

    // Apply status filter
    if (_filterStatus != 'All') {
      filtered = filtered.where((lead) => lead.status == _filterStatus).toList();
    }

    // Apply search filter
    if (_searchQuery.isNotEmpty) {
      filtered = filtered.where((lead) =>
          lead.name.toLowerCase().contains(_searchQuery.toLowerCase())
      ).toList();
    }

    return filtered;
  }

  void toggleTheme() {
    _themeMode = _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
  }
}