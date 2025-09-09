import 'package:data_structure/array/sample.dart';
import 'package:data_structure/graph/graph.dart';
import 'package:data_structure/tree/binary_tree/bfs/level_order_traversal.dart';
import 'package:data_structure/tree/binary_tree/bst/binary_search_tree.dart';
import 'package:data_structure/tree/binary_tree/bst/find_ceil.dart';
import 'package:data_structure/tree/binary_tree/bst/find_closest.dart';
import 'package:data_structure/tree/binary_tree/bst/find_floor.dart';
import 'package:data_structure/tree/binary_tree/dfs/inorderder_traversal.dart';
import 'package:data_structure/tree/binary_tree/dfs/postorder_traversal.dart';
import 'package:data_structure/tree/binary_tree/dfs/preorder_traversal.dart';
import 'package:data_structure/tree/binary_tree/heap/heap_sort.dart';
import 'package:data_structure/tree/binary_tree/heap/max_heap.dart';
import 'package:data_structure/tree/binary_tree/heap/min_heap.dart';
import 'package:data_structure/tree/binary_tree/heap/priority_queue.dart';
import 'package:data_structure/tree/binary_tree/node.dart';
import 'package:data_structure/hash_map/count_char.dart';
import 'package:data_structure/linked_list/circular_linked_list/circular_length.dart';
import 'package:data_structure/linked_list/circular_linked_list/delete_value_circular.dart';
import 'package:data_structure/linked_list/circular_linked_list/reverse_circular.dart';
import 'package:data_structure/queue/queue_dynamic_list.dart';
import 'package:data_structure/queue/queue_fixed_list.dart';
import 'package:data_structure/queue/queue_linked_list.dart';
import 'package:data_structure/queue/stack_using_queue.dart';
import 'package:data_structure/recursion/recursive_binary_search.dart';
import 'package:data_structure/review/binary_search_string.dart';
import 'package:data_structure/review/reverse_name.dart';
import 'package:data_structure/linked_list/singly_linked_list/palindrome_list.dart';
import 'package:data_structure/sorting/bubble_sort/bubble_sort_ascending.dart';
import 'package:data_structure/sorting/bubble_sort/bubble_sort_descending.dart';
import 'package:data_structure/sorting/bubble_sort/bubble_sort_string.dart';
import 'package:data_structure/sorting/bubble_sort/count_swap.dart';
import 'package:data_structure/sorting/insertion_sort/descending_sort.dart';
import 'package:data_structure/sorting/insertion_sort/insertion_sort_ascending.dart';
import 'package:data_structure/sorting/merge_sort/merge_sort_ascending.dart';
import 'package:data_structure/sorting/quick_sort/quick_sort_ascending.dart';
import 'package:data_structure/sorting/quick_sort/quick_sort_descending.dart';
import 'package:data_structure/sorting/selection_sort.dart/ascending_selection_sort.dart';
import 'package:data_structure/sorting/selection_sort.dart/descending_selection_sort.dart';
import 'package:data_structure/stack/delete_mid_stack.dart';
import 'package:data_structure/stack/dynamic_list_stack.dart';
import 'package:data_structure/stack/fixed_array_stack.dart';
import 'package:data_structure/stack/queue_using_stack.dart';
import 'package:data_structure/stack/reverse_stack.dart';
import 'package:data_structure/trie/count_prefixes.dart';
import 'package:data_structure/trie/suffix_trie.dart';
import 'package:data_structure/trie/trie.dart';
// import 'package:data_structure/stack/reverse_string_stack.dart';
// import 'package:data_structure/stack/valid_paranthesis.dart';

