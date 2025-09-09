String reverseAndSort(String word) {
  List<String> reversed = word.split('').reversed.toList();
  reversed.sort();
  return reversed.join('');
}
