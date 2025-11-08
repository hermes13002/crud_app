import 'package:crud_app/models/item_model.dart';
import 'package:crud_app/services/storage_service.dart';
import 'package:get/get.dart';

class ItemController extends GetxController {
  var items = <Item>[].obs;

  final StorageService _storageService = StorageService();

  @override
  void onInit() {
    super.onInit();
    _loadItems();
  }

  // load items from storage
  void _loadItems() async {
    items.value = await _storageService.loadItems();
  }

  // save the current list to storage
  Future<void> _saveItems() async {
    await _storageService.saveItems(items);
  }

  // create a new item with a unique ID using timestamp
  void addItem(String content) {
    final newItem = Item(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      content: content,
    );
    
    items.add(newItem);
    _saveItems();
  }

  // update item
  void updateItem(Item updatedItem) {
    int index = items.indexWhere((item) => item.id == updatedItem.id);
    
    if (index != -1) {
      items[index] = updatedItem;
      _saveItems();
    }
  }

  // delete item from the list using its ID
  void deleteItem(String id) {
    items.removeWhere((item) => item.id == id);
    _saveItems();
  }
}