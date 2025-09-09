import 'package:data_structure/trie/trie_node.dart';

class SuffixTrie {
  TrieNode? root = TrieNode();

  SuffixTrie(String word) {
    insertSuffixes(word);
  }

  void insertSuffixes(String word) {
    for (int i = 0; i < word.length; i++) {
      getSuffixes(i, word);
    }
  }

  void getSuffixes(int index, String word) {
    TrieNode? current = root;
    for (int i = index; i < word.length; i++) {
      if (!current!.containsKey(word[i])) {
        current.addNode(word[i], TrieNode());
      }
      current = current.getNext(word[i]);
    }
    current!.setEnd();
  }

  bool search(String word) {
    TrieNode? current = root;
    for (int i = 0; i < word.length; i++) {
      if (!current!.containsKey(word[i])) {
        return false;
      }
      current = current.getNext(word[i]);
    }
    if (current!.isEnd()) {
      return true;
    }
    return false;
  }
}
