List<int> removeLastInsatnce(List<int> values, int instance) {
  int index = 0;
  for (int i = 0; i < values.length; i++) {
    if (values[i] == instance) {
      index = i;
    }
  }
  values.removeAt(index);
  return values;
}
