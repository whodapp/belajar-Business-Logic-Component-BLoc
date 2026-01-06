import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'calculator_bloc.dart';
import 'calculator_event.dart';
import 'calculator_state.dart';

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  final TextEditingController aController = TextEditingController();
  final TextEditingController bController = TextEditingController();

  double get a => double.tryParse(aController.text) ?? 0;
  double get b => double.tryParse(bController.text) ?? 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Aritmatik Kalkulator")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

           
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: aController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: "Angka 1",
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextField(
                    controller: bController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: "Angka 2",
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),
 
           Row(
  mainAxisAlignment: MainAxisAlignment.spaceBetween,
  children: [
    ElevatedButton(
      onPressed: () {
        context.read<CalculatorBloc>().add(AddEvent(a, b));
      },
      child: const Text("+"),
    ),
    ElevatedButton(
      onPressed: () {
        context.read<CalculatorBloc>().add(SubtractEvent(a, b));
      },
      child: const Text("-"),
    ),
    ElevatedButton(
      onPressed: () {
        context.read<CalculatorBloc>().add(MultiplyEvent(a, b));
      },
      child: const Text("x"),
    ),
    ElevatedButton(
      onPressed: () {
        context.read<CalculatorBloc>().add(DivideEvent(a, b));
      },
      child: const Text("/"),
    ),
  ],
),
            const SizedBox(height: 30),

            
            const Text(
              "HASIL",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            BlocBuilder<CalculatorBloc, CalculatorState>(
              builder: (context, state) {
                return Text(
                  state.result.toString(),
                  style: const TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.w600,
                  ),
                );
              },
            ),

            const Spacer(),

         
            SizedBox(
              width: double.infinity,
              height: 45,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 49, 128, 239),
                ),
                onPressed: () {
                  context.read<CalculatorBloc>().add(ResetEvent());
                  aController.clear();
                  bController.clear();
                },
                child: const Text("reset"),
              ),
            ),
          ],
        ),
      ),
    );
  }
 
  Widget _operatorButton(String text, VoidCallback onPressed) {
    return SizedBox(
      width: 60,
      height: 45,
      child: OutlinedButton(
        onPressed: onPressed,
        child: Text(
          text,
          style: const TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}
