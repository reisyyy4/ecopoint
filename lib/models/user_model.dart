class User {
  final int id;
  final String username;
  final String email;
  final String firstName;
  final String lastName;
  final String gender;
  final String image;
  final String token;

  User({
    required this.id,
    required this.username,
    required this.email,
    required this.firstName,
    required this.lastName,
    required this.gender,
    required this.image,
    required this.token,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      // 1. Menggunakan (as num?) agar aman jika ID terbaca sebagai double/int
      id: (json['id'] as num?)?.toInt() ?? 0,
      
      // 2. Menggunakan ?.toString() ?? '' untuk mencegah error NULL
      username: json['username']?.toString() ?? 'Unknown',
      email: json['email']?.toString() ?? '',
      firstName: json['firstName']?.toString() ?? 'User',
      lastName: json['lastName']?.toString() ?? '',
      gender: json['gender']?.toString() ?? '',
      
      // 3. Image sering null, jadi kita beri string kosong agar tidak error
      image: json['image']?.toString() ?? '',
      
      // 4. Token sangat penting untuk autentikasi
      token: json['token']?.toString() ?? '',
    );
  }
}