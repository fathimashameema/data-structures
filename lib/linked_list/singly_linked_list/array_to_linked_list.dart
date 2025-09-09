import 'node.dart';

class ArrayToLinkedList {
  Node? head;
  Node? tail;

  void addNode(List<int> values) {
    for (int i = 0; i < values.length; i++) {
      Node newNode = Node(values[i]);
      if (head == null) {
        head = newNode;
      } else {
        tail!.next = newNode;
      }
      tail = newNode;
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
