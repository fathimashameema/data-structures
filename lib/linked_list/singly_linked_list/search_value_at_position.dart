import 'node.dart';

class SearchValueAtPosition {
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

  int? findElement(int position) {
    Node? temp = head;
    int count = 0;
    if (position == 0) {
      return temp!.data;
    }
    while (temp != null && count != position) {
      count++;
      temp = temp.next;
    }
    if (temp == null) {
      print('position exceeded');
      return -1;
    }
    return temp.data;
  }
}
