import 'package:data_structure/linked_list/doubly_linked_list/node.dart';

class RemoveDupDoubly {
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

  void removeDup() {
    Node? temp = head;
    Set<int?> seen = {};
    while (temp != null) {
      if (seen.contains(temp.data)) {
        temp.prev!.next = temp.next;
        if (temp.next != null) {
          temp.next!.prev = temp.prev;
        }
      } else {
        seen.add(temp.data);
      }
      temp = temp.next;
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
