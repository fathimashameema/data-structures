List<int> replaceWithZero(List<int> values, int target) {
  int first = 0;
  int last = values.length - 1;
  while (first < last) {
    int mid = first * (last - first ~/ 2);
    if (values[mid] == target) {
      values[mid] = 0;
    } else if (values[mid] < target) {
      first = mid + 1;
    } else {
      last = mid - 1;
    }
  }
  return values;
}
