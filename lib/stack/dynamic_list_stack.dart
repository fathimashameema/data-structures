class DynamicListStack {
  List<int> stack = [];
  void push(int data) {
    stack.add(data);
  }

  void pop() {
    if (stack.isEmpty) {
      print('stack underflow');
      return;
    }
    stack.removeLast();
  }

  int peek() {
    if (stack.isEmpty) {
      print('stack underflow');
      return -1;
    }
    return stack.last;
  }

  int size() {
    if (stack.isEmpty) {
      return -1;
    }
    return stack.length;
  }
}
