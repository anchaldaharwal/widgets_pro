import 'package:flutter/material.dart';
import 'package:practice_project/pages/widgets/custom_text_field.dart';

class MultiPageWizard extends StatefulWidget {
  const MultiPageWizard({super.key});
  @override
  State<MultiPageWizard> createState() => _MultiPageWizardState();
}

class _MultiPageWizardState extends State<MultiPageWizard> {
  final pageController = PageController();
  int page = 0;
  final _formKeys = [GlobalKey<FormState>(), GlobalKey<FormState>(), GlobalKey<FormState>()];

  // shared controllers
  final name = TextEditingController();
  final email = TextEditingController();
  final city = TextEditingController();
  final address = TextEditingController();
  final phone = TextEditingController();
  final password = TextEditingController();

  void _next() {
    if (_formKeys[page].currentState!.validate()) {
      if (page < 2) {
        pageController.nextPage(duration: const Duration(milliseconds: 300), curve: Curves.ease);
      } else {
        _submit();
      }
    }
  }

  void _prev() {
    if (page > 0) {
      pageController.previousPage(duration: const Duration(milliseconds: 300), curve: Curves.ease);
    }
  }

  void _submit() {
    // simple submit
    if (password.text.isEmpty) return;
    showDialog(context: context, builder: (_) => AlertDialog(
      title: const Text('Submitted Wizard'),
      content: Text('Name: ${name.text}\nEmail: ${email.text}\nCity: ${city.text}\nAddress: ${address.text}\nPhone: ${phone.text}'),
    ));
  }

  @override
  void dispose() {
    pageController.dispose();
    name.dispose(); email.dispose(); city.dispose(); address.dispose(); phone.dispose(); password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cyan = Colors.cyan[800];
    return Scaffold(
      appBar: AppBar(title: const Text('Wizard Form'), backgroundColor: cyan,foregroundColor: Colors.white),
      body: Column(
        children: [
          Expanded(
            child: PageView(
              controller: pageController,
              onPageChanged: (p) => setState(() => page = p),
              children: [
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Form(
                    key: _formKeys[0],
                    child: Column(
                      children: [
                        CustomTextField(label: 'Name', hint: 'Your name', controller: name, prefixIcon: Icons.person),
                        CustomTextField(label: 'Email', hint: 'Your email', controller: email, inputType: TextInputType.emailAddress, isEmail: true, prefixIcon: Icons.email),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Form(
                    key: _formKeys[1],
                    child: Column(
                      children: [
                        CustomTextField(label: 'City', hint: 'City', controller: city, prefixIcon: Icons.location_city),
                        CustomTextField(label: 'Address', hint: 'Address', controller: address, maxLines: 3, prefixIcon: Icons.home),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Form(
                    key: _formKeys[2],
                    child: Column(
                      children: [
                        CustomTextField(label: 'Phone', hint: 'Phone', controller: phone, inputType: TextInputType.phone, isPhone: true, prefixIcon: Icons.phone),
                        CustomTextField(label: 'Password', hint: 'Password', controller: password, obscure: true, prefixIcon: Icons.lock),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Row(
              children: [
                if (page > 0)
                  Expanded(
                    child: OutlinedButton(
                      onPressed: _prev,
                      child: const Text('Back'),
                    ),
                  ),
                if (page > 0) const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: _next,
                    style: ElevatedButton.styleFrom(backgroundColor: cyan,foregroundColor: Colors.white),
                    child: Text(page < 2 ? 'Next' : 'Submit'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
