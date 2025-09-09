import 'package:data_structure/tree/binary_tree/node.dart';

class FindClosest {
  Node? root;

  void addNode(int data) {
    Node? current = root;
    if (current == null) {
      root = Node(data);
      return;
    }

    while (true) {
      if (data < current!.data) {
        if (current.left == null) {
          current.left = Node(data);
          break;
        } else {
          current = current.left;
        }
      } else {
        if (current.right == null) {
          current.right = Node(data);
          break;
        } else {
          current = current.right;
        }
      }
    }
  }

  int getClosest(int target) {
    Node? current = root;
    Node? closest = current;
    while (current != null) {
      if ((current.data - target).abs() < (closest!.data - target).abs()) {
        closest = current;
      }
      if (target < current.data) {
        current = current.left;
      } else if (target > current.data) {
        current = current.right;
      } else {
        break;
      }
    }
    return closest!.data;
  }

  void display() {
    inOrder(root);
  }

  void inOrder(Node? current) {
    // Node? current = root;
    if (current == null) {
      return;
    }
    inOrder(current.left);
    print(current.data);
    inOrder(current.right);
  }
}
