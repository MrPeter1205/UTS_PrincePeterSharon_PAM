import 'package:flutter/material.dart';
import 'dart:async';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Timer Olahraga',
      theme: ThemeData.dark(),
      home: WorkoutPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class WorkoutPage extends StatefulWidget {
  @override
  State<WorkoutPage> createState() => _WorkoutPageState();
}

class _WorkoutPageState extends State<WorkoutPage> {
  // Data olahraga, pake List Map biar simpel
  List<Map> daftarOlahraga = [
    {"nama": "Jumping Jack", "waktu": 30, "warna": Colors.blue},
    {"nama": "Push Up", "waktu": 25, "warna": Colors.red},
    {"nama": "Squat", "waktu": 30, "warna": Colors.green},
    {"nama": "Plank", "waktu": 20, "warna": Colors.orange},
    {"nama": "Rest", "waktu": 15, "warna": Colors.purple},
    {"nama": "Lunges", "waktu": 25, "warna": Colors.teal},
    {"nama": "High Knees", "waktu": 20, "warna": Colors.pink},
  ];

  int indexSekarang = 0;
  int waktuSekarang = 30;
  bool lagiJalan = false;
  Timer? timerJalan;

  @override
  void initState() {
    super.initState();
    waktuSekarang = daftarOlahraga[0]["waktu"];
  }

  void mulaiTimer() {
    if (lagiJalan) return;

    setState(() => lagiJalan = true);
    timerJalan = Timer.periodic(Duration(seconds: 1), (timer) {
      if (waktuSekarang > 0) {
        setState(() => waktuSekarang--);
      } else {
        pindahLatihan();
      }
    });
  }

  void jedaTimer() {
    timerJalan?.cancel();
    setState(() => lagiJalan = false);
  }

  void pindahLatihan() {
    jedaTimer();
    if (indexSekarang < daftarOlahraga.length - 1) {
      setState(() {
        indexSekarang++;
        waktuSekarang = daftarOlahraga[indexSekarang]["waktu"];
      });
    } else {
      // Kalo udah selesai semua
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text("Selesai!"),
          content: Text("Workout kamu udah beres"),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                ulangDariAwal();
              },
              child: Text("OK"),
            ),
          ],
        ),
      );
    }
  }

  void ulangDariAwal() {
    jedaTimer();
    setState(() {
      indexSekarang = 0;
      waktuSekarang = daftarOlahraga[0]["waktu"];
    });
  }

  @override
  void dispose() {
    timerJalan?.cancel();
    super.dispose();
  }

  String formatWaktu(int detik) {
    int menit = detik ~/ 60;
    int sisaDetik = detik % 60;
    return "${menit.toString().padLeft(2, '0')}:${sisaDetik.toString().padLeft(2, '0')}";
  }

  @override
  Widget build(BuildContext context) {
    var olahragaSekarang = daftarOlahraga[indexSekarang];

    return Scaffold(
      backgroundColor: olahragaSekarang["warna"],
      appBar: AppBar(
        title: Text("Timer Olahraga"),
        backgroundColor: Colors.transparent,
        actions: [
          IconButton(
            icon: Icon(Icons.refresh),
            onPressed: ulangDariAwal,
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "${indexSekarang + 1} / ${daftarOlahraga.length}",
              style: TextStyle(fontSize: 18, color: Colors.white70),
            ),
            SizedBox(height: 20),

            Text(
              olahragaSekarang["nama"],
              style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white),
            ),
            SizedBox(height: 40),

            // Lingkaran timer
            Container(
              width: 250,
              height: 250,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 8),
              ),
              child: Center(
                child: Text(
                  formatWaktu(waktuSekarang),
                  style: TextStyle(
                    fontSize: 60,
                    fontWeight: FontWeight.bold,
                    color: waktuSekarang <= 3? Colors.yellow : Colors.white,
                  ),
                ),
              ),
            ),
            SizedBox(height: 60),

            // Tombol kontrol
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: indexSekarang > 0? () {
                    jedaTimer();
                    setState(() {
                      indexSekarang--;
                      waktuSekarang = daftarOlahraga[indexSekarang]["waktu"];
                    });
                  } : null,
                  child: Icon(Icons.skip_previous),
                  style: ElevatedButton.styleFrom(
                    shape: CircleBorder(),
                    padding: EdgeInsets.all(20),
                  ),
                ),
                SizedBox(width: 20),

                ElevatedButton(
                  onPressed: lagiJalan? jedaTimer : mulaiTimer,
                  child: Icon(lagiJalan? Icons.pause : Icons.play_arrow, size: 40),
                  style: ElevatedButton.styleFrom(
                    shape: CircleBorder(),
                    padding: EdgeInsets.all(30),
                    backgroundColor: Colors.white,
                    foregroundColor: olahragaSekarang["warna"],
                  ),
                ),
                SizedBox(width: 20),

                ElevatedButton(
                  onPressed: indexSekarang < daftarOlahraga.length - 1? pindahLatihan : null,
                  child: Icon(Icons.skip_next),
                  style: ElevatedButton.styleFrom(
                    shape: CircleBorder(),
                    padding: EdgeInsets.all(20),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}