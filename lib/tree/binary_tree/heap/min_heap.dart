import 'dart:io';

class MinHeap {
  List<int> minHeap = [];
  MinHeap(List<int> array) {
    buildHeap(array);
  }

  void buildHeap(List<int> array) {
    minHeap = array;

    for (int i = parent(minHeap.length - 1); i >= 0; i--) {
      shiftDown(i);
    }
  }

  void shiftDown(int currentIdx) {
    int endIdx = minHeap.length - 1;
    int leftIdx = leftChild(currentIdx);
    while (leftIdx <= endIdx) {
      int rightIdx = rightChild(currentIdx);
      int shiftIdx;
      if (rightIdx <= endIdx && minHeap[rightIdx] < minHeap[leftIdx]) {
        shiftIdx = rightIdx;
      } else {
        shiftIdx = leftIdx;
      }
      if (minHeap[currentIdx] > minHeap[shiftIdx]) {
        swap(minHeap, currentIdx, shiftIdx);
        currentIdx = shiftIdx;
        leftIdx = leftChild(currentIdx);
      } else {
        return;
      }
    }
  }

  void shiftUp(int currentIdx) {
    int parentIdx = parent(currentIdx);
    while (currentIdx > 0 && minHeap[parentIdx] > minHeap[currentIdx]) {
      swap(minHeap, currentIdx, parentIdx);
      currentIdx = parentIdx;
      parentIdx = parent(currentIdx);
    }
  }

  int peek() {
    if (minHeap.isEmpty) {
      return -1;
    } else {
      return minHeap[0];
    }
  }

  void remove() {
    swap(minHeap, 0, minHeap.length - 1);
    minHeap.removeAt(minHeap.length - 1);
    shiftDown(0);
  }

  void insert(int value) {
    minHeap.add(value);
    shiftUp(minHeap.length - 1);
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
    for (int i = 0; i < minHeap.length; i++) {
      stdout.write('${minHeap[i]} ');
    }
  }

  void swap(List<int> array, int i, int j) {
    int temp = array[i];
    array[i] = array[j];
    array[j] = temp;
  }
}
