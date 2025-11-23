import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(), // a. tema gelap
      home: Scaffold(
        appBar: AppBar(
          title: const Text("Music Player UI"),
          centerTitle: true,
        ),
        body: const Center(
          child: Text(
            "Demo Control Bar Pemutar Musik",
            style: TextStyle(fontSize: 18),
          ),
        ),
        // b. Control bar di bawah layar
        bottomNavigationBar: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10), // c. padding
          color: Colors.black54, // latar belakang gelap
          child: Row(
            children: [
              // d. tombol Shuffle
              const Expanded(
                child: Icon(Icons.shuffle, color: Colors.white, size: 30),
              ),

              // tombol Previous
              const Expanded(
                child: Icon(Icons.skip_previous, color: Colors.white, size: 30),
              ),

              // tombol Play (pakai Flexible biar lebih besar)
              Flexible(
                flex: 2,
                fit: FlexFit.tight,
                child: Icon(Icons.play_circle_fill,
                    color: Colors.white, size: 50),
              ),

              // tombol Next
              const Expanded(
                child: Icon(Icons.skip_next, color: Colors.white, size: 30),
              ),

              // tombol Repeat
              const Expanded(
                child: Icon(Icons.repeat, color: Colors.white, size: 30),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
