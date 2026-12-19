import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final stringProvider = Provider<String>((ref) => 'Szöveg');
final numbersProvider = NotifierProvider<NumbersNotifier, List<int>>( NumbersNotifier.new);
final evenSortedProvder = Provider<List<int>>((ref) {
  final numbers = ref.watch(numbersProvider);
  final evens = numbers.where((n) => n.isEven).toList();
  evens.sort((a, b) => a.compareTo(b));
  return evens;
});


class NumbersNotifier extends Notifier<List<int>> {
  @override
  List<int> build() {
    return [3,7,2,8,1,6,9,11];
  }

  void add(int number) {
    state = [...state, number];
  }
}





class RiverpodTudorial extends ConsumerWidget {
  const RiverpodTudorial({super.key});

  
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final string = ref.watch(stringProvider);
    final evens = ref.watch(evenSortedProvder);
    return Scaffold(
      appBar: AppBar(
        title:  Text(string),
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () => ref.read(numbersProvider.notifier).add(evens.length*2),
      
      
      ),
      body: ListView.builder(
        itemCount: evens.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(evens[index].toString()),
          );
        },
      ),
    );
  }
}