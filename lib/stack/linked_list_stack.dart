import 'dart:io';

import 'package:data_structure/linked_list/singly_linked_list/node.dart';

class LinkedListStack {
  Node? top;
  int size = 0;
  void display() {
    Node? current = top;
    if (current == null) {
      print('no data in the stack ');
    }
    while (current != null) {
      stdout.write('${current.data} ');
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

  int peek() {
    if (top == null) {
      print('stack underflow');
    }
    return top!.data;
  }

  bool isEmpty() {
    return top == null;
  }
}
