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
      title: 'Animation Assignment',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const HomePage(),
    );
  }
}

// homepage
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool isBig = false;
  bool isVisible = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Animation Assignment")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            // HERO + ASSET IMAGE
            GestureDetector(
              
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const SecondPage()),
                );
                
              },
              child: Hero(

                tag: "hero-image",
                child: Image.asset(
                  'assets/oww.png',
                  width: 150,
                ),
                
              
                
              ),
             
            ),

            const SizedBox(height: 20),

            // AnimatedContainer with image
            AnimatedContainer(
              duration: const Duration(seconds: 1),
              width: isBig ? 200 : 100,
              height: isBig ? 200 : 100,
              decoration: BoxDecoration(
                color: isBig ? Colors.blue : Colors.red,
                image: const DecorationImage(
                  image: AssetImage('assets/anime.png'),
                  fit: BoxFit.cover,
                ),
              ),
            ),

            const SizedBox(height: 10),

            ElevatedButton(
              onPressed: () {
                setState(() {
                  isBig = !isBig;
                });
              },
              child: const Text("PUSH ME"),
            ),

            const SizedBox(height: 20),

            // animation fade in and out
            AnimatedOpacity(
              opacity: isVisible ? 1.0 : 0.0,
              duration: const Duration(seconds: 1),
              child: const Text(
                "WELCOME TO BROCHILL",
                style: TextStyle(fontSize: 20),
              ),
            ),

            const SizedBox(height: 10),

            ElevatedButton(
              onPressed: () {
                setState(() {
                  isVisible = !isVisible;
                });
              },
              child: const Text("Fade Text"),
            ),

          ],
        ),
      ),
    );
  }
}

// second page
class SecondPage extends StatelessWidget {
  const SecondPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Second Page")),
      body: Center(
  child: Column(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      const Text(
        'WELCOME LITTLE BRO',
        style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
      ),
    
      const SizedBox(height: 20),
      Hero(
        tag: "hero-image",
        child: Image.asset(
          'assets/meme.png',
          width: 300,
        ),
      ),
    ],
  ),
),
    );
  }   
  }