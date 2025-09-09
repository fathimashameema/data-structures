import 'package:data_structure/linked_list/doubly_linked_list/node.dart';

class ReplaceDoubly {
  Node? head;
  Node? tail;

  void addNode(int data) {
    Node newNode = Node(data);
    if (head == null) {
      head = newNode;
    } else {
      tail!.next = newNode;
      newNode.prev = tail;
    }
    tail = newNode;
  }

  void replace(int data, int value) {
    Node? temp = head;
    while (temp != null && temp.data != value) {
      temp = temp.next;
    }
    if (temp == null) {
      print('value not found');
      return;
    }
    temp.data = data;
  }

  void display() {
    Node? temp = head;
    while (temp != null) {
      print(temp.data);
      temp = temp.next;
    }
  }
}
