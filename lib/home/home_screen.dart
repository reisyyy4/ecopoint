import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../models/user_model.dart';
import '../profile/profile_screen.dart'; // Import halaman profil

class HomeScreen extends StatefulWidget {
  final User user;

  const HomeScreen({super.key, required this.user});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final Color primaryGreen = const Color(0xFF2E7D32);

  // Data Produk
  final List<Map<String, dynamic>> products = [
    {
      'name': 'Magot',
      'price': 'Rp. 6.000',
      'rating': '4.8',
      'image': 'assets/images/magot.png'
    },
    {
      'name': 'Pupuk Organik',
      'price': 'Rp. 5.000',
      'rating': '4.8',
      'image': 'assets/images/pupuk_organik.png'
    },
    {
      'name': 'Pelet',
      'price': 'Rp. 16.000',
      'rating': '4.8',
      'image': 'assets/images/pelet.png'
    },
    {
      'name': 'Kompos',
      'price': 'Rp. 6.000',
      'rating': '4.8',
      'image': 'assets/images/kompos.png'
    },
  ];

  // CATATAN: Fungsi _logout dan _showLogoutDialog SUDAH DIHAPUS
  // karena sudah dipindah ke ProfileScreen.

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: primaryGreen,
      extendBody: true,
      body: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            children: [
              const SizedBox(height: 20),
              
              // Header Welcome
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(40),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 45,
                      height: 45,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        image: DecorationImage(
                          image: AssetImage('assets/images/profil.png'),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Welcome",
                          style: TextStyle(color: Colors.grey[600], fontSize: 12),
                        ),
                        Text(
                          "${widget.user.firstName} ${widget.user.lastName}",
                          style: const TextStyle(
                            color: Colors.black87,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 24),
              
              // Grid Produk
              Expanded(
                child: GridView.builder(
                  padding: const EdgeInsets.only(bottom: 100),
                  itemCount: products.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.7,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                  ),
                  itemBuilder: (context, index) {
                    return _buildProductCard(products[index]);
                  },
                ),
              ),
            ],
          ),
        ),
      ),

      // FAB Scan
      floatingActionButton: SizedBox(
        width: 65,
        height: 65,
        child: FloatingActionButton(
          onPressed: () {},
          backgroundColor: const Color(0xFF1B5E20),
          elevation: 4,
          shape: const CircleBorder(),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: SvgPicture.asset(
              'assets/icons/scan.svg',
              colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),
            ),
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,

      // Navigasi Bawah
      bottomNavigationBar: ClipRRect(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
        child: BottomAppBar(
          shape: const CircularNotchedRectangle(),
          notchMargin: 8.0,
          color: Colors.white,
          elevation: 0,
          height: 75,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Sisi Kiri
              Row(
                children: [
                  _buildBottomNavItem('assets/icons/home.svg', isActive: true),
                  const SizedBox(width: 25),
                  _buildBottomNavItem('assets/icons/graph.svg'),
                ],
              ),

              const SizedBox(width: 40), // Spasi Tengah

              // Sisi Kanan
              Row(
                children: [
                  _buildBottomNavItem('assets/icons/wallet.svg'),
                  const SizedBox(width: 25),
                  // MENU PROFILE -> Navigasi ke Halaman Profil
                  _buildBottomNavItem(
                    'assets/icons/frame.svg',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ProfileScreen(user: widget.user),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Widget Kartu Produk
  Widget _buildProductCard(Map<String, dynamic> product) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.star_border, size: 16, color: Colors.grey),
              const SizedBox(width: 4),
              Text(
                product['rating'],
                style: const TextStyle(
                  fontSize: 12, fontWeight: FontWeight.bold, color: Colors.grey),
              ),
              const Spacer(),
              const Icon(Icons.bookmark_border, size: 20, color: Colors.grey),
              const SizedBox(width: 8),
              const Icon(Icons.favorite_border, size: 20, color: Colors.redAccent),
            ],
          ),
          const SizedBox(height: 8),
          Expanded(
            child: Center(
              child: Image.asset(product['image'], fit: BoxFit.contain),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            product['name'],
            style: const TextStyle(
              fontWeight: FontWeight.w800, fontSize: 14, color: Color(0xFF1B5E20)),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                product['price'],
                style: const TextStyle(
                  fontWeight: FontWeight.bold, fontSize: 16, color: Colors.black87),
              ),
              Container(
                width: 30,
                height: 30,
                decoration: const BoxDecoration(
                  color: Color(0xFF2E7D32), shape: BoxShape.circle,
                ),
                child: const Icon(Icons.add, color: Colors.white, size: 20),
              ),
            ],
          )
        ],
      ),
    );
  }

  // Widget Icon Navigasi
  Widget _buildBottomNavItem(String assetPath, {bool isActive = false, VoidCallback? onTap}) {
    return IconButton(
      onPressed: onTap ?? () {},
      icon: SvgPicture.asset(
        assetPath,
        width: 24,
        height: 24,
        colorFilter: ColorFilter.mode(
          isActive ? primaryGreen : Colors.grey[400]!,
          BlendMode.srcIn,
        ),
      ),
    );
  }
}