String uniqueLongest(String sentance) {
  String longest = '';
  String word = '';

  for (int i = 0; i <= sentance.length; i++) {
    if (i == sentance.length || sentance[i] == ' ') {
      if (word.isNotEmpty) {
        Map<String, int> frequency = {};
        bool isUnique = true;
        for (int j = 0; j < word.length; j++) {
          String char = word[j];
          frequency[char] = (frequency[char] ?? 0) + 1;
          if (frequency[char]! > 1) {
            isUnique = false;
            break; 
          }  
        }
        if (isUnique && word.length > longest.length) {
          longest = word;
        }
        word = '';  
      }
    } else {
      word = word + sentance[i];
    }
  }
  return longest;
}
