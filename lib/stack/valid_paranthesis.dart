class Node {
  String data;
  Node? next;

  Node(this.data);
}

class ValidParanthesisStack {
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

  String peek() {
    if (top == null) {
      print('stack underflow');
      return '';
    }
    return top!.data;
  }
}

bool validParanthesisStack(String paranthesis) {
  ValidParanthesisStack stack = ValidParanthesisStack();
  for (int i = 0; i < paranthesis.length; i++) {
    if (paranthesis[i] == '(' ||
        paranthesis[i] == '[' ||
        paranthesis[i] == '{') {
      stack.push(paranthesis[i]);
    } else if ((stack.peek() == '(' && paranthesis[i] == ')') ||
        (stack.peek() == '{' && paranthesis[i] == '}') ||
        (stack.peek() == '[' && paranthesis[i] == ']')) {
      stack.pop();
    } else {
      return false;
    }
  }
  return stack.size == 0;
}
