String uniqueChars(String word) {
  String uniques = '';
  Map<String, int> frequency = {};
  for (int i = 0; i < word.length; i++) {
    String char = word[i];
    frequency[char] = (frequency[char] ?? 0) + 1;
  }
    frequency.forEach((char, count) {
      if (count == 1) {
        uniques += char;
      }
    });
  
  return uniques;
}
