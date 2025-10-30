import 'package:flutter/material.dart';
import 'package:shopping_app/models/category.dart';
import 'package:shopping_app/widgets/Filters.dart';
import 'package:shopping_app/widgets/MainDrawer.dart';
import 'package:shopping_app/widgets/grocery_list.dart';
import 'package:shopping_app/widgets/pantry_list.dart';

class TabsScreen extends StatefulWidget {
  const TabsScreen({super.key});

  @override
  State<TabsScreen> createState() {
    return _TabsScreenState();
  }
}

class _TabsScreenState extends State<TabsScreen> {
  int _selectedPageIndex = 0;

  void _selectPage(int index) {
    setState(() {
      _selectedPageIndex = index;
    });
  }

  void _setScreen(String identifier) async {
    Navigator.of(context).pop();
    if (identifier == 'filters'){
      await Navigator.of(context).push<Map<Categories,bool>>(
        MaterialPageRoute(builder: (ctx) => const FiltersScreen()));
    }
  }

  @override
  Widget build(BuildContext context) {
    Widget title = Row(
      mainAxisSize: MainAxisSize.min,
      children: const [
        Icon(Icons.shopping_bag_outlined),
        SizedBox(width: 8),
        Text('Grocery List', style: TextStyle(fontSize: 16)),
      ],
    );
    Widget activePage = GroceryList();
    var activePageTitle = 'Grocery List';

    if (_selectedPageIndex == 1) {
      activePage = PantryList();
      activePageTitle = 'Pantry List';
      title = Row(
        mainAxisSize: MainAxisSize.min,
        children: const [
          Icon(Icons.door_sliding_rounded),
          SizedBox(width: 8),
          Text('Pantry List', style: TextStyle(fontSize: 16)),
        ],
      );
    }

    return Scaffold(
      appBar: AppBar(
        // title: Text(activePageTitle),
        title: title,
      ),
      drawer: MainDrawer(onSelectScreen: _setScreen,),
      body: activePage,
      bottomNavigationBar: BottomNavigationBar(
        onTap: _selectPage,
        currentIndex: _selectedPageIndex,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_bag_outlined),
            label: 'GroceryList',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.door_sliding_rounded),
            label: 'PantryList',
          )
        ],
      ),
    );
  }
}