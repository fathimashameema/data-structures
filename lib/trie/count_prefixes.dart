class TrieNode {
  Map<String, TrieNode> children = {};
  int endsWith = 0;
  int countPrefixes = 0;
}

class CountPrefixes {
  TrieNode root = TrieNode();
  void insert(String word) {
    TrieNode? current = root;
    for (int i = 0; i < word.length; i++) {
      if (!current!.children.containsKey(word[i])) { 
        current.children[word[i]] = TrieNode();
      }
      current = current.children[word[i]];
      current!.countPrefixes = current.countPrefixes + 1;
    }
    current!.endsWith = current.endsWith + 1;
  }

  int countCommonWords(String word) {
    TrieNode? current = root;
    for (int i = 0; i < word.length; i++) {
      if (current!.children.containsKey(word[i])) {
        current = current.children[word[i]];
      } else {
        return 0;
      }
    }
    return current!.endsWith;
  }

  int countCommonPrefixes(String word) {
    TrieNode? current = root;
    for (int i = 0; i < word.length; i++) {
      if (current!.children.containsKey(word[i])) {
        current = current.children[word[i]];
      } else {
        return 0;
      }
    }
    return current!.countPrefixes;
  }

  void delete(String word) {
    TrieNode? current = root;
    for (int i = 0; i < word.length; i++) {
      if (current!.children.containsKey(word[i])) {
        current = current.children[word[i]];
        current!.countPrefixes = current.countPrefixes - 1;
      } else {
        print('word doesnt exist');
        return;
      }
    }
    current!.endsWith = current.endsWith - 1;
  }
}
