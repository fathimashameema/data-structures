List<int> list1 = [1, 3, 5, 7, 9];
int target = 15;
//input:list1,target
//output:true/false
//less complex search operation

// bool isValueExist(List<int> array, int target) {
//   int start = 0;
//   int end = array.length;
//   int mid = (start + end) ~/ 2;
//   print(mid);
//   if (array[mid] == target) {
//     return true;
//   }
//   while (array[mid] != target) {
//     if (target > array[mid]) {
//       start = mid + 1;
//     } else {
//       end = mid - 1;
//     }
//   }
//   return false;
// }

int arraySumrecursion(List<int> array, int index) {
  int sum = 0;
  if (index >= array.length) {
    return 0;
  }

  return sum + arraySumrecursion(array, index + 1);
}
