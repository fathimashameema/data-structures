import 'node.dart';

class DeleteMidPrev {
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

  void deletePrevMid() {
    Node? temp = head;
    Node? mid = head;
    Node? prev;
    Node? prevMid;

    while (temp != null && temp.next != null) {
      prevMid = prev;
      prev = mid;
      mid = mid!.next;
      temp = temp.next!.next;
    }
    prevMid!.next = mid;
  }
}
