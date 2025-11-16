import 'package:flutter/material.dart';
import 'package:practice_project/pages/widgets/custom_text_field.dart';

class CompleteFormPage extends StatefulWidget {
  const CompleteFormPage({super.key});
  @override
  State<CompleteFormPage> createState() => _CompleteFormPageState();
}

class _CompleteFormPageState extends State<CompleteFormPage> {
  final _formKey = GlobalKey<FormState>();

  final nameCtrl = TextEditingController();
  final emailCtrl = TextEditingController();
  final phoneCtrl = TextEditingController();
  final passwordCtrl = TextEditingController();
  final confirmCtrl = TextEditingController();
  final addressCtrl = TextEditingController();
  final cityCtrl = TextEditingController();
  final pincodeCtrl = TextEditingController();
  final dobCtrl = TextEditingController();
  final notesCtrl = TextEditingController();

  String gender = 'Male';
  bool _obscurePassword = true;

  @override
  void dispose() {
    nameCtrl.dispose();
    emailCtrl.dispose();
    phoneCtrl.dispose();
    passwordCtrl.dispose();
    confirmCtrl.dispose();
    addressCtrl.dispose();
    cityCtrl.dispose();
    pincodeCtrl.dispose();
    dobCtrl.dispose();
    notesCtrl.dispose();
    super.dispose();
  }

  void _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
      initialDate: DateTime.now(),
    );
    if (picked != null) {
      dobCtrl.text = "${picked.day}/${picked.month}/${picked.year}";
    }
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      if (passwordCtrl.text != confirmCtrl.text) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Passwords do not match')));
        return;
      }
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text('Submitted Data'),
          content: SingleChildScrollView(
            child: Text('Name: ${nameCtrl.text}\nEmail: ${emailCtrl.text}\nPhone: ${phoneCtrl.text}\nDOB: ${dobCtrl.text}\nCity: ${cityCtrl.text}\nPincode: ${pincodeCtrl.text}\nGender: $gender\nNotes: ${notesCtrl.text}'),
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final cyan = Colors.cyan[800];
    return Scaffold(
      appBar: AppBar(title: const Text('Complete Form'), backgroundColor: cyan,foregroundColor: Colors.white),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            CustomTextField(label: 'Full Name', hint: 'Enter full name', controller: nameCtrl, prefixIcon: Icons.person),
            CustomTextField(label: 'Email', hint: 'Enter email', controller: emailCtrl, inputType: TextInputType.emailAddress, isEmail: true, prefixIcon: Icons.email),
            CustomTextField(label: 'Phone', hint: 'Enter phone', controller: phoneCtrl, inputType: TextInputType.phone, isPhone: true, prefixIcon: Icons.phone),
            // password with suffix eye
            CustomTextField(
              label: 'Password',
              hint: 'Enter password',
              controller: passwordCtrl,
              obscure: _obscurePassword,
              prefixIcon: Icons.lock,
              suffix: IconButton(
                icon: Icon(_obscurePassword ? Icons.visibility_off : Icons.visibility, color: cyan),
                onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
              ),
            ),
            CustomTextField(label: 'Confirm Password', hint: 'Re-enter', controller: confirmCtrl, obscure: true, prefixIcon: Icons.lock_outline),
            CustomTextField(label: 'Address', hint: 'Enter address', controller: addressCtrl, prefixIcon: Icons.home, maxLines: 3),
            CustomTextField(label: 'City', hint: 'Enter city', controller: cityCtrl, prefixIcon: Icons.location_city),
            CustomTextField(label: 'Pin Code', hint: 'Enter pin code', controller: pincodeCtrl, inputType: TextInputType.number, prefixIcon: Icons.pin_drop),
            // date field
            GestureDetector(
              onTap: _pickDate,
              child: AbsorbPointer(
                child: CustomTextField(label: 'Date of Birth', hint: 'Select date', controller: dobCtrl, prefixIcon: Icons.calendar_today),
              ),
            ),
            // dropdown for gender
            Container(
              margin: const EdgeInsets.only(bottom: 14),
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: Colors.white, borderRadius: BorderRadius.circular(16),
                boxShadow: const [BoxShadow(color: Colors.black12, offset: Offset(0,2), blurRadius: 6)],
              ),
              child: DropdownButtonFormField<String>(
                value: gender,
                items: ['Male','Female','Other'].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
                onChanged: (v) => setState(() => gender = v ?? gender),
                decoration: InputDecoration(
                  labelText: 'Gender',
                  floatingLabelBehavior: FloatingLabelBehavior.always,
                  prefixIcon: Icon(Icons.people, color: cyan),
                  filled: true,
                  fillColor: const Color(0xFFF3F3F3),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
                ),
              ),
            ),
            CustomTextField(label: 'Additional Notes', hint: 'Anything else...', controller: notesCtrl, prefixIcon: Icons.note, maxLines: 4),
            const SizedBox(height: 18),
            ElevatedButton(
              onPressed: _submit,
              style: ElevatedButton.styleFrom(backgroundColor: cyan, padding: const EdgeInsets.symmetric(vertical: 14)),
              child: const Text('Submit', style: TextStyle(color: Colors.white)),
            )
          ],
        ),
      ),
    );
  }
}
