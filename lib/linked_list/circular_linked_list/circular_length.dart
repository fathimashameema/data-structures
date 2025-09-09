import 'package:data_structure/linked_list/singly_linked_list/node.dart';

class CircularLength {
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

  int findLength() {
    Node? temp = head;
    int count = 0;
    do {
      count++;
      temp = temp!.next;
    } while (temp != head);
    return count;
  }
}
