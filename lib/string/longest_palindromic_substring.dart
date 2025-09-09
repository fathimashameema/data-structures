String lonestPalindromicSubstring(String word) {
  List<String> substrings = [];
  List<String> palindroms = [];
  String longest = '';
  for (int i = 0; i < word.length; i++) {
    String substring = '';
    for (int j = i; j <= word.length - 1; j++) {
      substring = substring + word[j];
      substrings.add(substring);
    }
  }

  for (int i = 0; i < substrings.length; i++) {
    String reversed = '';
    String currentWord = substrings[i];
    for (int j = currentWord.length - 1; j >= 0; j--) {
      reversed = reversed + currentWord[j];
      if (currentWord == reversed) {
        palindroms.add(currentWord);
      }
    }
  }
  for (int i = 0; i < palindroms.length; i++) {
    if (palindroms[i].length > longest.length) {
      longest = palindroms[i];
    }
  }
  print(substrings);
  print(palindroms);
  return longest;
}
