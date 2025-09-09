import 'node.dart';

class MaxValue {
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

  int? maxValue() {
    Node? temp = head;
    int? maxValue = 0;
    while (temp != null) {
      if (temp.data > maxValue!) {
        maxValue = temp.data;
      }
      temp = temp.next;
    }
    return maxValue;
  }
}
