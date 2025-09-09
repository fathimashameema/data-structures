class Node {
  String data;
  Node? next;

  Node(this.data);
}

class ReverseStringStack {
  Node? top;
  int size = 0;

  void push(String char) {
    Node newNode = Node(char);
    if (top == null) {
      top = newNode;
    } else {
      newNode.next = top;
      top = newNode;
    }
    size++;
  }

  String pop() {
    if (top == null) {
      print('stack underflow');
      return '';
    }
    String char = top!.data;
    top = top!.next;
    size--;

    return char;
  }
}

String reverseStringStack(String word) {
  ReverseStringStack stack = ReverseStringStack();
  String reversed = '';
  for (int i = 0; i < word.length; i++) {
    stack.push(word[i]);
  }
  for (int i = 0; i < word.length; i++) {
    reversed = reversed + stack.pop();
  }
  return reversed;
}
