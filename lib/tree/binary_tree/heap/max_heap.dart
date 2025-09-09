import 'dart:io';

class MaxHeap {
  List<int> maxHeap = [];
  MaxHeap(List<int> array) {
    buildHeap(array);
  }
  void buildHeap(List<int> array) {
    maxHeap = array;
    for (int i = parent(maxHeap.length - 1); i >= 0; i--) {
      shiftDown(i);
    }
  }

  void shiftDown(int current) {
    int endIdx = maxHeap.length - 1;
    int leftIdx = leftChild(current);
    while (leftIdx <= endIdx) {
      int rightIdx = rightChild(current);
      int shiftIdx;
      if (rightIdx <= endIdx && maxHeap[rightIdx] > maxHeap[leftIdx]) {
        shiftIdx = rightIdx;
      } else {
        shiftIdx = leftIdx;
      }
      if (maxHeap[current] < maxHeap[shiftIdx]) {
        swap(maxHeap, current, shiftIdx);
        current = shiftIdx;
        leftIdx = leftChild(current);
      } else {
        break;
      }
    }
  }

  void shiftUp(int current) {
    int parentIdx = parent(current);
    while (current > 0 && maxHeap[parentIdx] < maxHeap[current]) {
      swap(maxHeap, current, parentIdx);
      current = parentIdx;
      parentIdx = parent(current);
    }
  }

  int peek() {
    if (maxHeap.isEmpty) {
      return -1;
    } else {
      return maxHeap[0];
    }
  }

  void remove() {
    swap(maxHeap, 0, maxHeap.length - 1);
    maxHeap.removeAt(maxHeap.length - 1);
    shiftDown(0);
  }

  void insert(int data) {
    maxHeap.add(data);
    shiftUp(maxHeap.length - 1);
  }

  int parent(int i) {
    return (i - 1) ~/ 2;
  }

  int leftChild(int i) {
    return (2 * i) + 1;
  }

  int rightChild(int i) {
    return (2 * i) + 2;
  }

  void display() {
    for (int i = 0; i < maxHeap.length; i++) {
      stdout.write('${maxHeap[i]} ');
    }
  }

  void swap(List<int> array, int i, int j) {
    int temp = array[i];
    array[i] = array[j];
    array[j] = temp;
  }
}
