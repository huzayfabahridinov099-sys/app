import 'package:app/providers/doctor_provider.dart';
import 'package:app/screens/favorites_screen.dart';
import 'package:app/widgets/doctor_card.dart';
import 'package:app/widgets/service_card.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
 
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
 
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}
 
class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  final TextEditingController _searchController = TextEditingController();
 
  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEEF2FF),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: _selectedIndex == 0
                  ? _buildHomeContent()
                  : _selectedIndex == 2
                      ? const FavoritesScreen()
                      : _buildPlaceholder(
                          _selectedIndex == 1 ? 'Schedule' : 'Profile'),
            ),
            _buildBottomNav(),
          ],
        ),
      ),
    );
  }
 
  // ── Home content ────────────────────────────────────────────
  Widget _buildHomeContent() {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 16),
 
          // Top bar
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CircleAvatar(
                radius: 24,
                backgroundColor: const Color(0xFF3B6EFF),
                backgroundImage: const AssetImage('assets/images/p.png'),
                onBackgroundImageError: (_, __) {},
                child: const SizedBox.shrink(),
              ),
              // Favorites badge
              Consumer<DoctorProvider>(
                builder: (_, provider, __) {
                  final count = provider.favoriteDoctors.length;
                  return Stack(
                    children: [
                      _iconCircle(Icons.notifications_none),
                      if (count > 0)
                        Positioned(
                          right: 0,
                          top: 0,
                          child: Container(
                            width: 16,
                            height: 16,
                            decoration: const BoxDecoration(
                              color: Colors.red,
                              shape: BoxShape.circle,
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              '$count',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 9,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                    ],
                  );
                },
              ),
            ],
          ),
          const SizedBox(height: 14),
 
          // Greeting
          RichText(
            text: const TextSpan(
              style: TextStyle(fontSize: 24, color: Color(0xFF1A1A2E)),
              children: [
                TextSpan(
                  text: 'Hello ',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                TextSpan(
                  text: 'Hamza !',
                  style: TextStyle(
                    fontWeight: FontWeight.w400,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
 
          // Search box — connected to Provider
          Row(
            children: [
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 14, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.07),
                        blurRadius: 10,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: TextField(
                    controller: _searchController,
                    onChanged: (v) =>
                        context.read<DoctorProvider>().setSearchQuery(v),
                    decoration: const InputDecoration(
                      hintText: 'Search doctor or specialty...',
                      hintStyle: TextStyle(color: Colors.grey, fontSize: 13),
                      border: InputBorder.none,
                      icon: Icon(Icons.search, color: Colors.grey, size: 20),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              _iconCircle(Icons.tune, radius: 13),
            ],
          ),
          const SizedBox(height: 24),
 
          // Services
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Services',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1A1A2E),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 14, vertical: 7),
                decoration: BoxDecoration(
                  color: const Color(0xFF3B6EFF),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  'See all  ›',
                  style: TextStyle(color: Colors.white, fontSize: 13),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
 
          Row(
            children: const [
              ServiceCard(icon: Icons.medical_services, label: 'Odontology'),
              ServiceCard(icon: Icons.psychology, label: 'Neurology'),
              ServiceCard(icon: Icons.favorite, label: 'Cardiology'),
            ],
          ),
          const SizedBox(height: 24),
 
          // Top Doctors
          const Text(
            'Top Doctors',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1A1A2E),
            ),
          ),
          const SizedBox(height: 14),
 
          // Doctor list — reads filtered list from Provider
          Consumer<DoctorProvider>(
            builder: (_, provider, __) {
              final list = provider.filteredDoctors;
              if (list.isEmpty) {
                return const Padding(
                  padding: EdgeInsets.symmetric(vertical: 30),
                  child: Center(
                    child: Text(
                      'No doctors found.',
                      style: TextStyle(color: Colors.grey),
                    ),
                  ),
                );
              }
              return Column(
                children: list.map((doc) => DoctorCard(doctor: doc)).toList(),
              );
            },
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
 
  // ── Bottom nav ───────────────────────────────────────────────
  Widget _buildBottomNav() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (i) => setState(() => _selectedIndex = i),
        backgroundColor: Colors.transparent,
        elevation: 0,
        selectedItemColor: const Color(0xFF3B6EFF),
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
              icon: Icon(Icons.home_rounded), label: 'Home'),
          BottomNavigationBarItem(
              icon: Icon(Icons.calendar_month), label: 'Schedule'),
          BottomNavigationBarItem(
              icon: Icon(Icons.favorite_border), label: 'Favorites'),
          BottomNavigationBarItem(
              icon: Icon(Icons.person_outline), label: 'Profile'),
        ],
      ),
    );
  }
 
  Widget _buildPlaceholder(String title) {
    return Center(
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.bold,
          color: Colors.grey,
        ),
      ),
    );
  }
 
  Widget _iconCircle(IconData icon, {double radius = 21}) {
    return Container(
      width: radius * 2,
      height: radius * 2,
      decoration: BoxDecoration(
        color: Colors.white,
        shape: radius == 21 ? BoxShape.circle : BoxShape.rectangle,
        borderRadius: radius != 21 ? BorderRadius.circular(13) : null,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 8,
          ),
        ],
      ),
      child: Icon(icon, size: 22),
    );
  }
}