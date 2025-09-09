int arraySum(List<int> array, int length, int start) {
  if (start > length) {
    return 0;
  }

  return array[start] + arraySum(array, length, start + 1);
}
