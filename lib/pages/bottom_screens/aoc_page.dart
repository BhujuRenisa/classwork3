

import 'package:material_ui/material_ui.dart';

class AocPage extends StatelessWidget {
  const AocPage({super.key});

  @override
  Widget build(BuildContext context) {
    final radiusController = TextEditingController();
    final globalKey = GlobalKey<FormState>();

    String? result;

    return SizedBox.expand(
      child: Container(
        color: const Color(0xFFFFF5F5),
        padding: const EdgeInsets.all(16),
        child: Center(
          child: StatefulBuilder(
            builder: (context, setState) {
              return Form(
                key: globalKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      "Area of Circle",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF2B2B2B),
                      ),
                    ),

                    const SizedBox(height: 20),

                    TextFormField(
                      controller: radiusController,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        labelText: "Enter Radius",
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Fields can't be empty";
                        }
                        return null;
                      },
                    ),

                    const SizedBox(height: 42),

                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          if (!globalKey.currentState!.validate()) return;

                          final radius = double.parse(
                            radiusController.text.trim(),
                          );

                          setState(() {
                            result =
                                "Result: ${3.14 * radius * radius}";
                          });
                          
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color.fromARGB(255, 184, 146, 170),
                          foregroundColor: const Color.fromARGB(255, 229, 249, 255),
                          padding: const EdgeInsets.all(14),
                        ),
                        child: const Text("Calculate Area"),
                      ),
                    ),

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
              );
            },
          ),
        ),
      ),
    );
  }
}
