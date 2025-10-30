import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shopping_app/data/categories.dart';
import 'package:shopping_app/models/category.dart';
import 'package:shopping_app/providers/filters_provider.dart';
import 'package:shopping_app/widgets/new_item.dart';
import 'package:shopping_app/widgets/favorites_page.dart';
import 'package:shopping_app/models/grocery_item.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class GroceryList extends ConsumerStatefulWidget {
  const GroceryList({super.key});

  @override
  ConsumerState<GroceryList> createState() => _GroceryListState();
}
class _GroceryListState extends ConsumerState<GroceryList> {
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
  List<GroceryItem> _groceryItems = [];
  late Future<List<GroceryItem>> _loadedItems;
  var _isLoading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadItems();
  }

  void _loadItems() async{
    final url = Uri.https(
      'grocery-app-825b5-default-rtdb.firebaseio.com', 'shopping-list.json');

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
            isFavorite: item.value['isFavorite'] ?? false,
            ),
          );
      }
      setState(() {
        _groceryItems = loadedItems;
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
      return _groceryItems;
    }
    else{
      return _groceryItems.where((item){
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

  void _addItem() async {
    final newItem = await Navigator.of(context).push<GroceryItem>(
      MaterialPageRoute(
        builder: (ctx) => const NewItem(),
      ),
    );

    if (newItem == null) {
      return;
    }
    setState(() {
      _groceryItems.add(newItem);
    });
  }

  void _removeItem(GroceryItem item) async {
    final index = _groceryItems.indexOf(item);
    setState(() {
      _groceryItems.remove(item);
    });

    final url = Uri.https(
    'grocery-app-825b5-default-rtdb.firebaseio.com', 'shopping-list/${item.id}.json');
    final response = await http.delete(url);

    if(response.statusCode >= 400){
      //optional add error message
      setState(() {
        _groceryItems.insert(index, item);
      });
    }

    final result = await showYesNoDialog(context);

    if (result == true) {
      addToPantry(item);
    }
  }

  Future<bool?> showYesNoDialog(BuildContext context) {
    return showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Should I add it to your pantry'),
        content: const Text('Did you buy the item?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('No'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Yes'),
          ),
        ],
      ),
    );
  }
  
  void addToPantry(GroceryItem item) async {
      final url = Uri.https(
        'grocery-app-825b5-default-rtdb.firebaseio.com', 'pantry-list.json');
      http.post(
        url,
        headers: {
          'Content-Type': 'application/json',
        },
        body: json.encode(
          {
            'name': item.name,
            'quantity': item.quantity,
            'category': item.category.title,
          },
        ),
      );
  }

  void _toggleFavorite(GroceryItem item) async {  //may need to change
    final itemIndex = _groceryItems.indexWhere((i) => i.id == item.id);
    if (itemIndex == -1) return;

    final updatedItem = item.copyWith(isFavorite: !item.isFavorite);
    
    setState(() {
      _groceryItems[itemIndex] = updatedItem;
    });

    final url = Uri.https(
      'grocery-app-825b5-default-rtdb.firebaseio.com',
      'shopping-list/${item.id}.json',
    );

    final response = await http.patch(
      url,
      headers: {
        'Content-Type': 'application/json',
      },
      body: json.encode({
        'isFavorite': updatedItem.isFavorite,
      }),
    );

    if (response.statusCode >= 400) {
      setState(() {
        _groceryItems[itemIndex] = item;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final filters = ref.watch(filtersProvider);

    Widget content = const Center(child: Text('No items added yet.'),);

    if (_isLoading){
      content = const Center(child: CircularProgressIndicator(),);
    }

    if (_groceryItems.isNotEmpty){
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
            trailing:Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      _filteredItems[index].quantity.toString(),
                    ),
                    IconButton(
                      icon: Icon(
                        _filteredItems[index].isFavorite
                            ? Icons.favorite
                            : Icons.favorite_border,
                        color: _filteredItems[index].isFavorite
                            ? Colors.red
                            : null,
                      ),
                      onPressed: () {
                        _toggleFavorite(_filteredItems[index]);
                      },
                    ),
                  ],
                ),
            //  Text(
            //   _filteredItems[index].quantity.toString(),
            // ),
          ),
        ),
      );
    }

    if (_error != null){
      content = Center(child: Text(_error!));
    }

    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            onPressed: _addItem,
            icon: const Icon(Icons.add),
          ),
          IconButton(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (ctx) => FavoritesPage(
                    groceryItems: _groceryItems,
                    onToggleFavorite: _toggleFavorite,
                    onRemoveItem: _removeItem,
                  ),
                ),
              );
            },
            icon: const Icon(Icons.favorite),
          ),
        ],
      ),
      body: content,
    );
  }
}
