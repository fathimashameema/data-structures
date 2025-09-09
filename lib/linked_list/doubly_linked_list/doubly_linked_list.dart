import 'package:data_structure/linked_list/doubly_linked_list/node.dart';

class DoublyLinkedList {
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

  void display() {
    if (head == null) {
      print('no values added');
    } else {
      Node? temp = head;
      while (temp != null) {
        print(temp.data);
        temp = temp.next;
      }
    }
  }

  void displayReverse() {
    Node? temp = tail;
    while (temp != null) {
      print(temp.data);
      temp = temp.prev;
    }
  }

  void delete(int data) {
    Node? temp = head, prev;
    if (temp != null && temp.data == data) {
      head = temp.next;
      head!.prev = null;
      return;
    } else if (tail!.data == data) {
      tail = tail!.prev;
      tail!.next = null;
      return;
    } else {
      while (temp != null && temp.data != data) {
        prev = temp;
        temp = prev.next;
      }

      if (temp == null) {
        return;
      }
      prev!.next = temp.next;
      temp.next!.prev = prev;
    }
  }

  void insertPrev(int data, int next) {
    Node insertNode = Node(data);
    Node? temp = head;

    while (temp != null && temp.data != next) {
      temp = temp.next;
    }
    if (temp == null) {
      return;
    }
    if (head!.data == next) {
      head!.prev = insertNode;
      insertNode.next = head;
      head = insertNode;
    } else {
      insertNode.prev = temp.prev;
      insertNode.next = temp;
      temp.prev!.next = insertNode;
      temp.prev = insertNode;
    }
  }

  void insertNext(int data, int prev) {
    Node insertNode = Node(data);
    Node? temp = head;

    while (temp != null && temp.data != prev) {
      temp = temp.next;
    }
    if (temp == null) {
      return;
    }
    if (tail!.data == prev) {
      tail!.next = insertNode;
      insertNode.prev = tail;
      tail = insertNode;
    } else {
      insertNode.prev = temp;
      insertNode.next = temp.next;
      temp.next!.prev = insertNode;
      temp.next = insertNode;
    }
  }
}

// class Node {
//   int? data;
//   Node? prev;
//   Node? next;

//   Node(this.data);
// }
