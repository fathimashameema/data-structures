import 'package:data_structure/queue/queue_linked_list.dart';

class StackUsingQueue {
  QueueLinkedList queueLinkedList = QueueLinkedList();
  void push(int data) {
    queueLinkedList.enqueueData(data);
    int size = queueLinkedList.size;
    for (int i = 1; i < size; i++) {
      queueLinkedList.enqueueData(queueLinkedList.dequeueData());
    }
  }

  int pop() {
    if (queueLinkedList.isEmpty()) {
      print('empty');
      return -1;
    }
    return queueLinkedList.dequeueData();
  }

  int peek() {
    if (queueLinkedList.isEmpty()) {
      print('empty');
      return -1;
    }
    return queueLinkedList.peek();
  }
}
