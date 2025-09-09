import 'package:data_structure/tree/binary_tree/node.dart';

void inorderTraversel(Node? root) {
  if (root == null) {
    return;
  }
  inorderTraversel(root.left);
  print(root.data);
  inorderTraversel(root.right);
}
