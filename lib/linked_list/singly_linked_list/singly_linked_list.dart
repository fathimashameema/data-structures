import 'node.dart';

class SingleLinked {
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

  void display() {
    if (head == null) {
      print('linked list is empty');
    } else {
      Node? temp = head;
      while (temp != null) {
        print(temp.data);

        temp = temp.next;
      }
    }
  }

  void deleteNode(int data) {
    Node? temp = head, prev;

    if (temp != null && temp.data == data) {
      head = temp.next;

      return;
    }
    while (temp != null && temp.data != data) {
      prev = temp;
      temp = prev.next;
    }

    if (temp == null) {
      return;
    }
    if (tail!.data == data) {
      tail = prev;
      tail!.next = null;
      return;
    }
    prev!.next = temp.next;
  }

  void insertMiddle(int data, int before) {
    Node insertNode = Node(data);
    Node? temp = head;

    while (temp != null && temp.data != before) {
      temp = temp.next;
    }

    if (temp == null) {
      return;
    }

    if (tail!.data == before) {
      tail!.next = insertNode;
      tail = insertNode;
      return;
    }
    Node? after = temp.next;
    temp.next = insertNode;
    insertNode.next = after;
  }
}

// class Node {
//   int? data;
//   Node? next;

//   Node(this.data);
// }
