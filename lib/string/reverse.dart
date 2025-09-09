String reverse(String text) {
  String reversed = '';
  for (int i = text.length - 1; i >= 0; i--) {
    reversed = reversed + text[i];
  }
  // return text.split('').reversed.join('');
  return reversed;
}
