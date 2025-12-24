import 'package:bookinzy/config/app_config.dart';
import 'package:flutter/material.dart';

Widget buildSearchableDropdown<T>({
  required String label,
  required String hint,
  required T? value,
  required List<T> list,
  required ValueChanged<T?> onChanged,
  required String Function(T) itemLabel, // Function to map item to string
  required VoidCallback onAddNewItem, // Callback for the add button
  required BuildContext context, required GestureDetector postWidget
}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      // Label
      Text(
        label,
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: Colors.black,
        ),
      ),
      const SizedBox(height: 10),

      // Searchable Dropdown
      Container(
        height: 50,
        padding: const EdgeInsets.symmetric(horizontal: 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(6),
          border: Border.all(color: darkGrey, width: 0.6),
          color: Colors.white,
        ),
        child: Row(
          children: [
            // Selected Item Display
            Expanded(
              child: GestureDetector(
                onTap: () async {
                  T? selectedItem = await showSearch<T>(
                    context: context,
                    delegate: DropdownSearchDelegate<T>(
                      items: list,
                      itemLabel: itemLabel,
                      onAddNewItem:onAddNewItem
                    ),
                  );
                  if (selectedItem != null) {
                    onChanged(selectedItem);
                  }
                },
                child: Container(
                  color: Colors.transparent,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        value != null ? itemLabel(value) : hint,
                        style: TextStyle(
                          fontSize: 16,
                          color: value != null ? Colors.black : Colors.grey,
                        ),
                      ),
                      const Icon(Icons.arrow_drop_down),
                    ],
                  ),
                ),
              ),
            ),

            // Add New Item Button
            GestureDetector(
              onTap: onAddNewItem,
              child: Container(
                margin: const EdgeInsets.only(left: 10),
                height: 40,
                width: 40,
                decoration: BoxDecoration(
                  color: Colors.blue,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: const Icon(
                  Icons.add,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    ],
  );
}

// Custom Search Delegate
class DropdownSearchDelegate<T> extends SearchDelegate<T> {
  final List<T> items;
  final String Function(T) itemLabel;VoidCallback onAddNewItem;

  DropdownSearchDelegate({
    required this.items,
    required this.itemLabel, required this.onAddNewItem,
  });


  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      IconButton(
        icon: const Icon(Icons.clear),
        onPressed: () {
          query = '';
        },
      ),
      GestureDetector(
        onTap: onAddNewItem,
        child: Container(
          margin: const EdgeInsets.only(left: 10,right: 10),
          height: 40,
          width: 40,
          decoration: BoxDecoration(
            color: Colors.blue,
            borderRadius: BorderRadius.circular(6),
          ),
          child: const Icon(
            Icons.add,
            color: Colors.white,
          ),
        ),
      ),
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.arrow_back),
      onPressed: () {
        Navigator.of(context).pop();
       // close(context, null);
      },
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    final filteredItems = items
        .where((item) => itemLabel(item).toLowerCase().contains(query.toLowerCase()))
        .toList();

    return ListView.builder(
      itemCount: filteredItems.length,
      itemBuilder: (context, index) {
        return ListTile(
          title: Text(itemLabel(filteredItems[index])),
          onTap: () {
            close(context, filteredItems[index]);
          },
        );
      },
    );
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    return buildResults(context);
  }
}