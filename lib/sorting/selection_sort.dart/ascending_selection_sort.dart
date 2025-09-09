List<int> ascendingSelectionSort(List<int> nums) {
  for (int i = 0; i < nums.length; i++) {
    int mini = i;
    for (int j = i; j < nums.length; j++) {
      if (nums[j] < nums[mini]) {
        mini = j;
      }
    }
    int temp = nums[i];
    nums[i] = nums[mini];
    nums[mini] = temp;
  }
  return nums;
}
