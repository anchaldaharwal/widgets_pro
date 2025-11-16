import 'package:flutter/material.dart';
import 'package:practice_project/pages/widgets/custom_text_field.dart';

class BottomSheetFormPage extends StatefulWidget {
  const BottomSheetFormPage({super.key});
  @override
  State<BottomSheetFormPage> createState() => _BottomSheetFormPageState();
}

class _BottomSheetFormPageState extends State<BottomSheetFormPage> {
  final _formKey = GlobalKey<FormState>();
  final name = TextEditingController();
  final email = TextEditingController();
  final phone = TextEditingController();

  @override
  void dispose() {
    name.dispose(); email.dispose(); phone.dispose();
    super.dispose();
  }

  void _openSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.7,
        minChildSize: 0.4,
        maxChildSize: 0.95,
        builder: (context, sc) => Container(
          padding: const EdgeInsets.all(16),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
          ),
          child: Form(
            key: _formKey,
            child: ListView(
              controller: sc,
              children: [
                Center(child: Container(height: 4, width: 60, color: Colors.black12, margin: const EdgeInsets.only(bottom: 12))),
                const SizedBox(height: 8),
                CustomTextField(label: 'Name', hint: 'Enter name', controller: name, prefixIcon: Icons.person),
                CustomTextField(label: 'Email', hint: 'Enter email', controller: email, inputType: TextInputType.emailAddress, isEmail: true, prefixIcon: Icons.email),
                CustomTextField(label: 'Phone', hint: 'Enter phone', controller: phone, inputType: TextInputType.phone, isPhone: true, prefixIcon: Icons.phone),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      Navigator.pop(context);
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Bottom sheet submitted')));
                    }
                  },
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.cyan[800],foregroundColor: Colors.white),
                  child: const Text('Submit'),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cyan = Colors.cyan[800];
    return Scaffold(
      appBar: AppBar(title: const Text('Bottom Sheet Form'), backgroundColor: cyan,foregroundColor: Colors.white),
      body: Center(
        child: ElevatedButton(
          onPressed: _openSheet,
          style: ElevatedButton.styleFrom(backgroundColor: cyan,foregroundColor: Colors.white),
          child: const Text('Open Bottom Sheet'),
        ),
      ),
    );
  }
}
