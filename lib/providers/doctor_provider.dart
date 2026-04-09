import 'package:app/data/doctors_data.dart';
import 'package:app/models/doctor.dart';
import 'package:flutter/material.dart';

class DoctorProvider extends ChangeNotifier {
  // ── All doctors list ──────────────────────────────────────
  final List<Doctor> _doctors = doctorList;

  List<Doctor> get doctors => List.unmodifiable(_doctors);

  // ── Favorites ─────────────────────────────────────────────
  final Set<String> _favoriteIds = {};

  bool isFavorite(String doctorId) => _favoriteIds.contains(doctorId);

  void toggleFavorite(String doctorId) {
    if (_favoriteIds.contains(doctorId)) {
      _favoriteIds.remove(doctorId);
    } else {
      _favoriteIds.add(doctorId);
    }
    notifyListeners();
  }

  List<Doctor> get favoriteDoctors =>
      _doctors.where((d) => _favoriteIds.contains(d.id)).toList();

  // ── Selected time slot per doctor ─────────────────────────
  final Map<String, int> _selectedTimeIndex = {};

  int getSelectedTimeIndex(String doctorId) =>
      _selectedTimeIndex[doctorId] ?? 0;

  void setSelectedTimeIndex(String doctorId, int index) {
    _selectedTimeIndex[doctorId] = index;
    notifyListeners();
  }

  // ── Booked appointments ───────────────────────────────────
  final List<Map<String, String>> _appointments = [];

  List<Map<String, String>> get appointments =>
      List.unmodifiable(_appointments);

  void bookAppointment({
    required String doctorId,
    required String doctorName,
    required String time,
  }) {
    _appointments.add({
      'doctorId': doctorId,
      'doctorName': doctorName,
      'time': time,
      'bookedAt': DateTime.now().toString(),
    });
    notifyListeners();
  }

  // ── Search ────────────────────────────────────────────────
  String _searchQuery = '';

  String get searchQuery => _searchQuery;

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  List<Doctor> get filteredDoctors {
    if (_searchQuery.isEmpty) return _doctors;
    return _doctors
        .where(
          (d) =>
              d.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
              d.specialization
                  .toLowerCase()
                  .contains(_searchQuery.toLowerCase()),
        )
        .toList();
  }
}