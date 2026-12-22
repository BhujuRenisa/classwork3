
import 'package:classwork3/models/student.dart';
import 'package:classwork3/widgets/my_button_widgets.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class StudentPage extends StatelessWidget {
  const StudentPage({super.key});

  @override
  Widget build(BuildContext context) {
    final fnameController = TextEditingController();
    final lnameController = TextEditingController();
    final globalKey = GlobalKey<FormState>();

    String? selectedCity;
    List<Student> lstStudents = [];

    return SizedBox.expand(
      child: Material(
        color: const Color(0xFFFFF5F5),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: StatefulBuilder(
            builder: (context, setState) {
              return Form(
                key: globalKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Student Details",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF593B43),
                      ),
                    ),

                    const SizedBox(height: 15),

                    // First Name
                    TextFormField(
                      controller: fnameController,
                      decoration: InputDecoration(
                        labelText: "First Name",
                        prefixIcon: const Icon(Icons.person_outline),
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Please enter first name";
                        }
                        return null;
                      },
                    ),

                    const SizedBox(height: 12),

                    // Last Name
                    TextFormField(
                      controller: lnameController,
                      decoration: InputDecoration(
                        labelText: "Last Name",
                        prefixIcon: const Icon(Icons.person_outline),
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Please enter last name";
                        }
                        return null;
                      },
                    ),

                    const SizedBox(height: 12),

                    // City Dropdown
                    DropdownButtonFormField<String>(
                      value: selectedCity,
                      decoration: InputDecoration(
                        labelText: "Select City",
                        prefixIcon: const Icon(Icons.location_city),
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      items: const [
                        DropdownMenuItem(
                          value: "Chitwan",
                          child: Text("Chitwan"),
                        ),
                        DropdownMenuItem(
                          value: "Kathmandu",
                          child: Text("Kathmandu"),
                        ),
                        DropdownMenuItem(
                          value: "Pokhara",
                          child: Text("Pokhara"),
                        ),
                      ],
                      onChanged: (value) {
                        setState(() {
                          selectedCity = value;
                        });
                      },
                      validator: (value) {
                        if (value == null) {
                          return "Please select a city";
                        }
                        return null;
                      },
                    ),

                    const SizedBox(height: 12),

                    // Submit Button
                    SizedBox(
                      width: double.infinity,
                      child: MyButtonWidgets(
                        text: "Add Student",
                        onPressed: () {
                          if (!globalKey.currentState!.validate()) {
                            return;
                          }

                          final student = Student(
                            fname: fnameController.text.trim(),
                            lname: lnameController.text.trim(),
                            city: selectedCity!,
                          );

                          setState(() {
                            lstStudents.add(student);

                            fnameController.clear();
                            lnameController.clear();
                            selectedCity = null;
                          });

                          globalKey.currentState!.reset();
                        },
                      ),
                    ),

                    const SizedBox(height: 18),

                    const Text(
                      "Submitted Students",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF593B43),
                      ),
                    ),

                    const SizedBox(height: 8),

                    // Student List
                    Expanded(
                      child: lstStudents.isEmpty
                          ? const Center(
                              child: Text(
                                "No students added yet.",
                                style: TextStyle(
                                  color: Color(0xFF8A6A70),
                                ),
                              ),
                            )
                          : ListView.builder(
                              itemCount: lstStudents.length,
                              itemBuilder: (context, index) {
                                final student = lstStudents[index];


                                return Padding(
                                padding: const EdgeInsets.symmetric(vertical: 8),
                                child: Row(
                                  children: [
                                    // const Icon(
                                    //   Icons.person,
                                    //   color: Color(0xFFD9534F),
                                    // ),
                                    const SizedBox(width: 10),
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          "${student.fname} ${student.lname}",
                                          style: const TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 16,
                                          ),
                                        ),
                                        Text(
                                          student.city,
                                          style: const TextStyle(
                                            color: Colors.grey,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              );
                            },
                          )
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
