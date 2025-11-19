import 'package:flutter/material.dart';
import 'package:game/model/game.dart';
import 'package:game/viewmodel/fetchgame.dart';

// Fungsi untuk membuat Search Bar [cite: 687, 688]
Widget _searchBar() {
  return TextField(
    cursorColor: Colors.blue,
    decoration: InputDecoration(
      fillColor: Colors.blue.shade50,
      filled: true,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(20),
        borderSide: const BorderSide(
          width: 0,
          style: BorderStyle.none,
        ),
      ),
      contentPadding: const EdgeInsets.symmetric(
        vertical: 0,
        horizontal: 20,
      ),
      prefixIcon: const Icon(
        Icons.search_outlined,
        color: Colors.blue,
        size: 30,
      ),
      hintText: 'Cari game',
      hintStyle: TextStyle(fontSize: 14, color: Colors.grey.withOpacity(0.7)),
    ),
  );
}

// Method untuk membuat tampilan setiap item game dalam ListView [cite: 761, 762]
Card _listItem(
    String urlCover,
    String judul,
    String genre,
    ) {
  return Card(
    clipBehavior: Clip.antiAlias,
    elevation: 3,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
    child: ListTile(
      tileColor: Colors.blue.shade50,
      leading: SizedBox(
        width: 75,
        height: 75,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.network(
            urlCover,
            scale: 3,
            fit: BoxFit.cover,
          ),
        ),
      ),
      title: Text(judul),
      subtitle: Text(genre),
      trailing: const Icon(Icons.more_vert),
      isThreeLine: false,
      titleAlignment: ListTileTitleAlignment.center, // [cite: 813, 819]
    ),
  );
}

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => HomeState();
}

class HomeState extends State<Home> {
  // Variabel untuk menyimpan Future List data Game [cite: 649, 650]
  late Future<List<Game>> gameList;

  @override
  void initState() {
    super.initState();
    loadGames(); // Memuat data saat widget pertama kali dibuat [cite: 653, 654]
  }

  // Method untuk memanggil fetchGames() dari viewmodel [cite: 655, 656]
  Future<List<Game>> loadGames() async {
    gameList = fetchGames();
    return gameList;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.amberAccent.shade400,
      body: SafeArea(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          child: Column(
            children: [
              _searchBar(), // Menampilkan Search Bar [cite: 746, 759]
              const SizedBox(
                height: 10, // Memberi jarak antara Search Bar dan ListView [cite: 750, 760]
              ),
              // FutureBuilder menunggu data dari API [cite: 820, 893]
              Expanded(
                child: FutureBuilder<List<Game>>(
                  future: fetchGames(), // Memanggil fungsi fetchGames
                  builder: (context, snapshot) {
                    // Cek ConnectionState [cite: 894, 895]
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(child: CircularProgressIndicator()); // Tampilkan loading [cite: 896]
                    } else if (snapshot.hasError) {
                      return Text('Error: ${snapshot.error}'); // Tampilkan error [cite: 897, 898]
                    } else if (snapshot.data == null || snapshot.data!.isEmpty) {
                      return const Text('Tidak ada data game.'); // Tampilkan jika data kosong [cite: 899, 900]
                    } else {
                      final games = snapshot.data!.take(25).toList(); // Ambil 25 data game pertama

                      return ListView.builder(
                        itemCount: games.length,
                        itemBuilder: (context, index) {
                          final game = games[index];
                          // GestureDetector menangkap interaksi klik pada item [cite: 903]
                          return GestureDetector(
                            onTap: () {
                              // Navigasi ke halaman detail menggunakan named route '/detail' [cite: 904, 905]
                              Navigator.pushNamed(
                                context,
                                '/detail',
                                arguments: game.id, // Mengirim id game sebagai argumen [cite: 905]
                              );
                            },
                            child: _listItem(
                              game.thumbnail,
                              game.title,
                              game.genre,
                            ),
                          );
                        },
                      );
                    }
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}