String reverseName(String name, int first, int last) {
  if (first> last) {
    return '';
  }
  return name[last] + reverseName(name, first, last - 1);
}
