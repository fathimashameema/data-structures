bool anagrams(String word1, String word2) {
  if (word1.length != word2.length) {
    return false;
  }
  List<String> list1 = word1.split('');
  List<String> list2 = word2.split('');
  list1.sort();
  list2.sort();
  word1 = list1.join();
  word2 = list2.join();
  if (word1 != word2) {
    return false;
  }

  // for (int i = 0; i < word1.length; i++) {
  //   if (!word2.contains(word1[i])) {
  //     return false;
  //   }
  // }
  return true;
}
