int recursiveLinearSearch(List<int> values, int target, int index) {
  if (index >= values.length) {
    print('value not found');
    return -1;
  }

  if (values[index] == target) {
    return index;
  }
  return recursiveLinearSearch(values, target, index + 1);
}
