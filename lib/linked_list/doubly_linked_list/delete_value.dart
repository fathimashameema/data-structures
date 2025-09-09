import 'package:data_structure/linked_list/doubly_linked_list/node.dart';

class DeleteValueDoubly {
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

  void deleteNode(int value) {
    Node? temp = head;

    if (temp!.data == value) {
      head = temp.next;
      return;
    }
    while (temp != null && temp.data != value) {
      temp = temp.next;
    }
    if (temp == null) {
      print('no match found');
      return;
    }
    if (tail!.data == value) {
      tail = tail!.prev;
    }
    temp.prev!.next = temp.next;
    return;
  }

  void display() {
    Node? temp = head;

    while (temp != null) {
      print(temp.data);
      temp = temp.next;
    }
  }
}
