bool balancedParanthesis(String paranthesis) {
  String paranthesis1 = paranthesis[0];
  String paranthesis2 = '';
  int count1 = 0;
  int count2 = 0;
  for (int i = 0; i < paranthesis.length; i++) {
    if (paranthesis[i] != paranthesis1) {
      paranthesis2 = paranthesis[i];
    }
    if (paranthesis[i] == paranthesis1) {
      count1++;
    }
    if (paranthesis[i] == paranthesis2) {
      count2++;
    }
  }
  if (count1 == count2) {
    return true;
  }
  return false;
}
