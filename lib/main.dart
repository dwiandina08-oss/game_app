import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:game/view/home.dart';
import 'package:game/view/detail.dart'; // [cite: 1077]

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
    ));

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Game Store',
      // Menggunakan named route untuk navigasi [cite: 1078, 1079, 1080]
      initialRoute: '/', // Halaman pertama yang ditampilkan [cite: 1079]
      routes: {
        '/': (context) => const Home(), // Route untuk halaman Home [cite: 1078]
        '/detail': (context) { // Route untuk halaman Detail [cite: 1078]
          // Menerima id game yang dikirim dari Home [cite: 1081]
          final gameId = ModalRoute.of(context)!.settings.arguments as int;
          return Detail(gameTerpilih: gameId);
        },
      },
    );
  }
}