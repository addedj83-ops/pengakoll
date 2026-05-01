import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  double money = 2450;

  List<Map<String, dynamic>> tx = [];

  void add(bool income) {
    TextEditingController c = TextEditingController();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(income ? "Inkomst" : "Utgift"),
        content: TextField(
          controller: c,
          keyboardType: TextInputType.number,
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Avbryt")),
          ElevatedButton(
            onPressed: () {
              double v = double.tryParse(c.text) ?? 0;

              if (v > 0) {
                setState(() {
                  money += income ? v : -v;
                  tx.insert(0, {
                    "text": income ? "Inkomst" : "Utgift",
                    "amount": v,
                    "income": income
                  });
                });
              }

              Navigator.pop(context);
            },
            child: const Text("OK"),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                // 💰 SALDO
                Text(
                  "${money.toStringAsFixed(0)} kr",
                  style: const TextStyle(
                    color: Colors.greenAccent,
                    fontSize: 40,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 20),

                // 🔘 KNAPPAR
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () => add(true),
                        child: const Text("INKOMST"),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () => add(false),
                        child: const Text("UTGIFT"),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                const Text(
                  "Senaste",
                  style: TextStyle(color: Colors.white70),
                ),

                const SizedBox(height: 10),

                // 📜 LISTA
                ...tx.map((e) => Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: const Color(0xFF111827),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(e["text"], style: const TextStyle(color: Colors.white)),
                      Text(
                        "${e["income"] ? "+" : "-"}${e["amount"]}",
                        style: TextStyle(
                          color: e["income"] ? Colors.green : Colors.red,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ))
              ],
            ),
          ),
        ),
      ),
    );
  }
}