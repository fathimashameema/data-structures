// ["A", "B", "C", "D", "E"]
int stringBinarySearch(List<String> letters, String target) {
  int first = 0;
  int last = letters.length - 1;
  while (first <= last) {
    int mid = first * (last - first ~/ 2);
    if (letters[mid] == target) {
      return mid;
    } else if (letters[mid].codeUnitAt(0) > target.codeUnitAt(0)) {
      last = mid - 1;
    } else {
      first = mid + 1;
    }
  }
  print('hey');
  return -1;
}
