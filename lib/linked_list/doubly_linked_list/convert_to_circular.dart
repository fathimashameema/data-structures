import 'package:data_structure/linked_list/doubly_linked_list/node.dart';

class ConvertToCircular {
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

  void convert() {
    tail!.next = head;
    head!.prev = tail;
  }

  void display() {
    Node? temp = head;
    do {
      print(temp!.data);
      temp = temp.next;
    } while (temp != head);
  }
}
