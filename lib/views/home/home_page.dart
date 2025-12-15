import 'package:flutter/material.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';

// Import halaman lain
import '../product/product_list_page.dart';
import '../sales/record_sale_page.dart';

///////////////////////////////////////////////////////////////////////////////
// HOME PAGE (BOTTOM NAV)
///////////////////////////////////////////////////////////////////////////////
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _index = 0;

  final screens = const [HomeDashboard(), ProductListPage(), RecordSalePage()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      backgroundColor: const Color(0xFFF5F7F8),
      body: screens[_index],
      bottomNavigationBar: CurvedNavigationBar(
        index: 0,
        height: 60,
        backgroundColor: Colors.transparent,
        color: const Color(0xFFFFC857),
        buttonBackgroundColor: const Color(0xFFFFB703),
        animationDuration: const Duration(milliseconds: 300),
        items: const [
          Icon(Icons.home, color: Colors.white),
          Icon(Icons.inventory_2, color: Colors.white),
          Icon(Icons.point_of_sale, color: Colors.white),
          Icon(Icons.insert_chart, color: Colors.white),
        ],
        onTap: (value) => setState(() => _index = value),
      ),
    );
  }
}

///////////////////////////////////////////////////////////////////////////////
// HOME DASHBOARD
///////////////////////////////////////////////////////////////////////////////
class HomeDashboard extends StatelessWidget {
  const HomeDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        child: Column(
          children: [
            _header(),
            _walletCard(),
            _planCard(context),
            const SizedBox(height: 8),
            _menuGrid(context),
            const SizedBox(height: 90),
          ],
        ),
      ),
    );
  }

  // ================= HEADER (PROFESSIONAL WAVE) =================
  Widget _header() {
    return ClipPath(
      clipper: HeaderClipper(),
      child: Container(
        height: 220,
        padding: const EdgeInsets.fromLTRB(20, 50, 20, 30),
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFFFD166), Color(0xFFFFC857), Color(0xFFFFB703)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top Bar
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text(
                  "Selamat pagi 👋",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Colors.black87,
                  ),
                ),
                Row(
                  children: [
                    Icon(Icons.person_outline, color: Colors.black87),
                    SizedBox(width: 16),
                    Icon(Icons.notifications_none, color: Colors.black87),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 18),

            // App / Store Name
            const Text(
              "FlexiFlow",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.w800,
                letterSpacing: 0.4,
                color: Colors.black,
              ),
            ),

            const SizedBox(height: 6),

            Text(
              "Kelola bisnis dengan lebih rapi & cepat",
              style: TextStyle(
                fontSize: 13,
                color: Colors.black.withOpacity(0.7),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ================= WALLET =================
  Widget _walletCard() {
    return Container(
      margin: const EdgeInsets.all(20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 10)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Omzet Hari Ini", style: TextStyle(color: Colors.grey)),
          const SizedBox(height: 6),
          const Text(
            "Rp 1.250.000",
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 14),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 12),
            decoration: BoxDecoration(
              color: const Color(0xFFF5F7F8),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Text(
              "Lihat Aktivitas Terakhir",
              textAlign: TextAlign.center,
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }

  // ================= PLAN CARD (CATAT PENJUALAN) =================
  Widget _planCard(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.orange.shade50, // Warna pembeda lebih terang
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.orange.shade200, width: 1.5),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 6)],
      ),
      child: Row(
        children: [
          const Icon(Icons.edit_calendar, size: 40, color: Colors.orange),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text("Sering lupa catat transaksi?"),
                SizedBox(height: 4),
                Text(
                  "Catat Penjualan",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ================= MENU GRID =================
  Widget _menuGrid(BuildContext context) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.all(20),
      crossAxisCount: 1,
      crossAxisSpacing: 16,
      mainAxisSpacing: 16,
      childAspectRatio: 4.2,
      children: [
        _menuItem(
          "Penjualan",
          Icons.point_of_sale,
          Colors.green,
          () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const RecordSalePage()),
          ),
        ),
        _menuItem(
          "Kelola Stok",
          Icons.inventory,
          Colors.orange,
          () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const ProductListPage()),
          ),
        ),
        _menuItem(
          "Laporan",
          Icons.insert_chart,
          Colors.blue,
          () {},
        ),
      ],
    );
  }

  // ================= MENU ITEM =================
  Widget _menuItem(
      String title, IconData icon, Color color, VoidCallback onTap) {
    return InkWell(
      borderRadius: BorderRadius.circular(25),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 8)],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // ================= ICON =================
            Icon(
              icon,
              color: color,
              size: 36, // Ikon seragam untuk semua menu
            ),
            const SizedBox(width: 15),
            // ================= TEXT =================
            Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

///////////////////////////////////////////////////////////////////////////////
// HEADER CLIPPER (WAVE SHAPE)
///////////////////////////////////////////////////////////////////////////////
class HeaderClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();

    path.lineTo(0, size.height - 40);

    path.quadraticBezierTo(
      size.width * 0.25,
      size.height,
      size.width * 0.5,
      size.height - 30,
    );

    path.quadraticBezierTo(
      size.width * 0.75,
      size.height - 60,
      size.width,
      size.height - 40,
    );

    path.lineTo(size.width, 0);
    path.close();

    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
