import 'node.dart';

class MidValue {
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

  int? getMid() {
    Node? temp = head;
    Node? mid = head;
    while (temp != null && temp.next != null) {
      mid = mid!.next;
      temp = temp.next!.next;
    }
    return mid!.data;
  }
}
