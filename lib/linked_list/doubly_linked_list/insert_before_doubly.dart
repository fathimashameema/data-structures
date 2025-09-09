import 'package:data_structure/linked_list/doubly_linked_list/node.dart';

class InsertBeforeDoubly {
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

  void insertBefore(int data, int after) {
    Node newNode = Node(data);
    Node? temp = head;
    if (temp!.data == after) {
      newNode.next = temp;
      temp.prev = newNode;
      head = newNode;
    }
    while (temp != null && temp.data != after) {
      temp = temp.next;
    }
    if (temp == null) {
      print('no value found');
      return;
    }
    temp.prev!.next = newNode;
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
