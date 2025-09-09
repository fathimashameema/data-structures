import 'node.dart';

class InsertBefore {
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

  void insertBefore(int data, int after) {
    Node newNode = Node(data);
    Node? temp = head;
    Node? prev;
    while (temp != null && temp.data != after) {
      prev = temp;
      temp = temp.next;
    }
    prev!.next = newNode;
    newNode.next = temp;
  }

  void display() {
    Node? temp = head;
    while (temp != null) {
      print(temp.data);
      temp = temp.next;
    }
  }
}
