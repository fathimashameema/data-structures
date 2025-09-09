int countSwap(List<int> array) {
  int len = array.length;
  int count = 0;
  for (int i = len - 1; i >= 1; i--) {
    for (int j = 0; j < i; j++) {
      if (array[j] > array[j + 1]) {
        int temp = array[j];
        array[j] = array[j + 1];
        array[j + 1] = temp;
        count++;
      }
      
    }
    if (count == 0) {
      break;
    }
  }
  return count;
}
