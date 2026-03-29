import 'package:flutter/material.dart';
import '../logic/calculations.dart';
import 'result_screen.dart';

class CalcScreen extends StatefulWidget {
  const CalcScreen({super.key});

  @override
  State<CalcScreen> createState() => _CalcScreenState();
}

class _CalcScreenState extends State<CalcScreen> {

  final phController = TextEditingController();
  final kvController = TextEditingController();
  final tgController = TextEditingController();

  Widget buildField(String label, TextEditingController controller) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(color: Colors.white, offset: Offset(-4,-4), blurRadius: 10),
          BoxShadow(color: Colors.black12, offset: Offset(4,4), blurRadius: 10),
        ],
      ),
      child: TextField(
        controller: controller,
        keyboardType: TextInputType.number,
        decoration: InputDecoration(
          labelText: label,
          filled: true,
          fillColor: const Color(0xFFF5F7FA),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }

  void calculate() {
    final ph = double.tryParse(phController.text) ?? 0;
    final kv = double.tryParse(kvController.text) ?? 0;
    final tg = double.tryParse(tgController.text) ?? 0;

    final results = Calculations.calculate(ph, kv, tg);

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ResultScreen(results: results),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Введіть дані:")),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFFE3F2FD),
              Color(0xFFE8F5E9),
            ],
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              buildField("Номінальна потужність ЕП (Шліфувальний верстат): Рн, кВт", phController),
              buildField("Коефіцієнт використання (Полірувальний верстат): Кв", kvController),
              buildField("Коефіцієнт реактивної потужності (Циркулярна пила (13)): tgφ", tgController),

              const SizedBox(height: 20),

              GestureDetector(
                onTap: calculate,
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 18),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF64B5F6), Color(0xFF81C784)],
                    ),
                    borderRadius: BorderRadius.circular(18),
                    boxShadow: const [
                      BoxShadow(color: Colors.black26, blurRadius: 10, offset: Offset(3,5))
                    ],
                  ),
                  child: const Center(
                    child: Text(
                      "Розрахувати",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}