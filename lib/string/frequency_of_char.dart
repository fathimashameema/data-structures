String frequencyOfChar(String word) {
  Map<String, int> frequency = {};
  for (int i = 0; i < word.length; i++) {
    String char = word[i];
    frequency[char] = (frequency[char] ?? 0) + 1;
  }
 return frequency.toString();
}
