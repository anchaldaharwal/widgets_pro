import 'package:flutter/material.dart';
import 'package:dropdown_button2/dropdown_button2.dart';

class MultiSelectAllInOnePage extends StatefulWidget {
  const MultiSelectAllInOnePage({super.key});

  @override
  State<MultiSelectAllInOnePage> createState() =>
      _MultiSelectAllInOnePageState();
}

class _MultiSelectAllInOnePageState extends State<MultiSelectAllInOnePage> {
  /// DATA LIST
  final List<String> fruits = ["Apple", "Banana", "Orange", "Grapes", "Mango"];
  final List<String> animals = ["Dog", "Cat", "Cow", "Elephant", "Lion"];

  /// SELECTED VALUES
  List<String> selectedFruits = [];
  List<String> selectedFruitsSearch = [];
  List<String> selectedLimited = [];
  List<String> selectedGrouped = [];

  bool selectAll = false;
  String searchText = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("All Multi-Select Dropdowns"),
        backgroundColor: Colors.cyan,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _title("1) Multi-Select with Select All"),
            _multiSelectWithSelectAll(),

            _title("2) Multi-Select with Search"),
            _multiSelectWithSearch(),

            _title("3) Multi-Select with Selection Limit (Max 3)"),
            _multiSelectLimit(),

            _title("4) Multi-Select with Chips Inside Dropdown"),
            _multiSelectWithChips(),

