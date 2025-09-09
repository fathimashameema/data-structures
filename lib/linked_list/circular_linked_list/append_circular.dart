import 'package:data_structure/linked_list/singly_linked_list/node.dart';

class AppendCircular {
  Node? head;
  Node? tail;

  void append(int data) {
    Node newNode = Node(data);
    if (head == null) {
      head = newNode;
        
    } else {
      tail!.next = newNode;
    }
    tail = newNode;
    tail!.next = head;
  }

  void display() {
    Node? temp = head;
    do {
      print(temp!.data);
      temp = temp.next;
    } while (temp != head);
  }
}
