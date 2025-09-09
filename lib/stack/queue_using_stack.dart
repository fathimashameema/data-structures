import 'package:data_structure/stack/linked_list_stack.dart';

class QueueUsingStack {
  LinkedListStack stack1 = LinkedListStack();
  LinkedListStack stack2 = LinkedListStack();

  void enqueue(int data) {
    while (stack1.size != 0) {
      stack2.pushData(stack1.popData());
    }
    stack1.pushData(data);
    while (stack2.size != 0) {
      stack1.pushData(stack2.popData());
    }
  }

  int dequeue() {
    if (stack1.isEmpty()) {
      print('stack underflow');
      return -1;
    }
    return stack1.popData();
  }

  int peek() {
    if (stack1.isEmpty()) {
      print('stack underflow');
      return -1;
    }
    return stack1.peek();
  }
}
