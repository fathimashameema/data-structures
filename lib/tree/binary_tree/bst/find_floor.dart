import 'package:data_structure/tree/binary_tree/node.dart';

class FindFloor {
  Node? root;

  void addNode(int data) {
    Node? current = root;
    if (current == null) {
      root = Node(data);
      return;
    }
    while (true) {
      if (data > current!.data) {
        if (current.right == null) {
          current.right = Node(data);
          return;
        } else {
          current = current.right;
        }
      } else {
        if (current.left == null) {
          current.left = Node(data);
          return;
        } else {
          current = current.left;
        }
      }
    }
  }

  int getFloor(int target) {
    Node? current = root;
    Node? floor = current;
    while (current != null) {
      if (target == current.data) {
        floor = current;
        break;
      }
      if (target < current.data) {
        current = current.left;
      } else {
        floor = current;
        current = current.right;
      }
    }
    return floor!.data;
  }
}
