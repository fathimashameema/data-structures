import 'node.dart';

class InsertAfter {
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

  void inserAfter(int data, int before) {
    Node newNode = Node(data);
    Node? temp = head;

    while (temp != null && temp.data != before) {
      temp = temp.next;
    }
    newNode.next = temp!.next;
    temp.next = newNode;
  }

  void display() {
    Node? temp = head;
    while (temp != null) {
      print(temp.data);
      temp = temp.next;
    }
  }
}
