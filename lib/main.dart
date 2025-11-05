import 'package:flutter/material.dart';
import 'package:saapp/screen2.dart';

void main() {
  runApp(const SaApp());
}

class SaApp extends StatelessWidget {
  const SaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Screen2(), // You can change to Screen2() if you want to start from Screen2
    );
  }
}

const String SAGAR =
    "Hello World 2025. I am a new freelancer from Bangladesh. So everyone pray for me. Thank you.";

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green.shade900,
        leading: const Icon(Icons.menu, color: Colors.white),
        title: const Text(
          "SA APP",
          style: TextStyle(color: Colors.white),
        ),
        actions: const [
          Icon(Icons.add_a_photo, color: Colors.white),
          SizedBox(width: 8),
          Icon(Icons.add_a_photo, color: Colors.white),
          SizedBox(width: 8),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                SAGAR,
                style: TextStyle(
                  color: Colors.red,
                  fontSize: 25,
                  fontWeight: FontWeight.w700,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 10),
              const Text(SAGAR),
              Container(
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.all(Radius.circular(20)),
                  border: Border.all(color: Colors.red, width: 5),
                  color: Colors.green.shade900,
                ),
                margin: const EdgeInsets.all(30),
                padding:
                const EdgeInsets.symmetric(horizontal: 8, vertical: 16),
                height: 100,
                width: double.infinity,
                child: const Text(
                  SAGAR,
                  style: TextStyle(color: Colors.white),
                ),
              ),
              const Icon(Icons.add_circle, size: 50, color: Colors.blue),
              Image.network(
                "https://scontent.fdac152-1.fna.fbcdn.net/v/t1.6435-9/129218320_2866457333632253_4385131391273085924_n.jpg?_nc_cat=108&ccb=1-7&_nc_sid=833d8c&_nc_eui2=AeHSf7n-K1QwfkjkhdQlbPoAIv-qZvFmrrwi_6pm8WauvLWdmX1y-VurnCLi5Tqm69RlPfIoGHJNPm8Rln1ohzTY&_nc_ohc=hkf0zsguNZUQ7kNvwHi7nZX&_nc_oc=AdmhSHaeNsFpABTVwwV1ZplYQ-xmS7hylAgN1OlzYTj3s6yXhPN_ColfFN81_j71WpM&_nc_zt=23&_nc_ht=scontent.fdac152-1.fna&_nc_gid=dv_TLqgmGeSFYfoEEBdIjg&oh=00_AfguhtvlUdt6giXkVJedPrLYg6hexPgE6O3ct4Fl9Rjg5g&oe=692E9DA5",
                height: 300,
              ),
              ClipOval(
                child: Image.asset("assets/IMG_9652.JPG", height: 100),
              ),
              ClipRRect(
                borderRadius: const BorderRadius.all(Radius.circular(30)),
                child: Image.asset("assets/IMG_9652.JPG", height: 100),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const Screen2()),
                  );
                },
                child: const Text("Go to Screen 2"),
              )
            ],
          ),
        ),
      ),
    );
  }
}
