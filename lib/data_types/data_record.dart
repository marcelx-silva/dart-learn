void recordType() {
  //https://dart.dev/language/records

  // it works like tuples
  // it can store multiple data types
  // records are immutable
  //records are fixed-sized, heterogeneous, and typed

  //syntax
  var point = (123, 456);

  print(point.$1);
  print(point.$2);

  // type system integration
  //positional fields
  (int, int) coordinate = (2, 3);
  (String name, int age) user = ('Bob', 23);

  //Dart não reconhece nomes nomeados diretamente em tuplas
  //print(user.name);

  // campos nomeados vão dentro de uma seção delimitada por chaves
  // named fields
  ({String name, int age}) userNamed = (name: 'Zoe', age: 24);

  print(userNamed); //(age: 24, name: Zoe)
  print(userNamed.name); //Zoe
  print(userNamed.age); //24

  // pattern matching with records

  var (title: bookTitle, year: bookYear) = (title: 'Book A', year: 1990);
  print(bookTitle); // Book A
  print(bookYear); //1990

  // value assigment
  //Fields in record expressions and type annotations mirror how parameters and arguments work in functions.
  (String, int) record;

  record = ('A string', 23);

  // The names of named fields in a record type are part of the record's type definition,
  //or its shape. Two records with named fields with different names have different types:

  ({String stringA, String stringB}) recordAB = (stringA: 'A', stringB: 'B');
  ({String stringC, String stringD}) recordCD = (stringC: 'C', stringD: 'D');

  // Compile error! These records don't have the same type.
  //recordAB = recordCD;

  print(getNameAndAge()); // (Charlie, 35)

  var names = getPeople().map((person) => person.$1).toList();
  print(names); // [Eve, Frank, Grace]

  var ages = getPeople().map((person) => person.$2).toList();
  print(ages); //[17, 30, 40]

  List<(List<int>, String)> bruh;
}

(String, int) getNameAndAge() {
  return ('Charlie', 35);
}

List<(String, int)> getPeople() {
  List<(String, int)> people = [('Eve', 17), ('Frank', 30), ('Grace', 40)];
  return people;

  // Important things to remember about Records:
  // Immutability: Once created, you cannot modify the values inside a Record.
  // Equality: Two Records are equal if they have the same structure and their corresponding fields have equal values.
  // Type Safety: Records maintain Dart's strong type system, helping catch errors at compile-time.
  // Memory Efficiency: Records are generally more lightweight than creating custom classes for simple data grouping.
}
