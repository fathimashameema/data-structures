import 'package:data_structure/linked_list/singly_linked_list/node.dart';

class ReverseCircular {
  Node? head;
  Node? tail;

  void addNode(int data) {
    Node newNode = Node(data);
    if (head == null) {
      head = newNode;
    } else {
      tail!.next = newNode;
    }
    tail = newNode;
    tail!.next = head;
  }

  void reverse() {
    Node? temp = head;
    Node? prev;
    do {
      Node? next = temp!.next;
      temp.next = prev;
      prev = temp;
      temp = next;
    } while (temp != head);
    tail = head;
    head = prev;
    tail!.next = prev;
  }

  void display() {
    Node? temp = head;
    do {
      print(temp!.data);
      temp = temp.next;
    } while (temp != head);
  }
}
