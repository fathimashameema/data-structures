// List<int> removeDuplicates(List<int> list) {
//   if (list.isEmpty) {
//     return [];
//   }
//   int value = list[0];

//   List<int> remainingList = list.sublist(1);
//   List<int> result = removeDuplicates(remainingList);

//   if (!result.contains(value)) {
//     result.insert(0, value);
//   }
//   return result;
// }

List<int> removeDup(List<int> list, int index, List<int> result) {
  if (index == list.length) {
    return result;
  }
  if (!result.contains(list[index])) {
    result.add(list[index]);
  }
  return removeDup(list, index + 1, result);
}
