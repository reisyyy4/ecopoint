import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'login_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  bool _isPasswordObscure = true;
  bool _isConfirmObscure = true;
  final primaryGreen = const Color(0xFF2E7D32);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 3),
            Image.asset('assets/images/logo_login_register.png', height: 95),
            const SizedBox(height: 7),

            // Form Inputs
            _buildTextField(hintText: 'Username'),
            const SizedBox(height: 16),
            _buildTextField(hintText: 'Email'),
            const SizedBox(height: 16),
            
            // Password
            _buildPasswordField(
              hintText: 'Password', 
              isObscure: _isPasswordObscure,
              onPressed: () => setState(() => _isPasswordObscure = !_isPasswordObscure)
            ),
            const SizedBox(height: 16),
            
            // Confirm Password
            _buildPasswordField(
              hintText: 'Confirm Password', 
              isObscure: _isConfirmObscure,
              onPressed: () => setState(() => _isConfirmObscure = !_isConfirmObscure)
            ),
            const SizedBox(height: 16),

            // Dropdown Pilih Mitra
            DropdownButtonFormField<String>(
              decoration: InputDecoration(
                filled: true,
                fillColor: const Color(0xFFF5F6FA),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              ),
              hint: const Text("Pilih Mitra"),
              items: <String>['Mitra A', 'Mitra B', 'Mitra C'].map((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(value),
                );
              }).toList(),
              onChanged: (_) {},
            ),
            
            const SizedBox(height: 30),

            // Tombol Register
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryGreen,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text(
                  'Register',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
                ),
              ),
            ),

            const SizedBox(height: 25),
            
            // Divider
            Row(
              children: [
                Expanded(child: Divider(color: Colors.grey[300])),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Text('Or Register with', style: TextStyle(color: Colors.grey[600], fontSize: 12)),
                ),
                Expanded(child: Divider(color: Colors.grey[300])),
              ],
            ),
            const SizedBox(height: 20),

            // Social Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _socialButton('assets/icons/facebook.svg'),
                _socialButton('assets/icons/google.svg'),
                _socialButton('assets/icons/apple.svg'),
              ],
            ),

            const SizedBox(height: 30),

            // Login Link
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text("Already have an account? "), 

                GestureDetector(
                  onTap: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => const LoginScreen()),
                    );
                  },
                  child: const Text(
                    "Login", // Di gambar tertulis Register Now lagi, tapi seharusnya Login Now.
                    // Saya sesuaikan dengan gambar Register Screen kamu (paling bawah):
                    style: TextStyle(color: Colors.cyan, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
            // Koreksi teks bawah agar sesuai flow (opsional, ganti Text di atas jika ingin persis gambar)
            // Jika ingin persis gambar: "Don't have an account? Register Now" 
            // Jika ingin benar secara UX: "Already have an account? Login Now"
            
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  // Helpers
  Widget _buildTextField({required String hintText}) {
    return TextField(
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: TextStyle(color: Colors.grey[500]),
        filled: true,
        fillColor: const Color(0xFFF5F6FA),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  Widget _buildPasswordField({required String hintText, required bool isObscure, required VoidCallback onPressed}) {
    return TextField(
      obscureText: isObscure,
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: TextStyle(color: Colors.grey[500]),
        filled: true,
        fillColor: const Color(0xFFF5F6FA),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide.none,
        ),
        suffixIcon: IconButton(
          icon: Icon(
            isObscure ? Icons.visibility_off : Icons.visibility,
            color: Colors.grey,
          ),
          onPressed: onPressed,
        ),
      ),
    );
  }

  Widget _socialButton(String iconPath) {
    return Container(
      width: 90,
      height: 50,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(8),
      ),
      child: SvgPicture.asset(iconPath),
    );
  }
}