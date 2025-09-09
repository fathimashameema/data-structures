void palindrome(String text) {
  // String reversed = text.split('').reversed.join('');
  String reversed = '';
  text = text.toLowerCase();
  for (int i = text.length - 1; i >= 0; i--) {
    reversed = reversed + text[i];
  }
  if (text == reversed) {
    print('entered text is palindrome');
  } else {
    print('entered text is not palindrome');
  }
}
