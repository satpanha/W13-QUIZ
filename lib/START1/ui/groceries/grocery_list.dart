import 'package:flutter/material.dart';
import '../../data/mock_grocery_repository.dart';
import '../../models/grocery.dart';
import 'grocery_form.dart';

class GroceryList extends StatefulWidget {
  const GroceryList({super.key});

  @override
  State<GroceryList> createState() => _GroceryListState();
}

class _GroceryListState extends State<GroceryList> {
  int _selectIndex = 0;
  String _searchQuery = '';
  final TextEditingController _controller = TextEditingController();

  void onCreate() async {
    // Navigate to the form screen using the Navigator push
    Grocery? newGrocery = await Navigator.push<Grocery>(
      context,
      MaterialPageRoute(builder: (context) => const GroceryForm()),
    );
    if (newGrocery != null) {
      setState(() {
        dummyGroceryItems.add(newGrocery);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    Widget content = const Center(child: Text('No items added yet.'));

    if (dummyGroceryItems.isNotEmpty) {
      //  Display groceries with an Item builder and  LIst Tile
      content = ListView.builder(
        itemCount: dummyGroceryItems.length,
        itemBuilder: (context, index) =>
            GroceryTile(grocery: dummyGroceryItems[index]),
      );
    }


    final filtered = _searchQuery.trim().isEmpty 
      ? dummyGroceryItems
      : dummyGroceryItems
          .where((g) => g.name.toLowerCase().contains(_searchQuery.toLowerCase()))
          .toList();

    Widget searchContent = Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: TextField(
            controller: _controller,
            decoration: const InputDecoration(
              hintText: 'Search Groceries...',
              icon: Icon(Icons.search), 
            ),
            onChanged: (value) => setState(() => _searchQuery = value ),
          ),
        ),  

        Expanded(
          child: filtered.isEmpty
            ? Center(child: const Text('Not Matching Data'))
            : ListView.builder(
             itemBuilder: (context, index) => GroceryTile(grocery: filtered[index]),
            )
        )
      ],
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Your Groceries'),
        actions: [IconButton(onPressed: onCreate, icon: const Icon(Icons.add))],
      ),
      body: _selectIndex == 0 ? content : searchContent,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectIndex,
        onTap: (i) => setState(() => _selectIndex = i),
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.shop), label: 'Groceries'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
      ],),
    );
  }
}

class GroceryTile extends StatelessWidget {
  const GroceryTile({super.key, required this.grocery});

  final Grocery grocery;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Container(width: 15, height: 15, color: grocery.category.color),
      title: Text(grocery.name),
      trailing: Text(grocery.quantity.toString()),
    );
  }
}
