String titleCase(String text) {
  String titleCase = '';
  for (int i = 0; i < text.length; i++) {
    if (i == 0) {
      titleCase = titleCase + text[i].toUpperCase();
    } else if (text[i] == ' ') {
      titleCase = titleCase + text[i];
      titleCase = titleCase + text[i + 1].toUpperCase();
      i++;
    } else {
      titleCase = titleCase + text[i];
    }
  }
  return titleCase;
}
