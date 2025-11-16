import 'package:flutter/material.dart';
import 'package:dropdown_button2/dropdown_button2.dart';

class MultiSelectDropdownPage extends StatefulWidget {
  const MultiSelectDropdownPage({super.key});

  @override
  State<MultiSelectDropdownPage> createState() => _MultiSelectDropdownPageState();
}

class _MultiSelectDropdownPageState extends State<MultiSelectDropdownPage> {
  final List<String> items = [
    "Apple",
    "Banana",
    "Orange",
    "Grapes",
    "Mango",
  ];

  List<String> selectedItems = [];
  bool selectAll = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Multi-Select Dropdown"),
        backgroundColor: Colors.cyan[800],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Select Fruits (with Select All)"),
            const SizedBox(height: 10),

            DropdownButtonHideUnderline(
              child: DropdownButton2(
                isExpanded: true,
                hint: const Text("Select items"),
                buttonStyleData: ButtonStyleData(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.grey.shade400),
                    color: Colors.white,
                  ),
                ),
                dropdownStyleData: DropdownStyleData(
                  maxHeight: 300,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: Colors.white,
                  ),
                ),

                items: [
                  /// ------------------------------
                  /// SELECT ALL checkbox
                  /// ------------------------------
                  DropdownMenuItem(
                    value: "ALL",
                    child: StatefulBuilder(
                      builder: (context, menuSetState) {
                        return Row(
                          children: [
                            Checkbox(
                              value: selectAll,
                              onChanged: (value) {
                                setState(() {
                                  selectAll = value!;
                                  selectedItems =
                                  selectAll ? List.from(items) : [];
                                });
                                menuSetState(() {}); // Update inside dropdown
                              },
                            ),
                            const Text("Select All"),
                          ],
                        );
                      },
                    ),
                  ),

                  /// ------------------------------
                  /// Regular Items
                  /// ------------------------------
                  ...items.map(
                        (item) {
                      return DropdownMenuItem(
                        value: item,
                        child: StatefulBuilder(
                          builder: (context, menuSetState) {
                            final isSelected = selectedItems.contains(item);

                            return InkWell(
                              onTap: () {
                                setState(() {
                                  if (isSelected) {
                                    selectedItems.remove(item);
                                  } else {
                                    selectedItems.add(item);
                                  }

                                  /// update select all checkbox
                                  selectAll = selectedItems.length == items.length;
                                });

                                menuSetState(() {});
                              },
                              child: Row(
                                children: [
                                  Checkbox(
                                    value: isSelected,
                                    onChanged: (checked) {
                                      setState(() {
                                        if (checked!) {
                                          selectedItems.add(item);
                                        } else {
                                          selectedItems.remove(item);
                                        }

                                        selectAll =
                                            selectedItems.length == items.length;
                                      });

                                      menuSetState(() {});
                                    },
                                  ),
                                  Text(item),
                                ],
                              ),
                            );
                          },
                        ),
                      );
                    },
                  ).toList(),
                ],

                onChanged: (value) {},
              ),
            ),

            const SizedBox(height: 20),

            const Text("Selected Items:",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),

            Wrap(
              spacing: 8,
              children: selectedItems
                  .map(
                    (item) => Chip(
                  label: Text(item),
                  deleteIcon: const Icon(Icons.close),
                  onDeleted: () {
                    setState(() {
                      selectedItems.remove(item);
                      selectAll = false;
                    });
                  },
                ),
              )
                  .toList(),
            )
          ],
        ),
      ),
    );
  }
}
