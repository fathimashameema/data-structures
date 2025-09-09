import 'dart:io';

class PriorityQueueHeap {
  List<HeapNode> priorityQueue = [];

  void addValue(int value, int priority) {
    HeapNode newNode = HeapNode(value, priority);
    priorityQueue.add(newNode);
    // buildHeap(priorityQueue);
    shiftUp(priorityQueue.length - 1);
  }

  // void buildHeap(List<HeapNode> array) {
  //   // maxHeap = array;
  //   for (int i = parent(priorityQueue.length - 1); i >= 0; i--) {
  //     shiftDown(i);
  //   }
  // }

  void shiftDown(int current) {
    int endIdx = priorityQueue.length - 1;
    int leftIdx = leftChild(current);
    while (leftIdx <= endIdx) { 
      int rightIdx = rightChild(current);
      int shiftIdx;
      if (rightIdx <= endIdx &&
          priorityQueue[rightIdx].priority < priorityQueue[leftIdx].priority) {
        shiftIdx = rightIdx;
      } else {
        shiftIdx = leftIdx;
      }
      if (priorityQueue[current].priority > priorityQueue[shiftIdx].priority) {
        swap(priorityQueue, current, shiftIdx);
        current = shiftIdx;
        leftIdx = leftChild(current);
      } else {
        break;
      }
    }
  }

  void shiftUp(int current) {
    int parentIdx = parent(current);
    while (current > 0 &&
        priorityQueue[parentIdx].priority > priorityQueue[current].priority) {
      swap(priorityQueue, current, parentIdx);
      current = parentIdx;
      parentIdx = parent(current);
    }
  }

  int remove() {
    if (priorityQueue.isNotEmpty) {
      HeapNode data = priorityQueue[0];
      swap(priorityQueue, 0, priorityQueue.length - 1);
      priorityQueue.removeAt(priorityQueue.length - 1);
      shiftDown(0);

      return data.data;
    } else {
      return -1;
    }
  }

  int peek() {
    if (priorityQueue.isEmpty) {
      return -1;
    } else {
      return priorityQueue[0].data;
    }
  }

  void display() {
    for (int i = 0; i < priorityQueue.length; i++) {
      stdout.write('${priorityQueue[i].data} ');
    }
  }

  int parent(int i) {
    return (i - 1) ~/ 2;
  }

  int leftChild(int i) {
    return 2 * i + 1;
  }

  int rightChild(int i) {
    return 2 * i + 2;
  }

  void swap(List<HeapNode> array, int i, int j) {
    HeapNode temp = array[i];
    array[i] = array[j];
    array[j] = temp;
  }
}

class HeapNode {
  int data;
  int priority;

  HeapNode(this.data, this.priority);
}

class PriorityQueue {
  PriorityQueueHeap priorityQueueHeap = PriorityQueueHeap();
  void enqueue(int data, int priority) {
    priorityQueueHeap.addValue(data, priority);
  }

  int dequeue() {
    return priorityQueueHeap.remove();
  }

  int peek() {
    return priorityQueueHeap.peek();
  }

  void display() {
    priorityQueueHeap.display();
  }
}
