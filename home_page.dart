import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:practice_project/pages/widgets/custom_app_bar.dart';
import 'package:practice_project/pages/widgets/custom_bottom_nav_bar.dart';
import 'package:practice_project/pages/widgets/custom_drawer.dart';
import 'package:practice_project/pages/widgets/form_cubit.dart';
import 'package:practice_project/pages/widgets/select_all_dropdown.dart';
import 'bottom_sheet_form.dart';
import 'complete_form_page.dart';
import 'cubit_form_screen.dart';
import 'multi_page_wizard.dart';
import 'multi_select_dropdown_page.dart';
import 'stepper_form.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: CustomAppBar(),
      drawer: CustomDrawer(userName: "John Doe"),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const SizedBox(height: 8),
          tile(context, 'Complete Single Page Form', CompleteFormPage()),
          tile(context, 'Stepper Form (Multi-step)', StepperFormPage()),
          tile(context, 'Multi-Page Wizard', MultiPageWizard()),
          tile(context, 'Bottom Sheet Form', BottomSheetFormPage()),
          tile(context, 'Multi Select All', MultiSelectAllInOnePage()),
          tile(context, 'Single Multi Select All', MultiSelectDropdownPage()),
          tile(
            context,
            'BLoC / Cubit Validated Form',
            BlocProvider(
              create: (_) => FormCubit(),
              child: const CubitFormScreen(),
            ),
          ),
        ],
      ),
    );
  }

  Widget tile(BuildContext context, String title, Widget page) {
    return Card(
      surfaceTintColor: Colors.white,
      color: Colors.white,
      elevation: 5,
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        title: Text(title),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => page)),
      ),
    );
  }
}

class ConsentHomePage extends StatefulWidget {
  const ConsentHomePage({super.key});

  @override
  State<ConsentHomePage> createState() => ConsentHomePageState();
}

class ConsentHomePageState extends State<ConsentHomePage> {
  int currentIndex = 0;

  /// All your Pages here
  final List<Widget> pages = const [
    CompleteFormPage(),
    StepperFormPage(),
    MultiPageWizard(),
    BottomSheetFormPage(),
    CubitFormScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(),

      drawer: CustomDrawer(
        userName: "John Doe",
      ),

      body: pages[currentIndex],

      bottomNavigationBar: CustomBottomNavBar(
        currentIndex: currentIndex,
        onItemSelected: (index) {
          setState(() => currentIndex = index);
        },
      ),
    );
  }
}
