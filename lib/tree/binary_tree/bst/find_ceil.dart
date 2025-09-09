import 'package:data_structure/tree/binary_tree/node.dart';

class FindCeil {
  Node? root;
  void addNode(int data) {
    Node? current = root;
    if (root == null) {
      root = Node(data);
      return;
    }
    while (true) {
      if (data < current!.data) {
        if (current.left == null) {
          current.left = Node(data);
          return;
        } else {
          current = current.left;
        }
      } else {
        if (current.right == null) {
          current.right = Node(data);
          return;
        } else {
          current = current.right;
        }
      }
    }
  }

  int getCeil(int target) {
    Node? current = root;
    Node? ceil = current;

    while (current != null) {
      if (current.data == target) {
        ceil = current;
      }
      if (target > current.data) {
        current = current.right;
      } else {
        ceil = current;
        current = current.left;
      }
    }
    return ceil!.data;
  }

  void display() {
    inorder(root);
  }

  void inorder(Node? current) {
    if (current == null) {
      return;
    }
    inorder(current.left);
    print(current.data);
    inorder(current.right);
  }
}
