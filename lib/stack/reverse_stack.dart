import 'package:data_structure/linked_list/singly_linked_list/node.dart';

class ReverseStack {
  Node? top;
  int size = 0;
  void display() {
    Node? current = top;
    if (current == null) {
      print('no data in the stack ');
    }
    while (current != null) {
      print(current.data);
      current = current.next;
    }
  }

  void pushData(int data) {
    Node newNode = Node(data);
    if (top == null) {
      top = newNode;
    } else {
      newNode.next = top;
      top = newNode;
    }
    size++;
  }

  int popData() {
    if (top == null) {
      print('stack underflow');
    }
    int data = top!.data;
    top = top!.next;
    size--;

    return data;
  }

  void reverse() {
    Node? temp = top;
    Node? next;
    Node? prev;
    while (temp != null) {
      next = temp.next;
      temp.next = prev;
      prev = temp;
      temp = next;
    }
    top = prev;
  }
}
