import 'node.dart';

class RemoveLastInstance {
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
    Node? temp = head;
    while (temp != null) {
      print(temp.data);
      temp = temp.next;
    }
  }

  void removeLastInstance(int value) {
    Node? temp = head;
    Node? prev;
    Node? instance;
    Node? instancePrev;
    while (temp != null) {
      if (temp.data == value) {
        instance = temp;
        instancePrev = prev;
      }
      prev = temp;
      temp = temp.next;
    }
    instancePrev!.next = instance!.next;
    if (instance == tail) {
      tail = instancePrev;
    }
  }
}
