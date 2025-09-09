import 'package:data_structure/tree/binary_tree/node.dart';

void levelOrderTraversal(Node? root) {
  if (root == null) {
    return;
  }
  List<Node?> queue = [root];

  while (queue.isNotEmpty) {
    Node? data = queue.removeAt(0);
    print(data!.data);
    if (data.left != null) {
      queue.add(data.left!);
    }
    if (data.right != null) {
      queue.add(data.right!);
    }
  }
}
