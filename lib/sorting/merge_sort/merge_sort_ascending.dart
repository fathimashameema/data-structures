
void mergeSortAscending(List<int> nums, int low, int high) {
  if (low >= high) {
    return;
  }
  int mid = (low + high) ~/ 2;
  mergeSortAscending(nums, low, mid);
  mergeSortAscending(nums, mid + 1, high);
  merge(nums, low, high, mid);
}

void merge(List<int> arr, int low, int high, int mid) {
  List<int> sorted = [];
  int left = low;
  int right = mid + 1;

  while (left <= mid && right <= high) {
    if (arr[left] <= arr[right]) {
      sorted.add(arr[left]);
      left++;
    } else {
      sorted.add(arr[right]);
      right++;
    }
  }
  while (left <= mid) {
    sorted.add(arr[left]);
    left++;
  }
  while (right <= high) {
    sorted.add(arr[right]);
    right++;
  }

  for (int i = low; i <= high; i++) {
    arr[i] = sorted[i - low];
  }
}

