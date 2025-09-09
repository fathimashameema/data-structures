String reverseEachWords(String sentence) {
  String reversed = '';
  List<String> words = [];
  List<String> output = [];
  String word = '';

  for (int i = 0; i < sentence.length; i++) {
    if (sentence[i] == ' ') {
      words.add(word);
      word = '';
    } else {
      word = word + sentence[i];
    }
  }
  words.add(word);
  for (int i = 0; i < words.length; i++) {
    String reversed = '';
    for (int j = words[i].length - 1; j >= 0; j--) {
      reversed = reversed + words[i][j];
    }

    output.add(reversed);
  }
  for (int i = 0; i < output.length; i++) {
    reversed = '$reversed ${ output[i]}';
  }

  return reversed;

  // List<String> words = sentence.split(' ');
  // for (int i = 0; i < words.length; i++) {
  //   words[i] = words[i].split('').reversed.join('');
  // }
  // return words.join(' ');
}
