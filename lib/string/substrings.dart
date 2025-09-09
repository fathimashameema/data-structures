// List<String> substring(String word) {
//   List<String> substrings = [];
//   for (int i = 0; i < word.length; i++) {
//     for (int j = i + 1; j <= word.length; j++) {
//       substrings.add(word.substring(i, j));
//     }  
//   }
//   return substrings;
// }
List<String> substring(String word) {
  List<String> substrings = [];
  for (int i = 0; i < word.length; i++) {
    String substring = '';
    for (int j = i; j <= word.length-1; j++) {
      // substrings.add(word.substring(i, j));
      substring = substring + word[j];
      substrings.add(substring);
    }
  }
  return substrings;
}
