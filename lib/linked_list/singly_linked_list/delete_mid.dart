import 'node.dart';

class DeleteMid {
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

  void deleteMid() {
    Node? temp = head;
    Node? mid = head;
    Node? prev;

    while (temp != null && temp.next != null) {
      prev = mid;
      mid = mid!.next;
      temp = temp.next!.next;
    }
    prev!.next = mid!.next;
  }

  void display() {
    Node? temp = head;
    while (temp != null) {
      print(temp.data);
      temp = temp.next;
    }
  }
}
