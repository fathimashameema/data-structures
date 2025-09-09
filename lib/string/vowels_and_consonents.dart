Map vowelsAndConsonents(String word) {
  int vowelCount = 0;
  int consonentCount = 0;

  for (int i = 0; i < word.length; i++) {
    if (word[i] == ' ') {
      continue;
    }
    if (word[i] == 'a' ||
        word[i] == 'e' ||
        word[i] == 'u' ||
        word[i] == 'i' ||
        word[i] == 'o') {
      vowelCount++;
    } else {
      consonentCount++;
    }
  }
  Map<String, int> output = {
    'Vowels': vowelCount,
    'Consonents': consonentCount
  };
  return output;
}
