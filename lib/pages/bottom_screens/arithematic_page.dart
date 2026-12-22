
import 'package:classwork3/models/arithmetic_model.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class ArithemeticPage extends StatelessWidget {
  const ArithemeticPage({super.key});

  @override
  Widget build(BuildContext context) {
    final firstController = TextEditingController();
    final secondController = TextEditingController();
    final globalKey = GlobalKey<FormState>();

    String? result;

    return SizedBox.expand(
      child: Container(
        color: const Color(0xFFFFF5F5),
        padding: const EdgeInsets.all(16),
        child: StatefulBuilder(
          builder: (context, setState) {
            void calculate(String operator) {
              if (!globalKey.currentState!.validate()) return;

              final first =
                  double.parse(firstController.text.trim());

              final second =
                  double.parse(secondController.text.trim());

              final arithmeticModel = ArithmeticModel(first, second);
              final answer = arithmeticModel.calculate(operator);

              setState(() {
                if (answer == null) {
                  result = operator == '/'
                      ? "Can't divide by 0"
                      : "Unknown operator";
                } else {
                  result = "Result: $answer";
                }
              });
            }

            return Form(
              key: globalKey,
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      "Arithmetic",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF2B2B2B),
                      ),
                    ),

                    const SizedBox(height: 20),

                    TextFormField(
                      controller: firstController,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        labelText: "Enter first number",
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Please enter first number";
                        }
                        return null;
                      },
                    ),

                    const SizedBox(height: 12),

                    TextFormField(
                      controller: secondController,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        labelText: "Enter second number",
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Please enter second number";
                        }
                        return null;
                      },
                    ),

                    const SizedBox(height: 15),

                    operationButton("Add", () => calculate('+')),
                    const SizedBox(height: 8),

                    operationButton("Subtract", () => calculate('-')),
                    const SizedBox(height: 8),

                    operationButton("Multiply", () => calculate('*')),
                    const SizedBox(height: 8),

                    operationButton("Divide", () => calculate('/')),

                    const SizedBox(height: 15),

                    Text(
                      result ?? "Result:",
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget operationButton(String text, VoidCallback onPressed) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color.fromARGB(255, 224, 207, 255),
          foregroundColor: const Color.fromARGB(255, 0, 0, 0),
          padding: const EdgeInsets.all(13),
        ),
        child: Text(text),
      ),
    );
  }
}
