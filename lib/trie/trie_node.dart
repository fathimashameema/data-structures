class TrieNode {
  List<TrieNode?> nodes = List.filled(26, null);
  bool stringEnd = false;

  //maintain function for everything to keep industry standard.

  //to check if a char exist in a trie.
  bool containsKey(String char) {
    int index = char.codeUnitAt(0) - 'a'.codeUnitAt(0);
    return nodes[index] != null;
  }

  //to add a node to the trie at a position
  void addNode(String char, TrieNode node) {
    nodes[char.codeUnitAt(0) - 'a'.codeUnitAt(0)] = node;
  }

  //to get the next position
  //move to the next position
  TrieNode? getNext(String char) {
    return nodes[char.codeUnitAt(0) - 'a'.codeUnitAt(0)];
  }

  //after inserting all of the chars in a word, set bool as word end.
  void setEnd() {
    stringEnd = true;
  }

  //check if a char is the word end
  bool isEnd() {
    return stringEnd;
  }
}
