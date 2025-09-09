import 'package:data_structure/trie/trie_node.dart';

class Trie {
  TrieNode? root;

  Trie() {
    //when creating an object for the trie class , the root get created . the root won't have any value in it.

    // ignore: unused_local_variable
    root = TrieNode();
  }

  //insert a word to the trie.

  void insert(String word) {
    TrieNode? node = root;
    for (int i = 0; i < word.length; i++) {
      if (!node!.containsKey(word[i])) {
        node.addNode(word[i], TrieNode());
      }
      node = node.getNext(word[i]);
    }
    //to set end of the word as true after adding all of the chars.
    node!.setEnd();
  }

  //search if a whole word exist in a trie not a prefix.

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
  

  //check if any prefix does exist in a trie.
  //doesnt have to be the word end.
  bool startsWith(String prefix) {
    TrieNode? current = root;
    for (int i = 0; i < prefix.length; i++) {
      if (!current!.containsKey(prefix[i])) {
        return false;
      }
      current = current.getNext(prefix[i]);
    }
    return true;
  }

}

