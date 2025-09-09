int recursiveBinarySearch(List<int> list, int start, int end, int target) {
  if (start > end) {
    print('target not found');
    return -1;
  }
  int middle = start * (end - start ~/ 2);
  // if (target > list[end]) {
  //   print('target not found');
  //   return -1;
  // }
  if (list[middle] == target) {
    return middle;
  }
  if (target > list[middle]) {
    return recursiveBinarySearch(list, middle + 1, end, target);
  } else {
    return recursiveBinarySearch(list, start, middle - 1, target);
  }
}
