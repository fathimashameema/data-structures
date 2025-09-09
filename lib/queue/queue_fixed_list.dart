class QueueFixedList {
  int front = -1;
  int rear = -1;
  int size = 10;
  int currentSize = 0;
  List<int> queue = List.filled(10, 0);

  void enqueue(int data) {
    if (currentSize == size) {
      print('queue is full');
      return;
    }
    if (front == -1) {
      front = front + 1;
    }
    rear = (rear + 1) % size;
    queue[rear] = data;
    currentSize++;
  }

  int? dequeue() {
    if (currentSize <= 0) {
      print('queue empty');
      return null;
    }
    int deleted = queue[front];
    if (currentSize == 1) {
      front = -1;
      rear = -1;
    }
    front = front + 1;
    return deleted;
  }

  int? peek() {
    if (currentSize <= 0) {
      print('queue empty');
      return null;
    }
    return queue[front];
  }

  int? sizeOf() {
    if (currentSize <= 0) {
      print('queue empty');
      return null;
    }
    return currentSize;
  }
}
