void secondLargestElement(List<int> array) {
  int largest = 0;
  int secondLargest = 0;
  for (int i = 0; i < array.length; i++) {
    if (array[i] > secondLargest) {
      secondLargest = array[i];
    }
    if (array[i] > largest) {
      secondLargest = largest;
      largest = array[i];
    }
  }
  print('Largest element is $largest');
  print('second Largest element is $secondLargest');
}
