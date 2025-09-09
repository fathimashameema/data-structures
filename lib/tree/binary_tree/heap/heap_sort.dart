//ascending order sorting . 
//using max heap

void heapSort(List<int> array) {
  buildHeap(array);
  for (int i = array.length - 1; i >= 0; i--) {
    swap(array, 0, i);
    heapify(0, array, i);
  }
}

void buildHeap(List<int> array) {
  for (int i = parent(array.length - 1); i >= 0; i--) {
    heapify(i, array, array.length);
  }
}

void heapify(int current, List<int> array, int endIdx) {
  int leftIdx = leftChild(current);
  while (leftIdx < endIdx) {
    int rightIdx = rightChild(current);
    int shiftIdx;
    if (rightIdx < endIdx && array[rightIdx] > array[leftIdx]) {
      shiftIdx = rightIdx;
    } else {
      shiftIdx = leftIdx;
    }
    if (array[current] < array[shiftIdx]) {
      swap(array, current, shiftIdx);
      current = shiftIdx;
      leftIdx = leftChild(current);
    } else {
      break;
    }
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

void swap(List<int> array, int i, int j) {
  int temp = array[i];
  array[i] = array[j];
  array[j] = temp;
}
