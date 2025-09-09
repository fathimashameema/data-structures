bool prime(int num, [int divident = 2]) {
  if (num < 2) {
    return false;
  }

  if (divident * divident > num) {
    return true;
  }
  if (num % divident == 0) {
    return false;
  }

  return prime(num, divident + 1);
}
