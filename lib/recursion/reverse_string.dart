String reverse(String word, int length) {
  if (length < 0) {
    return '';
  }
  String reversed = '';
  reversed = reversed + word[length];
  if (length == 0) {
    return reversed;
  }
  return reverse(word, length - 1);
}
