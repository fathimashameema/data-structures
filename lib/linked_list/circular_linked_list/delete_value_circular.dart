import 'package:data_structure/linked_list/singly_linked_list/node.dart';

class DeleteValueCircular {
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
    tail!.next = head;
  }

  deleteValue(int value) {
    Node? temp = head;
    Node? prev;

    if (temp!.data == value) {
      head = temp.next;
      tail!.next = temp.next;
      return;
    }
    do {
      prev = temp;
      temp = temp!.next;
    } while (temp != head && temp!.data != value);
    if (temp == null) {
      print('value not found');
      return;
    }
    if (tail!.data == value) {
      prev!.next = temp.next;
      tail = temp.next;
    }
    prev!.next = temp.next;
  }

  void display() {
    Node? temp = head;
    do {
      print(temp!.data);
      temp = temp.next;
    } while (temp != head);
  }
}
