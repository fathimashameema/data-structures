import 'node.dart';

class DeletePosition {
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

  void deletePosition(int position) {
    Node? temp = head;
    int count = 0;
    Node? prev;

    if (temp == null) {
      print('list is empty');
      return;
    }
    if (position == 0) {
      head = temp.next;
      return;
    }
    while (temp != null && count != position) {
      prev = temp;
      count++;
      temp = temp.next;
    }

    if (temp == null) {
      print('position not found');
      return;
    }

    if (tail!.data == temp.data) {
      prev!.next = temp.next;
      tail = prev;
      return;
    }
    prev!.next = temp.next;
  }

  void display() {
    Node? temp = head;
    while (temp != null) {
      print(temp.data);
      temp = temp.next;
    }
  }
}
