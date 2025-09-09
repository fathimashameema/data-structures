import 'node.dart';

class Rev {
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

  void reverse() {
    Node? temp = head;
    Node? prev;
    while (temp != null) {
      Node? next = temp.next;
      temp.next = prev;

      prev = temp;
      temp = next;
    }
    tail = head;
    head = prev;
  }

  void display() {
    Node? temp = head;
    while (temp != null) {
      print(temp.data);
      temp = temp.next;
    }
  }
}
