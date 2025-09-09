import 'package:data_structure/linked_list/doubly_linked_list/node.dart';

class ReverseDoubly {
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

   

  void reverse() {
    Node? temp = head;
    Node? prev;

    while (temp != null) {
      prev = temp.prev;
      temp.prev = temp.next;
      temp.next = prev;
      temp = temp.prev;
    }

    if (prev != null) {
      tail = head;
      head = prev.prev;
    }
  }

  void display() {
    Node? temp = head;
    while (temp != null) {
      print(temp.data);
      temp = temp.next;
    }
  }
}
