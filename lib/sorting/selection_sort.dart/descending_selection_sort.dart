List<int> descendingSelectionSort(List<int> nums) {
  for (int i = 0; i < nums.length; i++) {
    int max = i;
    for (int j = i; j < nums.length; j++) {
      if (nums[j] > nums[max]) {
        max = j;
      }
    }
    int temp = nums[i];
    nums[i] = nums[max];
    nums[max] = temp;
  }
  return nums;
}
