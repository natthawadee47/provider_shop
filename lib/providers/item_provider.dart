import 'package:flutter/material.dart';
import 'package:provider_shop/models/item.dart';

class ItemProvider extends ChangeNotifier {
  final List<Item> _items = [
    Item(
      id: 'i1',
      name: 'forget me not',
      description: 'purplish-blue petals with yellow centers',
      price: 14.0,
    ),
    Item(
      id: 'i2',
      name: 'primrose',
      description: 'pale to deep yellow with darker yellow-ornge centres',
      price: 12.0,
    ),
    Item(
      id: 'i3',
      name: 'tulip',
      description: 'large, showy, and rightly colored',
      price: 15.99,
    ),
  ];
  List<Item> get items => _items;

  Item findById(String id) {
    return _items.firstWhere((item) => item.id == id);
  }

  void updateItem(String id, Item newItem) {
    final index = _items.indexWhere((item) => item.id == id);
    if (index != -1) {
      _items[index] = newItem;
      notifyListeners(); // แจ้งเตือนการเปลี่ยนแปลง
    }
  }
}