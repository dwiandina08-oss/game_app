import 'dart:convert';
import 'package:game/model/game.dart';
import 'package:game/model/detailgame.dart'; // Diperlukan untuk detail [cite: 1026]
import 'package:http/http.dart' as http;

// Fungsi untuk mengambil data LIST game untuk halaman Home
Future<List<Game>> fetchGames() async {
  // Memanggil API eksternal [cite: 910]
  final response = await http.get(Uri.parse('https://www.freetogame.com/api/games'));

  if (response.statusCode == 200) {
    // Mengubah JSON string menjadi List dinamis [cite: 910]
    final List<dynamic> jsonData = json.decode(response.body);
    // Mengonversi setiap elemen JSON menjadi objek Game [cite: 911]
    return jsonData.map((item) => Game.fromJson(item)).toList();
  } else {
    throw Exception('Gagal mengambil data game');
  }
}

// Fungsi untuk mengambil data DETAIL game berdasarkan ID [cite: 1016, 1017]
Future<Map<String, dynamic>> fetchDataFromAPI(int idGame) async {
  // Mengirim permintaan GET ke API detail game dengan id [cite: 1018]
  final response = await http.get(Uri.parse('https://www.freetogame.com/api/game?id=$idGame'));

  if (response.statusCode == 200) {
    final jsonData = json.decode(response.body); // Mengubah JSON string menjadi Map Dart [cite: 1019]
    if (jsonData != null && jsonData is Map<String, dynamic>) {
      return jsonData; // Mengembalikan Map data detail game [cite: 1020, 1021]
    } else {
      throw Exception('Data dari API tidak sesuai dengan yang diharapkan');
    }
  } else {
    throw Exception('Gagal mengambil data dari API'); // [cite: 1022]
  }
}