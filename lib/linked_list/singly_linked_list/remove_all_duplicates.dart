import 'node.dart';

class RemoveAllDuplicates {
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
  }

  void display() {
    Node? temp = head;
    while (temp != null) {
      print(temp.data);
      temp = temp.next;
    }
  }

  void removeAllDup() {
    Node? current = head;
    Node? prev;
    Set<int?> seen = {};

    while (current != null) {
      if (seen.contains(current.data)) {
        prev!.next = current.next;
      } else {
        seen.add(current.data);
        prev = current;
      }

      current = current.next;
    }
  }
}
