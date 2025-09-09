// String duplicateChars(String word) {
//   String duplicates = '';
//   for (int i = 0; i < word.length; i++) {
//     int count = 0;
//     for (int j = i + 1; j < word.length; j++) {
//       if (word[i] == word[j]) {
//         count++;
//       }
//     }
//     if (count > 0) {
//       duplicates = duplicates + word[i];
//     }
//   }
//   return duplicates;
// }

List<String> duplicateChars(String word) {
  List<String> duplicates = [];
  Map<String, int> frequency = {};
  for (int i = 0; i < word.length; i++) {
    String char = word[i];
    frequency[char] = (frequency[char] ?? 0) + 1;
  }
  frequency.forEach((char, count) {
    if (count > 1) {
      duplicates.add(char);
    }
  });
  // for (int i = 0; i < word.length; i++) {
  //   if (frequency[word[i]]! > 1) {
  //     if (!duplicates.contains(word[i])) {
  //       duplicates.add(word[i]);
  //     }
  //   }
  // }
  return duplicates;
}
