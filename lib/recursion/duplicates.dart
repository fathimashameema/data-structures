List<int> duplicates(
    List<int> list, int index, List<int> result, List<int> seen) {
  if (index == list.length) {
    return result;
  }

  if (seen.contains(list[index])) {
    if (!result.contains(list[index])) {
      result.add(list[index]);
    }
  } else {
    seen.add(list[index]);
  }
  return duplicates(list, index + 1, result, seen);
}