void main(List<String> args) {
  // SingleLinked singleLinkedSample = SingleLinked();
  // singleLinkedSample.display();
  // singleLinkedSample.addNode(10);
  // singleLinkedSample.addNode(20);
  // singleLinkedSample.addNode(40);
  // singleLinkedSample.deleteNode(10);
  // singleLinkedSample.insertMiddle(50, 40);
  // singleLinkedSample.display();

  // DoublyLinkedList doublyLinkedList = DoublyLinkedList();
  // doublyLinkedList.display();

  // doublyLinkedList.addNode(100);
  // doublyLinkedList.addNode(200);
  // // doublyLinkedList.addNode(300);
  // doublyLinkedList.addNode(400);
  // doublyLinkedList.addNode(500);
  // doublyLinkedList.insertPrev(300, 400);
  // doublyLinkedList.insertNext(200, 100);
  // doublyLinkedList.delete(200);
  // doublyLinkedList.display();
  // doublyLinkedList.displayReverse();
  // print('remove duplicates');
  // RemoveDuplicates removeDuplicates = RemoveDuplicates();
  // removeDuplicates.addNode(1);
  // removeDuplicates.addNode(1);
  // removeDuplicates.addNode(2);
  // removeDuplicates.addNode(3);
  // removeDuplicates.addNode(3);
  // removeDuplicates.addNode(4);
  // removeDuplicates.addNode(4);
  // removeDuplicates.addNode(5);
  // removeDuplicates.addNode(6);
  // removeDuplicates.addNode(6);
  // removeDuplicates.removeDuplicates();
  // removeDuplicates.display();
  // print('revers node');
  // ReversLinkedList reversLinkedList = ReversLinkedList();
  // reversLinkedList.addNode(1);
  // reversLinkedList.addNode(2);
  // reversLinkedList.addNode(3);
  // reversLinkedList.addNode(4);
  // reversLinkedList.addNode(5);
  // reversLinkedList.reverse();
  // reversLinkedList.display();
  // print('stack functions');
  // Stack stack = Stack();
  // stack.pushData(10);
  // stack.pushData(20);
  // stack.pushData(30);
  // stack.pushData(40);
  // stack.pushData(50);
  // stack.pushData(60);
  // stack.popData();
  // stack.display();

  // print('\nqueue functions');
  // Queue queue = Queue();
  // queue.enqueueData(5);
  // queue.enqueueData(10);
  // queue.enqueueData(15);
  // queue.enqueueData(20);
  // queue.enqueueData(25);
  // queue.dequeueData();
  // queue.display();

  // print('\nString problems');

  // StringOperations stringOperations = StringOperations();
  // print(stringOperations.changeText('hai', 2));
  // print(stringOperations.numberOfLetters('aaabbc'));
  // palindrome('Malayalam');

  // largestElement([2, 5, 6, 3, 8, 5, 29]);
  // secondLargestElement([234, 586, 143, 47, 324]);
  // reverseArray([1, 2, 3, 4, 5, 6]);

  // print('target found at ${linearSearch([1, 2, 3, 4, 5, 6], 4)}');
  // print('target found at ${binarySearch([1, 2, 3, 4, 5, 6], 3)}');

  // print('factorial of 5 is ${factorial(5)}');
  // print('fibonacci of 2 is ${fibonacci(2)}');
  // print('sum of 10 digits are ${sumOfDigits(10)}');

  // print(pascalToSnake('HeyYou\Annaachie'));
  // print(titleCase('helloo everyone how are you'));
  // print(reverse('hey you'));
  // print(longestWord('this is the longestword'));
  // print(replaceChar('seems', 'e', 'o'));
  // print(concatination('hey', 'you'));
  // sum([2, 4, 6, 8]);
  // binarySearch([1, 2, 3, 4, 5, 6, 7], 4);
  // print(replaceWithZero([10, 20, 30, 40, 50], 40));
  // print(converToSimpleArray([
  //   [1, 2, 3],
  //   [4, 5, 6],
  //   [7, 8, 9]
  // ]));
//   MaxValue maxValue = MaxValue();
//   maxValue.addNode(10);
//   maxValue.addNode(44);
//   maxValue.addNode(65);
//   maxValue.addNode(12);
//   maxValue.addNode(33);
//   maxValue.addNode(54);
// print('max value is ${maxValue.maxValue()}');

  // RemoveAllDuplicates removeAllDuplicates = RemoveAllDuplicates();

  // removeAllDuplicates.addNode(10);
  // removeAllDuplicates.addNode(20);
  // removeAllDuplicates.addNode(20);
  // removeAllDuplicates.addNode(10);
  // removeAllDuplicates.addNode(30);
  // removeAllDuplicates.addNode(20);
  // removeAllDuplicates.removeAllDup();
  // removeAllDuplicates.display();

  // MidValue midValue = MidValue();
  // midValue.addNode(1);
  // midValue.addNode(2);
  // midValue.addNode(3);
  // midValue.addNode(4);
  // midValue.addNode(5);
  // midValue.addNode(6);
  // midValue.addNode(7);
  // print('mid value is ${midValue.getMid()}');

  // DeleteMid deleteMid = DeleteMid();
  // deleteMid.addNode(10);
  // deleteMid.addNode(20);
  // deleteMid.addNode(30);
  // deleteMid.addNode(40);
  // deleteMid.addNode(50);
  // deleteMid.addNode(60);
  // deleteMid.addNode(70);

  // deleteMid.deleteMid();
  // deleteMid.display();

  // DeleteMidPrev deleteMidPrev = DeleteMidPrev();
  // deleteMidPrev.addNode(10);
  // deleteMidPrev.addNode(20);
  // deleteMidPrev.addNode(30);
  // deleteMidPrev.addNode(40);
  // deleteMidPrev.addNode(50);
  // deleteMidPrev.addNode(60);
  // deleteMidPrev.addNode(70);

  // deleteMidPrev.deletePrevMid();
  // deleteMidPrev.display();
  // ArrayToLinkedList arrayToLinkedList = ArrayToLinkedList();
  // arrayToLinkedList.addNode([10, 20, 30, 40, 50]);
  // arrayToLinkedList.display();

  // Append append = Append();
  // append.append(10);
  // append.append(20);
  // append.append(30);
  // append.append(40);
  // append.append(50);
  // append.display();
  // print(reverseAndSort('bdcfa'));
  // print(intersection([5, 2, 6, 8, 3,6,7,4],[1, 5, 2, 5, 7, 3] ));

  // CircularLinkedList circularLinkedList = CircularLinkedList();

  // circularLinkedList.addNode(10);
  // circularLinkedList.addNode(20);
  // circularLinkedList.addNode(30);
  // circularLinkedList.addNode(40);
  // circularLinkedList.addNode(50);
  // circularLinkedList.addNode(60);
  // circularLinkedList.display();

  // print(circularLinkedList.head!.data);
  // print(circularLinkedList.tail!.data);
  // print(circularLinkedList.tail!.next!.data);

  // print(recursiveLinearSearch([34, 63, 76, 25, 65, 23], 20, 0));

  // print(recursiveBinarySearch([1, 3, 5, 7, 9], 0, 4, 1));
  // print(palindromeRecursion('hello', 0, 4));
  // print(prime(15));
  // print(reverse('hey you'));
  // print(arraySum([1, 2, 3, 4, 5], 4, 0));
  // print(removeChar('heye', 'e'));
  // print(removeDuplicates([2, 5, 2, 6, 4, 6, 7]));
  // print(removeDup([2, 4, 2, 6, 4, 8, 3, 5], 0, []));
  // print(duplicates([2, 4, 2, 6, 4, 8, 3, 5], 0, [],[]));
  // RemoveLastInstance removeLastInstance = RemoveLastInstance();

  // removeLastInstance.addNode(10);
  // removeLastInstance.addNode(20);
  // removeLastInstance.addNode(50);
  // removeLastInstance.addNode(10);
  // removeLastInstance.addNode(10);
  // removeLastInstance.addNode(10);
  // removeLastInstance.removeLastInstance(10);
  // removeLastInstance.display();
  // print(removeLastInsatnce([10, 43, 24, 10, 85, 10, 10, 34], 10));
  // print(vowelsAndConsonents('homework'));
  // print(removeWhiteSpace('i am working on string data structure'));
  // print(firstNonRepeatingChar('nothing'));
  // print(duplicateChars('nothing'));
  // print(uniqueChars('happy'));
  // print(anagrams('listen', 'silent'));
  // print(substring('abc'));
  // print(frequencyOfChar('this is frequency of this string'));
  // print(isRotation('something', 'thingsome'));
  // print(uniqueLongest('i am in hub today'));
  // print(balancedParanthesis('{{{}}{}}{}}'));
  // print(paranthesisPalindrome('[[]][['));
  // print(reverseWordsOrder('my name is siyad'));
  // print(lonestPalindromicSubstring('word'));
  // print(stringToInt('1234'));
  // print(firstOccurenceOfSubstring('i am good , are you good', 'good'));
  // print(commonPrefix(['cough', 'coupon', 'coup']));
  // print(toLowerCase('HEY You'));
  // print(toUpperCase('something'));
  // print(pascalToTitle('ThisIsPascalCase'));
  // print(snakeToTitle('helloo_how_are_you'));
  // print(
  //     stringToSentenceCase('today i am very HAppy.because, i was fine today'));
  // print(stringToCamelCase('hey you annaachie'));
  // print(pascalToCamel('PascalToCamel'));
  // print(stringToKebabCase('this is the kebab case'));
  // Prepend prepend = Prepend();
  // prepend.addNode(10);
  // prepend.addNode(20);
  // prepend.addNode(30);
  // prepend.addNode(40);
  // prepend.addNode(50);
  // prepend.display();
  // print('tail ${prepend.tail!.data}');
  // print('head ${prepend.head!.data}');

  // InsertAfter insertAfter = InsertAfter();
  // insertAfter.addNode(5);
  // insertAfter.addNode(10);
  // insertAfter.addNode(15);
  // insertAfter.addNode(20);
  // insertAfter.addNode(30);
  // insertAfter.addNode(35);
  // insertAfter.inserAfter(25, 20);
  // insertAfter.display();

  // InsertBefore insertBefore = InsertBefore();
  // insertBefore.addNode(2);
  // insertBefore.addNode(4);
  // insertBefore.addNode(8);
  // insertBefore.addNode(10);
  // insertBefore.addNode(12);
  // insertBefore.addNode(14);
  // insertBefore.addNode(16);
  // insertBefore.insertBefore(6, 8);
  // insertBefore.display();

  // DeletePosition deletePosition = DeletePosition();
  // deletePosition.addNode(22);
  // deletePosition.addNode(45);
  // deletePosition.addNode(78);
  // deletePosition.addNode(43);
  // deletePosition.addNode(54);
  // deletePosition.addNode(13);
  // deletePosition.addNode(94);

  // deletePosition.deletePosition(3);
  // deletePosition.display();

  // DeleteValue deleteValue = DeleteValue();
  // deleteValue.addNode(34);
  // deleteValue.addNode(53);
  // deleteValue.addNode(23);
  // deleteValue.addNode(55);
  // deleteValue.addNode(67);
  // deleteValue.deleteValue(55);
  // print('head ${deleteValue.head!.data}');
  // print('tail ${deleteValue.tail!.data}');

  // deleteValue.display();

  // DeleteBefore deleteBefore = DeleteBefore();
  // deleteBefore.addNode(43);
  // deleteBefore.addNode(23);
  // deleteBefore.addNode(12);
  // deleteBefore.addNode(65);
  // deleteBefore.addNode(49);
  // deleteBefore.addNode(32);
  // deleteBefore.deleteBefore(23);
  // print('head ${deleteBefore.head!.data}');
  // deleteBefore.display();

  // DeleteAfter deleteAfter = DeleteAfter();
  // deleteAfter.addNode(42);
  // deleteAfter.addNode(52);
  // deleteAfter.addNode(45);
  // deleteAfter.addNode(75);
  // deleteAfter.addNode(34);
  // deleteAfter.addNode(56);

  // deleteAfter.deleteAfter(75);
  // deleteAfter.display();

  // Length length = Length();
  // length.addNode(3);
  // length.addNode(2);
  // length.addNode(6);
  // length.addNode(5);
  // length.addNode(0);
  // length.addNode(8);
  // length.addNode(1);
  // print(length.findLength());

  // SearchValueAtPosition searchValueAtPosition = SearchValueAtPosition();
  // searchValueAtPosition.addNode(23);
  // searchValueAtPosition.addNode(8);
  // searchValueAtPosition.addNode(32);
  // searchValueAtPosition.addNode(43);
  // searchValueAtPosition.addNode(76);
  // searchValueAtPosition.addNode(56);
  // searchValueAtPosition.addNode(37);

  // print(searchValueAtPosition.findElement(2));

  // Rev rev = Rev();
  // rev.addNode(2);
  // rev.addNode(4);
  // rev.addNode(6);
  // rev.addNode(3);
  // rev.addNode(8);
  // rev.addNode(1);
  // rev.reverse();
  // rev.display();

  // print(reverseEachWords('i am afraid to attend the review'));
  // print(sumofOdd(6));
  // print(sumOfEven(5));

  // Traverse traverse = Traverse();
  // traverse.addNode(4);
  // traverse.addNode(6);
  // traverse.addNode(2);
  // traverse.addNode(7);
  // traverse.addNode(3);
  // traverse.addNode(8);
  // traverse.addNode(9);

  // traverse.displayStraight();
  // print('reverse');
  // traverse.displayReverse();

  // DPrepend dPrepend = DPrepend();
  // dPrepend.prepend(3);
  // dPrepend.prepend(5);
  // dPrepend.prepend(6);
  // dPrepend.prepend(2);
  // dPrepend.display();
  // print('head ${dPrepend.head!.data}');
  // print('tail ${dPrepend.tail!.data}');

  // DeleteValueDoubly deleteValueDoubly = DeleteValueDoubly();
  // deleteValueDoubly.addNode(43);
  // deleteValueDoubly.addNode(56);
  // deleteValueDoubly.addNode(23);
  // deleteValueDoubly.addNode(42);
  // deleteValueDoubly.addNode(76);
  // deleteValueDoubly.addNode(13);

  // deleteValueDoubly.deleteNode(10);
  // deleteValueDoubly.display();

  // LengthOfDoubly lengthOfDoubly = LengthOfDoubly();
  // lengthOfDoubly.addNode(4);
  // lengthOfDoubly.addNode(2);
  // lengthOfDoubly.addNode(5);
  // lengthOfDoubly.addNode(1);
  // lengthOfDoubly.addNode(7);
  // print('length ${lengthOfDoubly.length()}');

  // ReverseDoubly reverseDoubly = ReverseDoubly();
  // reverseDoubly.addNode(32);
  // reverseDoubly.addNode(21);
  // reverseDoubly.addNode(54);
  // reverseDoubly.addNode(22);
  // reverseDoubly.addNode(56);
  // reverseDoubly.addNode(65);
  // reverseDoubly.reverse();
  // reverseDoubly.display();
  // print('head ${reverseDoubly.head!.data}');
  // print('tail ${reverseDoubly.tail!.data}');

  // InsertAfterDoubly insertAfterDoubly = InsertAfterDoubly();
  // insertAfterDoubly.addNode(43);
  // insertAfterDoubly.addNode(65);
  // insertAfterDoubly.addNode(23);
  // insertAfterDoubly.addNode(67);
  // insertAfterDoubly.addNode(29);
  // insertAfterDoubly.addNode(10);

  // insertAfterDoubly.insertAfter(50, 23);
  // insertAfterDoubly.display();

  // InsertBeforeDoubly insertBeforeDoubly = InsertBeforeDoubly();
  // insertBeforeDoubly.addNode(1);
  // insertBeforeDoubly.addNode(2);
  // insertBeforeDoubly.addNode(4);
  // insertBeforeDoubly.addNode(5);
  // insertBeforeDoubly.addNode(6);
  // insertBeforeDoubly.addNode(7);
  // insertBeforeDoubly.addNode(9);

  // insertBeforeDoubly.insertBefore(8, 9);
  // insertBeforeDoubly.display();

  // MiddleDoubly middleDoubly = MiddleDoubly();
  // middleDoubly.addNode(10);
  // middleDoubly.addNode(20);
  // middleDoubly.addNode(30);
  // middleDoubly.addNode(40);
  // middleDoubly.addNode(50);
  // // middleDoubly.addNode(60);

  // print(middleDoubly.findMiddle());

  // RemoveDupDoubly removeDupDoubly = RemoveDupDoubly();
  // removeDupDoubly.addNode(3);
  // removeDupDoubly.addNode(4);
  // removeDupDoubly.addNode(6);
  // removeDupDoubly.addNode(5);
  // removeDupDoubly.addNode(4);
  // removeDupDoubly.addNode(3);
  // removeDupDoubly.addNode(6);
  // removeDupDoubly.addNode(3);

  // removeDupDoubly.removeDup();
  // removeDupDoubly.display();

  // ReplaceDoubly replaceDoubly = ReplaceDoubly();
  // replaceDoubly.addNode(45);
  // replaceDoubly.addNode(53);
  // replaceDoubly.addNode(76);
  // replaceDoubly.addNode(32);
  // replaceDoubly.addNode(51);
  // replaceDoubly.addNode(78);
  // replaceDoubly.addNode(14);
  // replaceDoubly.replace(40, 45);
  // replaceDoubly.display();

  // ConvertToCircular convertToCircular = ConvertToCircular();
  // convertToCircular.addNode(1);
  // convertToCircular.addNode(2);
  // convertToCircular.addNode(3);
  // convertToCircular.addNode(4);
  // convertToCircular.addNode(5);
  // convertToCircular.addNode(6);
  // convertToCircular.convert();
  // convertToCircular.display();

  // AppendCircular appendCircular = AppendCircular();
  // appendCircular.append(10);
  // appendCircular.append(20);
  // appendCircular.append(30);
  // appendCircular.append(40);
  // appendCircular.append(50);
  // appendCircular.display();

  // PrependCircular prependCircular = PrependCircular();

  // prependCircular.addNode(5);
  // prependCircular.addNode(4);
  // prependCircular.addNode(3);
  // prependCircular.addNode(2);
  // prependCircular.addNode(1);
  // prependCircular.display();

  // CircularLength circularLength = CircularLength();
  // circularLength.addNode(1);
  // circularLength.addNode(2);
  // circularLength.addNode(3);
  // circularLength.addNode(4);
  // circularLength.addNode(5);
  // circularLength.addNode(6);
  // print('length ${circularLength.findLength()}');

  // DeleteValueCircular deleteValueCircular = DeleteValueCircular();
  // deleteValueCircular.addNode(1);
  // deleteValueCircular.addNode(2);
  // deleteValueCircular.addNode(4);
  // deleteValueCircular.addNode(6);
  // deleteValueCircular.addNode(2);
  // deleteValueCircular.addNode(7);

  // deleteValueCircular.deleteValue(6);
  // deleteValueCircular.display();

  // ReverseCircular reverseCircular = ReverseCircular();
  // reverseCircular.addNode(10);
  // reverseCircular.addNode(20);
  // reverseCircular.addNode(30);
  // reverseCircular.addNode(40);
  // reverseCircular.addNode(50);

  // reverseCircular.reverse();
  // reverseCircular.display();

  // PalindromeList palindromeList = PalindromeList();
  // palindromeList.addNode(1);
  // palindromeList.addNode(1);
  // palindromeList.addNode(4);
  // palindromeList.addNode(4);
  // palindromeList.addNode(1);
  // palindromeList.addNode(1);

  // print(palindromeList.isPalindrome());

  // print(arraySumrecursion([1, 2, 3, 4, 5], 0));
  // DeleteMidElementList deleteMidElementList = DeleteMidElementList();
  // deleteMidElementList.addNode(1);

  // stringBinarySearch(["A", "B", "C", "D", "E"], 'D');
  // print(reverseName('shameema', 0, 7));
  // print(bubbleSortAscending([35, 65, 12, 23, 76, 32, 54, 4, 8, 12]));
  // print(bubbleSortDescending([35, 65, 12, 23, 76, 32, 54, 4, 8, 12]));
  // print(countSwap([2, 4, 1, 5, 6, 3]));
  // print(bubbleSortString(['g', 'z', 'h', 'a', 'c', 's']));
  // print(ascendingInsertionSort([3, 65, 24, 72, 5, 7, 32]));
  // print(descendingInsertionSort([3, 65, 24, 72, 5, 7, 32]));
  // print(ascendingSelectionSort([3, 5, 2, 8, 4, 6, 2]));
  // print(descendingSelectionSort([5, 3, 7, 8, 2, 4]));
  // List<int> array = [6,58,7,23,98,21,0,43];
  // quickSortAscending(array, 0, 7);
  // print(array);
  // List<int> array = [6,58,7,23,98,21,0,43];
  // quickSortDescending(array, 0, 7);
  // print(array);
  // List<int> array = [3, 1, 2, 4, 1, 5, 6, 2, 4];
  // mergeSortAscending(array, 0, 8);
  // print(array);

  // FixedArrayStack fixedArrayStack = FixedArrayStack();
  // fixedArrayStack.push(3);
  // fixedArrayStack.push(4);
  // fixedArrayStack.push(5);
  // fixedArrayStack.push(2);
  // fixedArrayStack.push(9);
  // print(fixedArrayStack.peek());
  // fixedArrayStack.pop();
  // print(fixedArrayStack.peek());
  // print(fixedArrayStack.size());
  // fixedArrayStack.pop();
  // fixedArrayStack.pop();
  // print(fixedArrayStack.peek());

  // DynamicListStack dynamicListStack = DynamicListStack();
  // dynamicListStack.push(4);
  // dynamicListStack.push(5);
  // dynamicListStack.push(6);
  // dynamicListStack.push(2);
  // // print(dynamicListStack.peek());
  // dynamicListStack.pop();
  // dynamicListStack.push(3);
  // print(dynamicListStack.peek());
  // print(dynamicListStack.size());

  // QueueDynamicList queueDynamicList = QueueDynamicList();
  // queueDynamicList.enqueue(3);
  // queueDynamicList.enqueue(7);
  // queueDynamicList.enqueue(1);
  // queueDynamicList.enqueue(0);
  // queueDynamicList.enqueue(4);
  // queueDynamicList.dequeue();

  // print(queueDynamicList.peek());

  // QueueFixedList queueFixedList = QueueFixedList();
  // queueFixedList.enqueue(4);
  // queueFixedList.enqueue(6);
  // queueFixedList.enqueue(2);
  // queueFixedList.enqueue(0);
  // queueFixedList.enqueue(5);
  // queueFixedList.enqueue(5);
  // queueFixedList.enqueue(5);
  // queueFixedList.enqueue(5);
  // queueFixedList.enqueue(5);
  // queueFixedList.enqueue(5);
  // queueFixedList.enqueue(5);
  // queueFixedList.enqueue(5);
  // queueFixedList.enqueue(5);

  // queueFixedList.dequeue();
  // print(queueFixedList.peek());
  // print(queueFixedList.sizeOf());

  // QueueLinkedList queueLinkedList = QueueLinkedList();
  // queueLinkedList.display();

  // StackUsingQueue stackUsingQueue = StackUsingQueue();
  // stackUsingQueue.push(7);
  // stackUsingQueue.push(2);
  // stackUsingQueue.push(6);
  // stackUsingQueue.pop();
  // stackUsingQueue.pop();
  // stackUsingQueue.pop();
  // stackUsingQueue.pop();

  // print(stackUsingQueue.peek());

  // QueueUsingStack queueUsingStack = QueueUsingStack();
  // queueUsingStack.enqueue(4);
  // queueUsingStack.enqueue(3);
  // queueUsingStack.enqueue(7);
  // queueUsingStack.dequeue();
  // queueUsingStack.dequeue();
  // queueUsingStack.dequeue();

  // print(queueUsingStack.peek());

  // print(reverseStringStack('something'));

  // print(validParanthesisStack('{[()()]}'));

  // ReverseStack reverseStack = ReverseStack();
  // reverseStack.pushData(4);
  // reverseStack.pushData(7);

  // reverseStack.pushData(3);
  // reverseStack.pushData(6);
  // reverseStack.reverse();
  // reverseStack.display();.

  // countChar('hey you');

  // Node root = Node(1);
  // root.left = Node(2);
  // root.right = Node(3);
  // root.left!.left = Node(4);
  // root.left!.right = Node(5);
  // root.right!.left = Node(6);

  // preOrderTraversal(root);
  // inorderTraversel(root);
  // postOrderTraversal(root);
  // levelOrderTraversal(root);

  BinarySearchTree binarySearchTree = BinarySearchTree();
  binarySearchTree.addNode(20);
  binarySearchTree.addNode(10);
  binarySearchTree.addNode(5);
  binarySearchTree.addNode(15);
  binarySearchTree.addNode(3);
  binarySearchTree.addNode(12);
  // binarySearchTree.addNode(17);

  // binarySearchTree.deleteNode(13);
  binarySearchTree.display();
  print(binarySearchTree.contains(38));
  print(binarySearchTree.getSmallest());
  print(binarySearchTree.getLargest());
  print(binarySearchTree.secondLargest());
  print(binarySearchTree.secondSmallest());
  print(binarySearchTree.validateBst());

  // FindClosest findClosest = FindClosest();
  // findClosest.addNode(54);
  // findClosest.addNode(32);
  // findClosest.addNode(34);
  // findClosest.addNode(12);
  // findClosest.addNode(65);
  // print(findClosest.getClosest(34));
  // findClosest.display();

  // List<int> array = [23, 45, 26, 34, 76, 54, 16, 87, 36, 25, 86];
  // MinHeap minHeap = MinHeap(array);
  // minHeap.insert(43);
  // minHeap.insert(1);
  // minHeap.insert(4);
  // minHeap.insert(8);

  // // minHeap.remove();
  // print(minHeap.peek());
  // minHeap.display();
  // MaxHeap maxHeap = MaxHeap(array);
  // maxHeap.insert(6);
  // maxHeap.insert(1);
  // maxHeap.insert(9);
  // maxHeap.remove();
  // print(maxHeap.peek());
  // maxHeap.display();

  // heapSort(array);
  // print(array);

  // PriorityQueue priorityQueue = PriorityQueue();
  // priorityQueue.enqueue(100, 4);
  // priorityQueue.enqueue(345, 2);
  // priorityQueue.enqueue(572, 3);
  // priorityQueue.enqueue(646, 1);
  // priorityQueue.enqueue(242, 5);

  // priorityQueue.dequeue();
  // print(priorityQueue.dequeue());
  // print(priorityQueue.dequeue());
  // print(priorityQueue.dequeue());
  // print(priorityQueue.dequeue());
  // print(priorityQueue.dequeue());
  // print(priorityQueue.dequeue());

  // // priorityQueue.display();
  // print(priorityQueue.peek());

  // Trie trie = Trie();

  // trie.insert('word');
  // trie.insert('work');
  // trie.insert('cat');

  // print(trie.search('car'));

  // SuffixTrie suffixTrie = SuffixTrie('banana');

  // print(suffixTrie.search('an'));

  // CountPrefixes countPrefixes = CountPrefixes();
  // countPrefixes.insert('apple');
  // countPrefixes.insert('apple');
  // countPrefixes.insert('mango');
  // countPrefixes.insert('guava');
  // countPrefixes.insert('mangostein');
  // countPrefixes.delete('mango');
  // print(countPrefixes.countCommonPrefixes('mango'));
  // print(countPrefixes.countCommonWords('apple'));

  // Graph graph = Graph();

  // graph.insert(1, 2);
  // graph.insert(2, 3);
  // graph.insert(1, 4);
  // graph.insert(4, 2);

  // graph.display();

  // print(graph.bfs(1));
  // print(graph.dfs(1));

  // FindCeil findCeil = FindCeil();
  // findCeil.addNode(34);
  // findCeil.addNode(65);
  // findCeil.addNode(12);
  // findCeil.addNode(45);
  // findCeil.addNode(76);
  // findCeil.addNode(32);
  // findCeil.addNode(56);

  // print(findCeil.getCeil(33));

  // FindFloor findFloor = FindFloor();
  // findFloor.addNode(12);
  // findFloor.addNode(2);
  // findFloor.addNode(14);
  // findFloor.addNode(9);
  // findFloor.addNode(5);
  // findFloor.addNode(7);

  // print(findFloor.getFloor(6));
}
