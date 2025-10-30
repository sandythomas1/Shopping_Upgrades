import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shopping_app/models/grocery_item.dart';
import 'package:shopping_app/data/categories.dart';
import 'package:shopping_app/providers/filters_provider.dart';
import 'package:shopping_app/widgets/new_item.dart';
import 'package:http/http.dart' as http;

import '../models/category.dart';

class PantryList extends ConsumerStatefulWidget {
  const PantryList({super.key});

  @override
  ConsumerState<PantryList> createState() => _PantryListState();
}

class _PantryListState extends ConsumerState<PantryList> {
  final kIntitialFilters = {
    Categories.vegetables : true,
    Categories.fruit : true,
    Categories.meat : true,
    Categories.dairy: true,
    Categories.carbs: true,
    Categories.sweets:true,
    Categories.spices : true,
    Categories.convenience:true,
    Categories.hygiene : true,
    Categories.other : true,
  };

  List<GroceryItem> _pantryItems = [];
  var _isLoading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadItems();
  }

  void _loadItems() async{
    final url = Uri.https(
      'grocery-app-825b5-default-rtdb.firebaseio.com', 'pantry-list.json');

    try{
      final response = await http.get(url);
      
      if(response.statusCode >= 400){
        setState(() {
          _error = 'Failed to fetch data try again later.';
        });
      }

      if (response.body == 'null'){
        setState(() {
          _isLoading = false;
        });
        return;
      }

      final Map<String, dynamic> listData= json.decode(response.body);
      final List<GroceryItem> loadedItems = [];
      for(final item in listData.entries){
        final category = categories.entries.firstWhere((catItem) => catItem.value.title == item.value['category']).value;
        loadedItems.add(
          GroceryItem(
            id: item.key, 
            name: item.value['name'], 
            quantity: item.value['quantity'], 
            category: category,
            ),
          );
      }
      setState(() {
        _pantryItems = loadedItems;
        _isLoading = false;
      });
    } catch (error){
        setState(() {
          _error = 'Something went wrong! try again later.';
        });
    }
  }

  List<GroceryItem> _getFilteredItems(Map<Categories, bool> filters){
    if (filters == kIntitialFilters){
      return _pantryItems;
    }
    else{
      return _pantryItems.where((item){
        // if the filter is set on
        if(filters[categoryFromString(item.category.title)]!){
          return true;
        }
        else{
          return false;
        }
        }).toList();
    }
  }

  // void _addItem() async {
  //   final newItem = await Navigator.of(context).push<GroceryItem>(
  //     MaterialPageRoute(
  //       builder: (ctx) => const NewItem()
  //       ),
  //     );

  //   if (newItem == null){
  //     return;
  //   }

  //   setState(() {
  //     _pantryItems.add(newItem);
  //   });
  // }

  // void _removeItem(GroceryItem item) async {
  //   final index = _pantryItems.indexOf(item);
  //   setState(() {
  //     _pantryItems.remove(item);
  //   });

  //   final url = Uri.https(
  //   'grocery-app-825b5-default-rtdb.firebaseio.com', 'patry-list/${item.id}.json');
  //   final response = await http.delete(url);

  //   if(response.statusCode >= 400){
  //     //optional add error message
  //     setState(() {
  //       _pantryItems.insert(index, item);
  //     });
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    final filters = ref.watch(filtersProvider);

    Widget content = const Center(child: Text('No items added yet.'),);

    if (_isLoading){
      content = const Center(child: CircularProgressIndicator(),);
    }

    if (_pantryItems.isNotEmpty){
      //filter then do this
      var _filteredItems = _getFilteredItems(filters);
  
      content = ListView.builder(
        itemCount: _filteredItems.length,
        itemBuilder: (ctx, index) => Dismissible(
          onDismissed: (direction){
            _removeItem(_filteredItems[index]);
          },
          key: ValueKey(_filteredItems[index].id), 
          child: ListTile(
            title: Text(_filteredItems[index].name),
            leading: Container(
              width: 24,
              height: 24,
              color: _filteredItems[index].category.color,
            ),
            trailing: Text(
              _filteredItems[index].quantity.toString(),
            ),
          ),
        ),
      );
    }

    if (_error != null){
      content = Center(child: Text(_error!));
    }

    return Scaffold(
      appBar: AppBar(
        // actions: [
        //   IconButton(
        //     onPressed: _addItem, 
        //     icon: const Icon(Icons.add),
        //     )
        // ],
      ),
      body: content,
    );
  }
}
