import 'package:data_structure/linked_list/singly_linked_list/node.dart';

class DeleteMidStack {
  Node? top;
  int size = 0;
  bool isEmpty() {
    return top == null;
  }

  void push(int data) {
    Node newNode = Node(data);
    if (top == null) {
      top = newNode;
    } else {
      newNode.next = top;
      top = newNode;
    }
    size++;
  }

  int pop() {
    if (top == null) {
      print('stack underflow');
    }
    int data = top!.data;
    top = top!.next;
    size--;

    return data;
  }
}

void deleteMiddle(DeleteMidStack stack) {
  int count = 0;

  // Helper function to remove middle element
  void removeMiddle(Node? current, int index, int middle) {
    if (current == null || stack.isEmpty()) {
      return;
    }

    // Base case: if the current node is the middle one, skip it
    if (index == middle - 1) {
      stack.top = current.next; // Skip the middle node
      return;
    }

    // Remove the next element recursively
    removeMiddle(current.next, index + 1, middle);

    // Restore the node to the stack after recursion
    if (index != middle - 1) {
      stack.push(current.data);
    }
  }

  // Count the elements in the stack
  Node? temp = stack.top;
  while (temp != null) {
    count++;
    temp = temp.next;
  }

  // If the stack has only one element, remove it directly
  if (count == 1) {
    stack.pop();
    return;
  }

  int middleIndex = (count ~/ 2) + 1; // Middle index (1-based)
  Node? current = stack.top;

  // Call the recursive function
  removeMiddle(current, 0, middleIndex);
}
