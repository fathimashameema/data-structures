import 'node.dart';

class DeleteBefore {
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

  void deleteBefore(int after) {
    Node? temp = head;
    Node? deleteValue;
    Node? prev;
    if (temp!.data == after) {
      print('no value before this');
      return;
    }
    if (head!.next!.data == after) {
      head = head!.next;
      return;
    }
    while (temp != null && temp.data != after) {
      prev = deleteValue;
      deleteValue = temp;
      temp = temp.next;
    }

    if (temp == null) {
      print('value not found');
      return;
    }
    prev!.next = temp;
  }

  void display() {
    Node? temp = head;
    while (temp != null) {
      print(temp.data);
      temp = temp.next;
    }
  }
}
