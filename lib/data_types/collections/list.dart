void list() {
  // List -> arrays

  // dart infers the type from the first List initialization
  var list = [1, 2, 3]; //List<int>

  var listTwo = ['a', 1]; //List<Object>

  var grains = <num>[];
  //add an array of items
  grains.addAll([1, 2.3, 0.3, 5]);
  //add one single item at time
  grains.add(2);

  print(grains.isEmpty); // false

  print(listTwo); //[a, 1]

  // Lists use zero-based indexing, where 0 is the index of the first value and
  // list.length - 1 is the index of the last value.

  assert(list.length == 3);
  print(list); // [1, 2, 3]

  list[1] = 2;
  listTwo[1] = '3';

  print('list, $list\nlistTwo, $listTwo');
  // list, [1, 2, 3]
  // listTwo, [a, 3]

  //get list length
  print(grains.length); // 5

  // remove elements from a list
  var fruits = <String>[
    'kiwi',
    'lemon',
    'apple',
    'orange',
    'melon',
    'watermelon',
  ];

  // indexOf 'lemon' element in fruits array
  print(fruits.indexOf('lemon')); //1

  var orangeIndex = fruits.indexOf('orange');
  var removedValue = fruits.removeAt(orangeIndex);
  print(removedValue); //orange
  fruits.add('pear');

  // Using the + operator to concatenate two lists
  var moreFruits = ['banana', 'grape'];
  var allFruits = fruits + moreFruits;
  print(
    allFruits,
  ); // [kiwi, lemon, apple, melon, watermelon, pear, banana, grape]

  // You can also create a List using one of the constructors.
  var vegetables = List.filled(10, 'brocolli');
  print(vegetables);
  print(vegetables.length);
}
