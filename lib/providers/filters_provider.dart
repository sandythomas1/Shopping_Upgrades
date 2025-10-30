import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:shopping_app/models/category.dart';


class FiltersNotifier extends StateNotifier<Map<Categories,bool>>{
  FiltersNotifier(): super({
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
  });

  void setFilters(Map<Categories, bool> chosenFilters){
    state = chosenFilters;
  }

  void setFilter(Categories filter, bool isActive){
    state ={
      ...state,
      filter:isActive,
    };
  }
}

final filtersProvider = StateNotifierProvider<FiltersNotifier, Map<Categories,bool>>(
  (ref) => FiltersNotifier(),
  );