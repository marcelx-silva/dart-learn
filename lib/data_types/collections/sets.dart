void sets() {
  // Set in Dart is an unordered collection of unique items.
  // create an empty set of strings
  var ingredients = <String>{};

  var languages = {'portuguese', 'english'};
  languages.add('spanish');
  languages.addAll(['spanish', 'norwegian', 'arabic']);
  print(languages); //{portuguese, english, spanish, norwegian, arabic}

  //set length
  print(languages.length); //5

  //compile time sets

  final asianLanguages = const {
    'japanese',
    'tagalog',
    'vietnamise',
    'chinese',
    'taiwanese',
  };

  // asianLanguages.add('thai'); // Unsupported operation: Cannot change an unmodifiable set

  // asianLanguages.remove('japanese'); //Unsupported operation: Cannot change an unmodifiable set

  // returns a boolean
  print(languages.remove('english')); // true
  print(languages.remove('japanese')); // false

  print(languages); // {portuguese, spanish, norwegian, arabic}

  //Use contains() and containsAll() to check whether one or more objects are in a set:

  print(languages.contains('english')); //false
  print(languages.contains('arabic')); // true

  print(languages.containsAll(['portuguese', 'spanish'])); // true
}
