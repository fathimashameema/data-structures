void quickSortDescending(List<int> nums, int low, int high) {
  if (low < high) {
    int partition = partitionFunction(nums, low, high);
    quickSortDescending(nums, low, partition - 1);
    quickSortDescending(nums, partition + 1, high);
  }
}

int partitionFunction(List<int> nums, int low, int high) {
  int pivot = nums[low];
  int i = low;
  int j = high;
  while (i < j) {
    while (nums[i] >= pivot && i <= high - 1) {
      i++;
    }
    while (nums[j] <= pivot && j >= low + 1) {
      j--;
    }

    if (i < j) {
      swap(nums, i, j);
    }
  }
  swap(nums, low, j);
  return j;
}

void swap(List<int> arr, int i, int j) {
  int temp = arr[i];
  arr[i] = arr[j];
  arr[j] = temp;
}
