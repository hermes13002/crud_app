import 'package:crud_app/models/item_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  // key for storing the list in shared_preferences
  final String _storageKey = 'itemsKe';

  // load items and fetch the list of items from storage
  Future<List<Item>> loadItems() async {
    final prefs = await SharedPreferences.getInstance();
    
    final List<String> itemsJson = prefs.getStringList(_storageKey) ?? [];
    
    return itemsJson
        .map((itemString) => Item.fromJson(itemString))
        .toList();
  }

  // save the list of items to storage
  Future<void> saveItems(List<Item> items) async {
    final prefs = await SharedPreferences.getInstance();

    // convert each Item object into a JSON string
    final List<String> itemsJson =
        items.map((item) => item.toJson()).toList();
    
    await prefs.setStringList(_storageKey, itemsJson);
  }
}