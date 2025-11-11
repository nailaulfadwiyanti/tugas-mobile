import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black, // ← Latar belakang hitam
      appBar: AppBar(
        backgroundColor: Colors.black, // ← AppBar hitam
        foregroundColor: Colors.white, // ← Warna teks dan ikon putih
        title: const Text(
          'Instagram',
          style: TextStyle(
            fontFamily: 'Billabong',
            fontSize: 30,
            color: Colors.white, // ← Warna teks putih
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.messenger, color: Colors.white), // ← Ikon putih
            onPressed: () {},
          ),
        ],
      ),
      body: const SingleChildScrollView(
        child: Column(
          children: [
            StoriesRow(),
            SizedBox(height: 10),
            PostCard(),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.black, // ← Latar bawah hitam
        selectedItemColor: Colors.white, // ← Ikon aktif putih
        unselectedItemColor: Colors.grey, // ← Ikon tidak aktif abu-abu
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
          BottomNavigationBarItem(icon: Icon(Icons.add_box), label: 'Add'),
          BottomNavigationBarItem(icon: Icon(Icons.play_arrow), label: 'Reels'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
        currentIndex: 0,
        onTap: (index) {},
      ),
    );
  }
}

class StoriesRow extends StatelessWidget {
  const StoriesRow({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 100,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 10),
        children: [
          _buildStoryItem('Your Story', 'assets/images/ulup.jpg'),
          _buildStoryItem('User 1', 'assets/images/ulup.jpg'),
          _buildStoryItem('User 2', 'assets/images/ulup.jpg'),
          _buildStoryItem('User 3', 'assets/images/ulup.jpg'),
          _buildStoryItem('User 4', 'assets/images/ulup.jpg'),
          _buildStoryItem('User 5', 'assets/images/ulup.jpg'),
        ],
      ),
    );
  }

  Widget _buildStoryItem(String name, String assetPath) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 5),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(2),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Colors.purple, Colors.pink],
              ),
              borderRadius: BorderRadius.circular(50),
            ),
            child: CircleAvatar(
              radius: 35,
              backgroundImage: AssetImage(assetPath),
              backgroundColor: Colors.grey[300],
            ),
          ),
          const SizedBox(height: 5),
          SizedBox(
            width: 70,
            child: Text(
              name,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 12, color: Colors.white), // ← Nama story putih
            ),
          ),
        ],
      ),
    );
  }
}

class PostCard extends StatelessWidget {
  const PostCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.grey[900], // ← Warna card gelap
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Postingan
          ListTile(
            leading: CircleAvatar(
              backgroundImage: AssetImage('assets/images/ulup2.jpg'),
            ),
            title: Text(
              'username',
              style: const TextStyle(color: Colors.white), // ← Nama pengguna putih
            ),
            trailing: IconButton(
              icon: const Icon(Icons.more_vert, color: Colors.white), // ← Ikon lebih putih
              onPressed: () {},
            ),
          ),
          // Gambar Postingan
          Image.asset(
            'assets/images/mingyu.jpeg',
            width: double.infinity,
            fit: BoxFit.fitWidth,
          ),
          // Tombol Aksi
          Row(
            children: [
              IconButton(icon: const Icon(Icons.favorite_border, color: Colors.white), onPressed: () {}),
              IconButton(icon: const Icon(Icons.comment_outlined, color: Colors.white), onPressed: () {}),
              IconButton(icon: const Icon(Icons.send_outlined, color: Colors.white), onPressed: () {}),
              const Spacer(),
              IconButton(icon: const Icon(Icons.bookmark_border, color: Colors.white), onPressed: () {}),
            ],
          ),
          // Deskripsi
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: RichText(
              text: const TextSpan(
                style: TextStyle(color: Colors.white), // ← Warna teks putih
                children: [
                  TextSpan(
                    text: 'username ',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  TextSpan(text: 'disukai oleh mingyu dan 1 lainnya'),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(10),
            child: Text(
              'deskripsi postingan anda ta selengkapnya komen',
              style: TextStyle(color: Colors.white.withOpacity(0.8)), // ← Agak transparan
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Text(
              'Lihat semua komentar',
              style: TextStyle(color: Colors.grey[400]), // ← Teks abu-agak-terang
            ),
          ),
          const SizedBox(height: 10),
        ],
      ),
    );
  }
}