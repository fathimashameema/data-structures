void largestElement(List<int> array) {
  int largest = 0;
  for (int i = 0; i < array.length; i++) {
    if (array[i] > largest) {
      largest = array[i];
    }
  }
  print('Largest element is $largest');
}
