bool paranthesisPalindrome(String paranthesis) {
  // String reversed = paranthesis.split('').reversed.toList().join('');
  String reversed = '';
  for (int i = paranthesis.length - 1; i >= 0; i--) {
    reversed = reversed + paranthesis[i];
  }
  if (paranthesis == reversed) {
    return true;
  } else {
    return false;
  }
}
