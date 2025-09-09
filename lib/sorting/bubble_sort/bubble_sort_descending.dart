List<int> bubbleSortDescending(List<int> nums) {
  bool didSwap = false;
  for (int i = nums.length - 1; i >= 1; i--) {
    for (int j = 0; j < i; j++) {
      if (nums[j + 1] > nums[j]) {
        int temp = nums[j + 1];
        nums[j + 1] = nums[j];
        nums[j] = temp;
        didSwap = true;
      }
    }
    if (didSwap == false) {
      break;
    }
  }
  return nums;
}