            _title("5) Multi-Select Grouped Category"),
            _multiSelectGrouped(),
          ],
        ),
      ),
    );
  }

  Widget _title(String text) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 12),
    child: Text(
      text,
      style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
    ),
  );

  // ------------------------------------------------------------------
  // 1) SELECT ALL
  // ------------------------------------------------------------------
  Widget _multiSelectWithSelectAll() {
    return DropdownButtonHideUnderline(
      child: DropdownButton2(
        isExpanded: true,
        hint: const Text("Select items"),
        buttonStyleData: _buttonStyle(),
        dropdownStyleData: _dropdownStyle(),

        items: [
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
                          selectedFruits =
                          selectAll ? List.from(fruits) : [];
                        });
                        menuSetState(() {});
                      },
                    ),
                    const Text("Select All"),
                  ],
                );
              },
            ),
          ),

          /// FRUIT LIST ITEMS
          ...fruits.map(
                (item) {
              return DropdownMenuItem(
                value: item,
                child: StatefulBuilder(
                  builder: (context, menuSetState) {
                    final isSelected = selectedFruits.contains(item);

                    return InkWell(
                      onTap: () {
                        setState(() {
                          isSelected
                              ? selectedFruits.remove(item)
                              : selectedFruits.add(item);

                          selectAll = selectedFruits.length == fruits.length;
                        });

                        menuSetState(() {});
                      },
                      child: Row(
                        children: [
                          Checkbox(
                            value: isSelected,
                            onChanged: (checked) {
                              setState(() {
                                checked!
                                    ? selectedFruits.add(item)
                                    : selectedFruits.remove(item);

                                selectAll =
                                    selectedFruits.length == fruits.length;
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
          )
        ],

        onChanged: (value) {},
      ),
    );
  }

  // ------------------------------------------------------------------
  // 2) MULTI SELECT WITH SEARCH
  // ------------------------------------------------------------------
  Widget _multiSelectWithSearch() {
    return DropdownButtonHideUnderline(
      child: DropdownButton2(
        isExpanded: true,
        hint: const Text("Search Fruits"),
        buttonStyleData: _buttonStyle(),
        dropdownStyleData: _dropdownStyle(),

        items: [
          DropdownMenuItem(
            enabled: false,
            child: TextField(
              decoration: const InputDecoration(
                hintText: "Search...",
                prefixIcon: Icon(Icons.search),
              ),
              onChanged: (value) => setState(() => searchText = value),
            ),
          ),

          ...fruits
              .where((item) =>
              item.toLowerCase().contains(searchText.toLowerCase()))
              .map((item) {
            final isSelected = selectedFruitsSearch.contains(item);

            return DropdownMenuItem(
              value: item,
              child: StatefulBuilder(
                builder: (context, menuSetState) => CheckboxListTile(
                  value: isSelected,
                  title: Text(item),
                  onChanged: (checked) {
                    setState(() {
                      checked!
                          ? selectedFruitsSearch.add(item)
                          : selectedFruitsSearch.remove(item);
                    });
                    menuSetState(() {});
                  },
                ),
              ),
            );
          }),
        ],

        onChanged: (value) {},
      ),
    );
  }

  // ------------------------------------------------------------------
  // 3) LIMITED SELECTION MAX 3
  // ------------------------------------------------------------------
  Widget _multiSelectLimit() {
    return DropdownButtonHideUnderline(
      child: DropdownButton2(
        isExpanded: true,
        hint: const Text("Select max 3 items"),
        buttonStyleData: _buttonStyle(),
        dropdownStyleData: _dropdownStyle(),

        items: fruits.map((item) {
          bool isSelected = selectedLimited.contains(item);

          return DropdownMenuItem(
            value: item,
            child: StatefulBuilder(
              builder: (context, menuSetState) => CheckboxListTile(
                value: isSelected,
                title: Text(item),
                onChanged: (checked) {
                  setState(() {
                    if (checked!) {
                      if (selectedLimited.length < 3) {
                        selectedLimited.add(item);
                      }
                    } else {
                      selectedLimited.remove(item);
                    }
                  });
                  menuSetState(() {});
                },
              ),
            ),
          );
        }).toList(),

        onChanged: (value) {},
      ),
    );
  }

  // ------------------------------------------------------------------
  // 4) MULTI SELECT WITH CHIPS AS VALUE
  // ------------------------------------------------------------------
  Widget _multiSelectWithChips() {
    return DropdownButtonHideUnderline(
      child: DropdownButton2(
        isExpanded: true,

        hint: Text(selectedFruitsSearch.isEmpty
            ? "Select items"
            : selectedFruitsSearch.join(", ")),

        buttonStyleData: _buttonStyle(),
        dropdownStyleData: _dropdownStyle(),

        items: fruits.map((item) {
          bool isSelected = selectedFruitsSearch.contains(item);

          return DropdownMenuItem(
            value: item,
            child: StatefulBuilder(
              builder: (context, menuSetState) => Row(
                children: [
                  Checkbox(
                    value: isSelected,
                    onChanged: (checked) {
                      setState(() {
                        checked!
                            ? selectedFruitsSearch.add(item)
                            : selectedFruitsSearch.remove(item);
                      });
                      menuSetState(() {});
                    },
                  ),
                  Text(item),
                ],
              ),
            ),
          );
        }).toList(),

        onChanged: (value) {},
      ),
    );
  }

  // ------------------------------------------------------------------
  // 5) GROUPED CATEGORY
  // ------------------------------------------------------------------
  Widget _multiSelectGrouped() {
    return DropdownButtonHideUnderline(
      child: DropdownButton2(
        isExpanded: true,
        hint: const Text("Select from categories"),
        buttonStyleData: _buttonStyle(),
        dropdownStyleData: _dropdownStyle(),

        items: [
          DropdownMenuItem(
            enabled: false,
            child: Text("Fruits", style: _categoryStyle()),
          ),
          ...fruits.map(_groupTile),

          DropdownMenuItem(
            enabled: false,
            child: Text("Animals", style: _categoryStyle()),
          ),
          ...animals.map(_groupTile),
        ],

        onChanged: (value) {},
      ),
    );
  }

  DropdownMenuItem _groupTile(String item) {
    final selected = selectedGrouped.contains(item);

    return DropdownMenuItem(
      value: item,
      child: StatefulBuilder(
        builder: (context, menuSetState) => CheckboxListTile(
          value: selected,
          title: Text(item),
          onChanged: (checked) {
            setState(() {
              checked!
                  ? selectedGrouped.add(item)
                  : selectedGrouped.remove(item);
            });
            menuSetState(() {});
          },
        ),
      ),
    );
  }

  // ------------------------------------------------------------------
  // STYLES
  // ------------------------------------------------------------------

  ButtonStyleData _buttonStyle() => ButtonStyleData(
    padding: const EdgeInsets.symmetric(horizontal: 12),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(10),
      border: Border.all(color: Colors.grey.shade400),
      color: Colors.white,
    ),
  );

  DropdownStyleData _dropdownStyle() => DropdownStyleData(
    maxHeight: 350,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(10),
      color: Colors.white,
    ),
  );

  TextStyle _categoryStyle() =>
      const TextStyle(fontSize: 15, fontWeight: FontWeight.bold);
}
