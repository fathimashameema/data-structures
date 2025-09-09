import 'package:data_structure/linked_list/doubly_linked_list/node.dart';

class InsertAfterDoubly {
  Node? head;
  Node? tail;

  void addNode(int data) {
    Node newNode = Node(data);
    if (head == null) {
      head = newNode;
      tail = newNode;
    } else {
      tail!.next = newNode;
      newNode.prev = tail;
    }
    tail = newNode;
  }

  void insertAfter(int data, int before) {
    Node newNode = Node(data);

    Node? temp = head;

    while (temp != null && temp.data != before) {
      temp = temp.next;
    }
    if (temp == null) {
      print('value not found');
      return;
    }
    if (tail!.data == before) {
      tail!.next = newNode;
      newNode.prev = tail;
      tail = newNode;
      return;
    }
    newNode.next = temp.next;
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
