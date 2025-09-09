import 'package:data_structure/linked_list/doubly_linked_list/node.dart';

class DPrepend {
  Node? head;
  Node? tail;

  void prepend(int data) {
    Node newNode = Node(data);
    if (head == null) {
      head = newNode;
      tail = newNode;
    } else {
      head!.prev = newNode;
      newNode.next = head;
    }
    head = newNode;
  }

  void display() {
    Node? temp = head;
    while (temp != null) {
      print(temp.data);
      temp = temp.next;
    }
  }
}
