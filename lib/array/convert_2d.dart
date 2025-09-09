List<int> converToSimpleArray(List<List<int>> values) {
  List<int> simpleArray = [];
  for (int i = 0; i < values.length; i++) {
    simpleArray.addAll(values[i]);
  }
  return simpleArray;
}
