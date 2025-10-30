import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shopping_app/models/category.dart';
import 'package:shopping_app/providers/filters_provider.dart';

// Add colors to filters

class FiltersScreen extends ConsumerWidget{
  const FiltersScreen({super.key});

  @override
    Widget build(BuildContext context, WidgetRef ref) {
      final activeFilters = ref.watch(filtersProvider);
      return Scaffold(
        appBar: AppBar(
          title: const Text('Your Filters'),
        ),
        body: 
          Column(
            children: [
              SwitchListTile(
                value: activeFilters[Categories.vegetables]!, 
                onChanged: (isChecked){
                  ref.read(filtersProvider.notifier).setFilter(Categories.vegetables, isChecked);
                },
                title: Text('Vegetables', style: Theme.of(context).textTheme.titleLarge!.copyWith(
                  color: Theme.of(context).colorScheme.onBackground,
                  ),
                ),
                subtitle: Text('Show vegetable groceries.',style: Theme.of(context).textTheme.labelMedium!.copyWith(
                  color: Theme.of(context).colorScheme.onBackground,),
                  ),
                activeColor: Theme.of(context).colorScheme.tertiary,
                contentPadding: EdgeInsets.only(left:34, right:22),
              ),
              SwitchListTile(
                value: activeFilters[Categories.fruit]!, 
                onChanged: (isChecked){
                  ref.read(filtersProvider.notifier).setFilter(Categories.fruit, isChecked);
                },
                title: Text('Fruits', style: Theme.of(context).textTheme.titleLarge!.copyWith(
                  color: Theme.of(context).colorScheme.onBackground,
                  ),
                ),
                subtitle: Text('Show fruit groceries.',style: Theme.of(context).textTheme.labelMedium!.copyWith(
                  color: Theme.of(context).colorScheme.onBackground,),
                  ),
                activeColor: Theme.of(context).colorScheme.tertiary,
                contentPadding: EdgeInsets.only(left:34, right:22),
              ),
              SwitchListTile(
                value: activeFilters[Categories.meat]!, 
                onChanged: (isChecked){
                  ref.read(filtersProvider.notifier).setFilter(Categories.meat, isChecked);
                },
                title: Text('Meats', style: Theme.of(context).textTheme.titleLarge!.copyWith(
                  color: Theme.of(context).colorScheme.onBackground,
                  ),
                ),
                subtitle: Text('Show meat groceries.',style: Theme.of(context).textTheme.labelMedium!.copyWith(
                  color: Theme.of(context).colorScheme.onBackground,),
                  ),
                activeColor: Theme.of(context).colorScheme.tertiary,
                contentPadding: EdgeInsets.only(left:34, right:22),
              ),
              SwitchListTile(
                value: activeFilters[Categories.dairy]!, 
                onChanged: (isChecked){
                  ref.read(filtersProvider.notifier).setFilter(Categories.dairy, isChecked);
                },
                title: Text('Dairys', style: Theme.of(context).textTheme.titleLarge!.copyWith(
                  color: Theme.of(context).colorScheme.onBackground,
                  ),
                ),
                subtitle: Text('Show dairy groceries.',style: Theme.of(context).textTheme.labelMedium!.copyWith(
                  color: Theme.of(context).colorScheme.onBackground,),
                  ),
                activeColor: Theme.of(context).colorScheme.tertiary,
                contentPadding: EdgeInsets.only(left:34, right:22),
              ),
              SwitchListTile(
                value: activeFilters[Categories.carbs]!, 
                onChanged: (isChecked){
                  ref.read(filtersProvider.notifier).setFilter(Categories.carbs, isChecked);
                },
                title: Text('Carbs', style: Theme.of(context).textTheme.titleLarge!.copyWith(
                  color: Theme.of(context).colorScheme.onBackground,
                  ),
                ),
                subtitle: Text('Show carb groceries.',style: Theme.of(context).textTheme.labelMedium!.copyWith(
                  color: Theme.of(context).colorScheme.onBackground,),
                  ),
                activeColor: Theme.of(context).colorScheme.tertiary,
                contentPadding: EdgeInsets.only(left:34, right:22),
              ),
              SwitchListTile(
                value: activeFilters[Categories.sweets]!, 
                onChanged: (isChecked){
                  ref.read(filtersProvider.notifier).setFilter(Categories.sweets, isChecked);
                },
                title: Text('Sweets', style: Theme.of(context).textTheme.titleLarge!.copyWith(
                  color: Theme.of(context).colorScheme.onBackground,
                  ),
                ),
                subtitle: Text('Show sweet groceries.',style: Theme.of(context).textTheme.labelMedium!.copyWith(
                  color: Theme.of(context).colorScheme.onBackground,),
                  ),
                activeColor: Theme.of(context).colorScheme.tertiary,
                contentPadding: EdgeInsets.only(left:34, right:22),
              ),
              SwitchListTile(
                value: activeFilters[Categories.spices]!, 
                onChanged: (isChecked){
                  ref.read(filtersProvider.notifier).setFilter(Categories.spices, isChecked);
                },
                title: Text('Spices', style: Theme.of(context).textTheme.titleLarge!.copyWith(
                  color: Theme.of(context).colorScheme.onBackground,
                  ),
                ),
                subtitle: Text('Show spice groceries.',style: Theme.of(context).textTheme.labelMedium!.copyWith(
                  color: Theme.of(context).colorScheme.onBackground,),
                  ),
                activeColor: Theme.of(context).colorScheme.tertiary,
                contentPadding: EdgeInsets.only(left:34, right:22),
              ),
              SwitchListTile(
                value: activeFilters[Categories.convenience]!, 
                onChanged: (isChecked){
                  ref.read(filtersProvider.notifier).setFilter(Categories.convenience, isChecked);
                },
                title: Text('Conviences', style: Theme.of(context).textTheme.titleLarge!.copyWith(
                  color: Theme.of(context).colorScheme.onBackground,
                  ),
                ),
                subtitle: Text('Show convenience groceries.',style: Theme.of(context).textTheme.labelMedium!.copyWith(
                  color: Theme.of(context).colorScheme.onBackground,),
                  ),
                activeColor: Theme.of(context).colorScheme.tertiary,
                contentPadding: EdgeInsets.only(left:34, right:22),
              ),
                            SwitchListTile(
                value: activeFilters[Categories.hygiene]!, 
                onChanged: (isChecked){
                  ref.read(filtersProvider.notifier).setFilter(Categories.hygiene, isChecked);
                },
                title: Text('Hygienic', style: Theme.of(context).textTheme.titleLarge!.copyWith(
                  color: Theme.of(context).colorScheme.onBackground,
                  ),
                ),
                subtitle: Text('Show hygiene groceries.',style: Theme.of(context).textTheme.labelMedium!.copyWith(
                  color: Theme.of(context).colorScheme.onBackground,),
                  ),
                activeColor: Theme.of(context).colorScheme.tertiary,
                contentPadding: EdgeInsets.only(left:34, right:22),
              ),
              SwitchListTile(
                value: activeFilters[Categories.spices]!, 
                onChanged: (isChecked){
                  ref.read(filtersProvider.notifier).setFilter(Categories.spices, isChecked);
                },
                title: Text('Others', style: Theme.of(context).textTheme.titleLarge!.copyWith(
                  color: Theme.of(context).colorScheme.onBackground,
                  ),
                ),
                subtitle: Text('Show other groceries.',style: Theme.of(context).textTheme.labelMedium!.copyWith(
                  color: Theme.of(context).colorScheme.onBackground,),
                  ),
                activeColor: Theme.of(context).colorScheme.tertiary,
                contentPadding: EdgeInsets.only(left:34, right:22),
              ),
            ],
          ),
      );
    }
}