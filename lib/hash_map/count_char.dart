void countChar(String word) {
  Map<String, int> frequency = {};
  for (int i = 0; i < word.length; i++) {
    String char = word[i];
    if (frequency.containsKey(char)) {
      frequency[char] = frequency[char]! + 1;
    } else {
      frequency[char] = 1;
    }
  }
  for (int i = 0; i < word.length; i++) {
    print('${word[i]} : ${frequency[word[i]]}');
  }
}
