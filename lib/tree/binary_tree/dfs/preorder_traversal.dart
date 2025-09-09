import 'package:data_structure/tree/binary_tree/node.dart';

void preOrderTraversal(Node? root) {
  if (root == null) {
    return;
  }
  print(root.data);
  preOrderTraversal(root.left);
  preOrderTraversal(root.right);
}


