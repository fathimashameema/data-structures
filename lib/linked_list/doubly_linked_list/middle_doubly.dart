import 'package:data_structure/linked_list/doubly_linked_list/node.dart';

class MiddleDoubly {
  Node? head;
  Node? tail;

  void addNode(int data) {
    Node newNnode = Node(data);
    if (head == null) {
      head = newNnode;
    } else {
      tail!.next = newNnode;
      newNnode.prev = tail;
    }
    tail = newNnode;
  }

  int? findMiddle() {
    Node? fast = head;
    Node? slow = head;
    while (fast != null && fast.next != null) {
      fast = fast.next!.next;
      slow = slow!.next;
    }
    return slow!.data;
  }
}
