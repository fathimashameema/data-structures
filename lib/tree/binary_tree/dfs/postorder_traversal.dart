
import 'package:data_structure/tree/binary_tree/node.dart';

void postOrderTraversal(Node? root) {
  if (root == null) {
    return;
  }
  postOrderTraversal(root.left);
  postOrderTraversal(root.right);
  print(root.data);
  
}

