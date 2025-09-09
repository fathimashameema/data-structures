class QueueDynamicList {
  List<int> queue = [];
  void enqueue(int data) {
    queue.add(data);
  }

  int? dequeue() {
    if (queue.isEmpty) {
      print('queue is empty');
      return null;
    }
    int removed = queue.removeAt(0);
    return removed;
  }

  int? peek() {
    if (queue.isEmpty) {
      print('queue is empty');
      return null;
    }
    return queue.first;
  }

  int? size() {
    if (queue.isEmpty) {
      print('queue is empty');
      return null;
    }
    return queue.length;
  }
}
