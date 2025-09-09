import 'node.dart';

class PalindromeList {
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

  bool isPalindrome() {
    Node? temp = head;
    Node? mid = head;
    Node? prev;
    while (temp != null && temp.next != null) {
      temp = temp.next!.next;
      mid = mid!.next;
    }
    Node? afterMid = mid;
    while (afterMid != null) {
      Node? next = afterMid.next;
      afterMid.next = prev;
      prev = afterMid;
      afterMid = next;
    }
    Node? temp2 = head;
    while (prev != null && temp2!.data == prev.data) {
      temp2 = temp2.next;
      prev = prev.next;
    }
    if (prev == null) {
      return true;
    } else {
      return false;
    }
  }
}
