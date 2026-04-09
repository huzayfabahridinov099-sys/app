import 'package:app/models/doctor.dart';
import 'package:app/providers/doctor_provider.dart';
import 'package:app/widgets/review_card.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class DoctorDetailScreen extends StatelessWidget {
  final Doctor doctor;
 
  const DoctorDetailScreen({super.key, required this.doctor});
 
  static const List<String> _times = [
    '10:30 AM',
    '11:00 AM',
    '11:30 AM',
    '1:00 PM',
    '2:00 PM',
    '3:00 PM',
  ];
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEEF2FF),
      body: SafeArea(
        child: Column(
          children: [
            // ── App bar ────────────────────────────────────────
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
              child: Row(
                children: [
                  _circleBtn(
                    icon: Icons.arrow_back,
                    onTap: () => Navigator.pop(context),
                  ),
                  const SizedBox(width: 12),
                  const Text(
                    'Doctor Profile',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1A1A2E),
                    ),
                  ),
                  const Spacer(),
                  // Favorite button — reads from Provider
                  Consumer<DoctorProvider>(
                    builder: (_, provider, __) {
                      final isFav = provider.isFavorite(doctor.id);
                      return _circleBtn(
                        icon: isFav
                            ? Icons.favorite
                            : Icons.favorite_border,
                        color: isFav ? Colors.red : Colors.grey,
                        onTap: () =>
                            provider.toggleFavorite(doctor.id),
                      );
                    },
                  ),
                ],
              ),
            ),
 
            // ── Scrollable body ────────────────────────────────
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Hero card
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: const Color(0xFF3B6EFF),
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: Row(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(18),
                            child: Image.asset(
                              doctor.imagePath,
                              width: 90,
                              height: 90,
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) => Container(
                                width: 90,
                                height: 90,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(18),
                                ),
                                alignment: Alignment.center,
                                child: Text(
                                  doctor.initial,
                                  style: TextStyle(
                                    color: doctor.avatarColor,
                                    fontSize: 36,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment.start,
                              children: [
                                Text(
                                  doctor.name,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 19,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  doctor.specialization,
                                  style: TextStyle(
                                    color: Colors.white.withOpacity(0.8),
                                    fontSize: 14,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Row(
                                  children: [
                                    const Icon(Icons.star,
                                        color: Color(0xFFFFB800),
                                        size: 16),
                                    const SizedBox(width: 4),
                                    Text(
                                      '${doctor.rating.toStringAsFixed(1)} / 5.0',
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 13,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
 
                    // Stats
                    Row(
                      children: [
                        _StatCard(
                            value: '${doctor.experience}+',
                            label: 'Years Exp.'),
                        const SizedBox(width: 10),
                        _StatCard(
                          value: doctor.patients >= 1000
                              ? '${(doctor.patients / 1000).toStringAsFixed(1)}k'
                              : '${doctor.patients}',
                          label: 'Patients',
                        ),
                        const SizedBox(width: 10),
                        _StatCard(
                            value:
                                doctor.rating.toStringAsFixed(1),
                            label: 'Rating'),
                        const SizedBox(width: 10),
                        _StatCard(
                            value: '\$${doctor.fee}', label: 'Fee'),
                      ],
                    ),
                    const SizedBox(height: 20),
 
                    // About
                    _sectionTitle('About'),
                    const SizedBox(height: 8),
                    Text(
                      doctor.about,
                      style: const TextStyle(
                        fontSize: 13,
                        color: Colors.grey,
                        height: 1.6,
                      ),
                    ),
                    const SizedBox(height: 20),
 
                    // Working hours
                    _sectionTitle('Working Hours'),
                    const SizedBox(height: 10),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.access_time,
                              color: Color(0xFF3B6EFF), size: 18),
                          const SizedBox(width: 8),
                          Text(
                            doctor.time,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF1A1A2E),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
 
                    // Time slots — reads selected index from Provider
                    _sectionTitle('Available Time Slots'),
                    const SizedBox(height: 10),
                    Consumer<DoctorProvider>(
                      builder: (_, provider, __) {
                        final selectedIdx =
                            provider.getSelectedTimeIndex(doctor.id);
                        return Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: _times
                              .asMap()
                              .entries
                              .map(
                                (e) => GestureDetector(
                                  onTap: () => provider
                                      .setSelectedTimeIndex(
                                          doctor.id, e.key),
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 16, vertical: 9),
                                    decoration: BoxDecoration(
                                      color: selectedIdx == e.key
                                          ? const Color(0xFF3B6EFF)
                                          : const Color(0xFFEEF2FF),
                                      borderRadius:
                                          BorderRadius.circular(10),
                                    ),
                                    child: Text(
                                      e.value,
                                      style: TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w600,
                                        color: selectedIdx == e.key
                                            ? Colors.white
                                            : const Color(0xFF3B6EFF),
                                      ),
                                    ),
                                  ),
                                ),
                              )
                              .toList(),
                        );
                      },
                    ),
                    const SizedBox(height: 20),
 
                    // Reviews
                    _sectionTitle('Reviews & Comments'),
                    const SizedBox(height: 10),
                    ...doctor.reviews
                        .map((r) => ReviewCard(review: r)),
                    const SizedBox(height: 16),
                  ],
                ),
              ),
            ),
 
            // ── Book button ────────────────────────────────────
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: Consumer<DoctorProvider>(
                builder: (_, provider, __) {
                  return SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        final idx =
                            provider.getSelectedTimeIndex(doctor.id);
                        final time = _times[idx];
                        // Save appointment via Provider
                        provider.bookAppointment(
                          doctorId: doctor.id,
                          doctorName: doctor.name,
                          time: time,
                        );
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              '✅ Appointment booked at $time with ${doctor.name}!',
                            ),
                            backgroundColor: const Color(0xFF3B6EFF),
                            behavior: SnackBarBehavior.floating,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        );
                      },
                      icon: const Icon(Icons.calendar_month, size: 20),
                      label: const Text(
                        'Book Appointment',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF3B6EFF),
                        foregroundColor: Colors.white,
                        padding:
                            const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18),
                        ),
                        elevation: 4,
                      ),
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
 
  Widget _sectionTitle(String title) => Text(
        title,
        style: const TextStyle(
          fontSize: 17,
          fontWeight: FontWeight.bold,
          color: Color(0xFF1A1A2E),
        ),
      );
 
  Widget _circleBtn({
    required IconData icon,
    Color color = Colors.black87,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 42,
        height: 42,
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 8,
            ),
          ],
        ),
        child: Icon(icon, size: 20, color: color),
      ),
    );
  }
}
 
// ── Stat Card ─────────────────────────────────────────────────
 
class _StatCard extends StatelessWidget {
  final String value;
  final String label;
 
  const _StatCard({required this.value, required this.label});
 
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding:
            const EdgeInsets.symmetric(vertical: 14, horizontal: 6),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 8,
            ),
          ],
        ),
        child: Column(
          children: [
            Text(
              value,
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
                color: Color(0xFF3B6EFF),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style:
                  const TextStyle(fontSize: 10, color: Colors.grey),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}