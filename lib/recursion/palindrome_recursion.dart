bool palindromeRecursion(String word, int start, int end) {
  if (start >= end) {
    return true;
  }

  if (word[start] != word[end]) {
    return false;
  }
  return palindromeRecursion(word, start + 1, end - 1);
}
