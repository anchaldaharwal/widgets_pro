import 'package:flutter/material.dart';
import 'package:practice_project/pages/widgets/custom_text_field.dart';

class StepperFormPage extends StatefulWidget {
  const StepperFormPage({super.key});
  @override
  State<StepperFormPage> createState() => _StepperFormPageState();
}

class _StepperFormPageState extends State<StepperFormPage> {
  int _step = 0;
  final _formKeys = [GlobalKey<FormState>(), GlobalKey<FormState>(), GlobalKey<FormState>()];

  // controllers (shared)
  final nameCtrl = TextEditingController();
  final emailCtrl = TextEditingController();
  final phoneCtrl = TextEditingController();

  final addressCtrl = TextEditingController();
  final cityCtrl = TextEditingController();
  final pincodeCtrl = TextEditingController();

  final passwordCtrl = TextEditingController();
  final confirmCtrl = TextEditingController();

  @override
  void dispose() {
    nameCtrl.dispose();
    emailCtrl.dispose();
    phoneCtrl.dispose();
    addressCtrl.dispose();
    cityCtrl.dispose();
    pincodeCtrl.dispose();
    passwordCtrl.dispose();
    confirmCtrl.dispose();
    super.dispose();
  }

  void _continue() {
    if (_formKeys[_step].currentState!.validate()) {
      if (_step < 2) setState(() => _step += 1);
      else _submitAll();
    }
  }

  void _back() => setState(() { if (_step > 0) _step -= 1; });

  void _submitAll() {
    if (passwordCtrl.text != confirmCtrl.text) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Passwords do not match')));
      return;
    }
    // show review dialog
    showDialog(context: context, builder: (_) => AlertDialog(
      title: const Text('Review'),
      content: Text('Name: ${nameCtrl.text}\nEmail: ${emailCtrl.text}\nPhone: ${phoneCtrl.text}\nAddress: ${addressCtrl.text}, ${cityCtrl.text}-${pincodeCtrl.text}'),
      actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('Close'))],
    ));
  }

  @override
  Widget build(BuildContext context) {
    final cyan = Colors.cyan[800];
    return Scaffold(
      appBar: AppBar(title: const Text('Stepper Form'), backgroundColor: cyan,foregroundColor: Colors.white),
      body: Stepper(
        currentStep: _step,
        onStepCancel: _back,
        onStepContinue: _continue,
        steps: [
          Step(
            title: const Text('Personal'),
            isActive: _step >= 0,
            content: Form(
              key: _formKeys[0],
              child: Column(
                children: [
                  CustomTextField(label: 'Full Name', hint: 'Enter name', controller: nameCtrl, prefixIcon: Icons.person),
                  CustomTextField(label: 'Email', hint: 'Enter email', controller: emailCtrl, inputType: TextInputType.emailAddress, isEmail: true, prefixIcon: Icons.email),
                  CustomTextField(label: 'Phone', hint: 'Enter phone', controller: phoneCtrl, inputType: TextInputType.phone, isPhone: true, prefixIcon: Icons.phone),
                ],
              ),
            ),
          ),
          Step(
            title: const Text('Address'),
            isActive: _step >= 1,
            content: Form(
              key: _formKeys[1],
              child: Column(
                children: [
                  CustomTextField(label: 'Address', hint: 'Enter address', controller: addressCtrl, prefixIcon: Icons.home, maxLines: 3),
                  CustomTextField(label: 'City', hint: 'Enter city', controller: cityCtrl, prefixIcon: Icons.location_city),
                  CustomTextField(label: 'Pincode', hint: 'Enter pincode', controller: pincodeCtrl, inputType: TextInputType.number, prefixIcon: Icons.pin_drop),
                ],
              ),
            ),
          ),
          Step(
            title: const Text('Account'),
            isActive: _step >= 2,
            content: Form(
              key: _formKeys[2],
              child: Column(
                children: [
                  CustomTextField(label: 'Password', hint: 'Enter password', controller: passwordCtrl, obscure: true, prefixIcon: Icons.lock),
                  CustomTextField(label: 'Confirm Password', hint: 'Re-enter', controller: confirmCtrl, obscure: true, prefixIcon: Icons.lock_outline),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
