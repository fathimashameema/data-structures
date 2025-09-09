
void sum(List<int> values) {
  int sum = 0;

  for (int i = 0; i < values.length; i++) {
    sum = sum + values[i];
  }
  print('sum is $sum');
}
