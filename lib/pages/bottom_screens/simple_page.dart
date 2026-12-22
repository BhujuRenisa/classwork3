

import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class SimplePage extends StatelessWidget {
  const SimplePage({super.key});

  @override
  Widget build(BuildContext context) {
    final principalController = TextEditingController();
    final timeController = TextEditingController();
    final rateController = TextEditingController();
    final globalKey = GlobalKey<FormState>();

    String? result;

    return SizedBox.expand(
      child: Container(
        color: const Color(0xFFFFF5F5),
        padding: const EdgeInsets.all(16),
        child: Center(
          child: StatefulBuilder(
            builder: (context, setState) {
              void calculate() {
                if (!globalKey.currentState!.validate()) return;

                final principal =
                    double.parse(principalController.text.trim());
                final time =
                    double.parse(timeController.text.trim());
                final rate =
                    double.parse(rateController.text.trim());

                final interest = (principal * time * rate) / 100;

                setState(() {
                  result = interest.toString();
                });
              }

              return Form(
                key: globalKey,
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text(
                        "Simple Interest",
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF2B2B2B),
                        ),
                      ),

                      const SizedBox(height: 20),

                      TextFormField(
                        controller: principalController,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          labelText: "Enter principal amount",
                          filled: true,
                          fillColor: Colors.white,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Please enter principal amount";
                          }
                          return null;
                        },
                      ),

                      const SizedBox(height: 12),

                      TextFormField(
                        controller: timeController,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          labelText: "Enter time",
                          filled: true,
                          fillColor: Colors.white,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Please enter time";
                          }
                          return null;
                        },
                      ),

                      const SizedBox(height: 12),

                      TextFormField(
                        controller: rateController,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          labelText: "Enter rate",
                          filled: true,
                          fillColor: Colors.white,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Please enter rate";
                          }
                          return null;
                        },
                      ),

                      const SizedBox(height: 15),

                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: calculate,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color.fromARGB(255, 217, 205, 254),
                            foregroundColor: const Color.fromARGB(255, 17, 17, 203),
                            padding: const EdgeInsets.all(14),
                          ),
                          child: const Text("Calculate"),
                        ),
                      ),

                      const SizedBox(height: 15),

                      Text(
                        result == null
                            ? "Simple Interest:"
                            : "Simple Interest: $result",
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
      ),
    );
  }
}
