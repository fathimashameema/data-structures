String commonPrefix(List<String> str) {
  if (str.isEmpty) {
    return 'no common prefix';
  }
  String commonPrefix = '';
  for (int i = 0; i < str[0].length; i++) {
    String char = str[0][i];
    for (int j = 0; j < str.length; j++) {
      if (i >= str[j].length || str[j][i] != char) {
        return commonPrefix;
      }
    }
    commonPrefix = commonPrefix + char;
  }
  return commonPrefix;
}
