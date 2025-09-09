import 'node.dart';

class DeleteAfter {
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

  void deleteAfter(int before) {
    Node? temp = head;
    while (temp != null && temp.data != before) {
      temp = temp.next;
    }
    if (temp == null) {
      print('no value found');
      return;
    }
    if (temp.next == tail) {
      temp.next = tail!.next;
      temp = tail;
      return;
    }
    if (temp.data == tail!.data) {
      print('no next value after this');
      return;
    }
    temp.next = temp.next!.next;
  }

  void display() {
    Node? temp = head;
    while (temp != null) {
      print(temp.data);
      temp = temp.next;
    }
  }
}
