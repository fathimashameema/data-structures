List<String> bubbleSortString(List<String> str) {
  int len = str.length;
  bool didSwap = false;
  for (int i = len - 1; i > 0; i--) {
    for (int j = 0; j < i; j++) {
      if (str[j].codeUnitAt(0) > str[j + 1].codeUnitAt(0)) {
        String temp = str[j];
        str[j] = str[j + 1];
        str[j + 1] = temp;
        didSwap = true;
      }
    }
    if (didSwap == false) {
      break;
    }
  }
  return str;
}
