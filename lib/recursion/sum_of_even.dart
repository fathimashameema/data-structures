int sumOfEven(int n) {
  if (n <= 0) {
    return 0;
  } else if (n % 2 != 0) {
    n = n - 1;
    return n + sumOfEven(n - 2);
  } else {
    return n + sumOfEven(n - 2);
  }
}
