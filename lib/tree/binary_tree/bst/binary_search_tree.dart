import 'package:data_structure/tree/binary_tree/node.dart';

class BinarySearchTree {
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

  bool contains(int data) {
    Node? current = root;

    while (current != null && current.data != data) {
      // if (data < current.data) {
      //   current = current.left;
      // } else {
      //   current = current.right;
      // }
      current = data < current.data ? current.left : current.right;
    }
    if (current == null) {
      return false;
    }

    return true;
  }

  void deleteNode(int data) {
    Node? current = root;
    deleteHelper(data, current, null);
  }

  void deleteHelper(int data, Node? current, Node? parent) {
    while (current != null) {
      if (data < current.data) {
        parent = current;
        current = current.left;
      } else if (data > current.data) {
        parent = current;
        current = current.right;
      } else {
        if (current.left != null && current.right != null) {
          current.data = getMin(current.right);
          deleteHelper(current.data, current.right, current);
        } else {
          if (parent == null) {
            if (current.left == null) {
              root = current.right;
            } else {
              root = current.left;
            }
          } else {
            if (parent.left == current) {
              if (current.right == null) {
                parent.left = current.left;
              } else {
                parent.left = current.right;
              }
            } else {
              if (current.right == null) {
                parent.right = current.left;
              } else {
                parent.right = current.right;
              }
            }
          }
          break;
        }
      }
    }
  }

  int getSmallest() {
    Node? current = root;
    return getMin(current);
  }

  int getLargest() {
    Node? current = root;
    return getMax(current);
  }

  int getMin(Node? current) {
    if (current!.left == null) {
      return current.data;
    } else {
      return getMin(current.left);
    }
  }

  int getMax(Node? current) {
    if (current!.right == null) {
      return current.data;
    } else {
      return getMax(current.right);
    }
  }

  int? secondLargest() {
    Node? current = root;
    Node? secondLargest;

    if (current == null || current.left == null && current.right == null) {
      return null;
    }

    while (current!.right != null) {
      secondLargest = current;
      current = current.right;
    }
    if (current.left != null) {
      return getMax(current.left);
    } else {
      return secondLargest!.data;
    }
  }

  int? secondSmallest() {
    Node? current = root;
    Node? secondSmallest;
    if (current == null || current.left == null && current.right == null) {
      return null;
    }
    while (current!.left != null) {
      secondSmallest = current;
      current = current.left;
    }
    if (current.right != null) {
      return getMin(current.right); 
    } else {
      return secondSmallest!.data;
    }
  }

  bool validateBst() {
    Node? current = root;
    return isBstValid(current);
  }

  bool isBstValid(Node? current, [int? minVal, int? maxVal]) {
    if (current == null) {
      return true;
    }
    if (maxVal != null && current.data >= maxVal ||
        minVal != null && current.data <= minVal) {
      return false;
    }
    return isBstValid(current.left, minVal, current.data) &&
        isBstValid(current.right, current.data, maxVal);
  }

  void display() {
    Node? current = root;
    inOrder(current);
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

  void preOrder(Node? current) {
    if (current == null) {
      return;
    }
    print(current.data);
    preOrder(current.left);
    preOrder(current.right);
  }

  void postOrder(Node? current) {
    if (current == null) {
      return;
    }
    postOrder(current.left);
    postOrder(current.right);
    print(current.data);
  }
}
