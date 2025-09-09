class StringOperations {
  String changeText(String text, int key) {
    int newKey = key % 26;
    List<String> textWord = text.split('');
    for (int i = 0; i < text.length; i++) {
      int letterPosition = text.codeUnitAt(i) + newKey;
      if (letterPosition <= 122) {
        textWord[i] = String.fromCharCode(letterPosition);
        // print(textWord[i]);
      } else {
        int value = 96 + letterPosition % 122;
        textWord[i] = String.fromCharCode(value);
        // print(textWord[i]);
      }
    }
    String returnText = textWord.join('');
    // print(returnText);

    return returnText;
  }

  String numberOfLetters(String text) {
    List<String> output = [];
    for (int i = 0; i < text.length; i++) {
      if (output.contains(text[i])) {
        continue;
      }
      int count = 0;
      for (int j = i; j < text.length; j++) {
        if (text[i] == text[j]) {
          count++;
        }
      }
      output.add(count.toString());
      output.add(text[i]);
    }
    return output.join('');
  }

  
}
