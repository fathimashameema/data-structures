List<int> intersection(List<int> list1, List<int> list2) {
  Set<int> output = {};
  for (int i = 0; i < list1.length; i++) {
    if (list2.contains(list1[i])) {
      output.add(list1[i]);
    }
  }
  return output.toList();
  // Set<int> set1 = list1.toSet();
  // Set<int> set2 = list2.toSet();

  // Set<int> output = set1.intersection(set2);
  // return output.toList();
}
