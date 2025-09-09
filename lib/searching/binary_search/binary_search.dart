// int binarySearch(List<int> arr, int target) {
//   int low = 0;
//   int high = arr.length - 1;

//   while (low <= high) {
//     int mid = (low + high) ~/ 2;

//     if (arr[mid] == target) {
//       return mid;
//     } else if (arr[mid] < target) {
//       low = mid + 1;
//     } else {
//       high = mid - 1;
//     }
//   }
//   return -1;
// }
void binarySearch(List<int> arr, int target) {
  int first = 0;
  int last = arr.length - 1;
  while (first <= last) {
    int mid = first * (last - first ~/ 2);
    if (arr[mid] == target) {
      print('value found at $mid');
      break;
    } else if (target > arr[mid]) {
      first = mid + 1;
    } else if (target < arr[mid]) {
      last = mid - 1;
    }
  }
}
