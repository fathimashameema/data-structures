class FixedArrayStack {
  List<int> stack = List.filled(10, 0);
  int top = -1;

  void push(int data) {
    if (top >= 10) {
      print('stack overflow');
      return;
    }
    top = top + 1;
    stack[top] = data;
  }

  void pop() {
    if (top <= -1) {
      print('stack underflow');
      return;
    }
    
    top = top - 1;
  }

  int peek() {
    if (top <= -1) {
      print('stack underflow');
      return -1;
    }
    return stack[top];
  }

  int size() {
    if (top <= -1) {
      print('stack underflow');
      return -1;
    }
    return top + 1;
  }
}
