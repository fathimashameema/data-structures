import 'package:data_structure/linked_list/singly_linked_list/node.dart';

class QueueLinkedList {
  Node? front;
  Node? rear;
  int size = 0;

  bool isEmpty() {
    return front == null;
  }

  void display() {
    Node? current = front;
    if (current == null) {
      print('no data in the stack ');
    }
    while (current != null) {
      print('${current.data} ');
      current = current.next;
    }
  }

  void enqueueData(int data) {
    Node newNode = Node(data);
    if (rear == null) {
      rear = front = newNode;
    } else {
      rear!.next = newNode;
      rear = newNode;
    }
    size++;
  }

  int dequeueData() {
    if (front == null) {
      print('queue is empty');
    }
    int data = front!.data;
    front = front!.next;

    if (front == null) {
      rear = null;
    }
    size--;
    return data;
  }

  int peek() {
    if (front == null) {
      print('queue is empty');
    }
    return front!.data;
  }
}
