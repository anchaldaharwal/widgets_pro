import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:practice_project/pages/widgets/custom_text_field.dart';
import 'package:practice_project/pages/widgets/form_cubit.dart';

class CubitFormScreen extends StatefulWidget {
  const CubitFormScreen({super.key});

  @override
  State<CubitFormScreen> createState() => _CubitFormScreenState();
}

class _CubitFormScreenState extends State<CubitFormScreen> {
  final nameCtrl = TextEditingController();
  final emailCtrl = TextEditingController();
  final phoneCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<FormCubit>();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Cubit Based Form"),
        backgroundColor: Colors.cyan[800],
          foregroundColor: Colors.white
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            CustomTextField(
              label: "Name",
              hint: "Enter full name",
              controller: nameCtrl,
              prefixIcon: Icons.person,
              inputType: TextInputType.name,
            ),

            CustomTextField(
              label: "Email",
              hint: "Enter email",
              controller: emailCtrl,
              prefixIcon: Icons.email,
              inputType: TextInputType.emailAddress,
            ),

            CustomTextField(
              label: "Phone",
              hint: "Enter phone number",
              controller: phoneCtrl,
              prefixIcon: Icons.phone,
              inputType: TextInputType.phone,
            ),

            const SizedBox(height: 20),

            BlocBuilder<FormCubit, Map<String, String>>(
              builder: (context, state) {
                return ElevatedButton(
                  onPressed: () {
                    cubit.updateField("name", nameCtrl.text);
                    cubit.updateField("email", emailCtrl.text);
                    cubit.updateField("phone", phoneCtrl.text);

                    if (cubit.isAllValid()) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("Cubit Form Submitted")),
                      );
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("Form Invalid")),
                      );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.cyan[800],
                      foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                  child: const Text("Submit"),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
