import 'package:flutter/material.dart';

// Task 9: AnimatedList demo — starts empty, items added with animation, removable
class AnimatedListDemo extends StatefulWidget {
  const AnimatedListDemo({Key? key}) : super(key: key);

  @override
  State<AnimatedListDemo> createState() => _AnimatedListDemoState();
}

class _AnimatedListDemoState extends State<AnimatedListDemo> {
  final GlobalKey<AnimatedListState> _listKey = GlobalKey<AnimatedListState>();
  final List<String> _items = [];
  int _nextItem = 0;

  void _addItem() {
    final String item = 'Item ${_nextItem++}';
    _items.insert(0, item);
    _listKey.currentState?.insertItem(0, duration: const Duration(milliseconds: 500));
  }

  void _removeItem(int index) {
    final removed = _items.removeAt(index);
    _listKey.currentState?.removeItem(
      index,
      (context, animation) => _buildItem(removed, animation, removing: true),
      duration: const Duration(milliseconds: 400),
    );
  }

  Widget _buildItem(String item, Animation<double> animation, {bool removing = false}) {
    return SizeTransition(
      sizeFactor: animation,
      axisAlignment: 0.0,
      child: Card(
        margin: const EdgeInsets.symmetric(vertical: 6),
        child: ListTile(
          title: Text(item),
          trailing: IconButton(
            icon: const Icon(Icons.delete),
            onPressed: () {
              final index = _items.indexOf(item);
              if (index >= 0) _removeItem(index);
            },
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            ElevatedButton.icon(onPressed: _addItem, icon: const Icon(Icons.add), label: const Text('Add Item')),
            const SizedBox(width: 12),
            Text('Count: ${_items.length}'),
          ],
        ),
        const SizedBox(height: 8),
        SizedBox(
          height: 240,
          child: AnimatedList(
            key: _listKey,
            initialItemCount: _items.length,
            itemBuilder: (context, index, animation) {
              final item = _items[index];
              return _buildItem(item, animation);
            },
          ),
        ),
      ],
    );
  }
}
