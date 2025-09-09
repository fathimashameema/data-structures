void linearSearch(int num, List values) {
  for (int i = 0; i < values.length; i++) {
    if (values[i] == num) {
      print('value $num found at $i');
    } else {
      print('value is not found');
    }
  }
}
