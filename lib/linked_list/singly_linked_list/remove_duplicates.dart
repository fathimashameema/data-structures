import 'node.dart';

class RemoveDuplicates {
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

  // void removeDuplicates() {
  //   Node? currentNode = head;
  //   // Node? nextNode = currentNode!.next;
  //   // while (currentNode != null) {
  //   //   while (nextNode != null && currentNode.data == nextNode.data) {
  //   //     nextNode = nextNode.next;
  //   //   }
  //   //   currentNode.next = nextNode;
  //   //   if (nextNode == tail) {
  //   //     tail = currentNode;
  //   //   }
  //   //   currentNode = currentNode.next;
  //   // }
  //   while (currentNode != null) {
  //     Node? nextNode = currentNode.next;

  //     if (currentNode.data == nextNode!.data) {
  //       nextNode = nextNode.next;
  //     } else {
  //       currentNode = nextNode;
  //       nextNode = nextNode.next;
  //     }
  //     currentNode.next = nextNode;
  //     currentNode = currentNode.next;
  //   }
  // }

  void removeDuplicates() {
    Node? currentNode = head;
    while (currentNode != null && currentNode.next != null) {
      Node? nextNode = currentNode.next;

      if (currentNode.data == nextNode!.data) {
        currentNode.next = nextNode.next;
      }
      currentNode = currentNode.next;
    }
  }

  void display() {
    if (head == null) {
      print('linked list is empty');
    } else {
      Node? temp = head;
      while (temp != null) {
        print(temp.data);
        temp = temp.next;
      }
    }
  }
}
