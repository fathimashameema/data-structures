import 'node.dart';

class DeleteValue {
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

  void deleteValue(int value) {
    Node? temp = head;
    Node? prev;
    if (temp != null && temp.data == value) {
      head = head!.next;
      return;
    }
    while (temp != null && temp.data != value) {
      prev = temp;
      temp = temp.next;
    }
    if (temp == null) {
      print('value not found');
      return;
    }
    if (tail!.data == temp.data) {
      prev!.next = temp.next;
      tail = prev;
      return;
    }
    prev!.next = temp.next;
  }

  void display() {
    Node? temp = head;
    while (temp != null) {
      print(temp.data);
      temp = temp.next;
    }
  }
}
