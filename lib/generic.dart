void generics() {
  // Generics are often required for type safety, but they have more benefits
  // than just allowing your code to run:
  // Properly specifying generic types results in better generated code.
  // You can use generics to reduce code duplication.

  var stringBox = Box<String>('Hello World');
  print(stringBox.getContent());

  var numBox = Box<num>(2.3);
  print(numBox.getContent());

  var firstName = getFirst<String>(['Maria', 'João', 'Paula']);
  // dart can infer. in this case it's a num
  var firstNumber = getFirst([1, 4.6, 8, 0.7, 5]);

  print('firstName: $firstName\nfirstNumber: $firstNumber');

  var calcInt = Calculator(8).adicionar(9);
  print(calcInt);
}

// Generic Class
class Box<T> {
  T content;

  Box(this.content);

  T getContent() {
    return content;
  }
}

// Generic method
T getFirst<T>(List<T> list) {
  return list.first;
}

// Restricting the parameterized type
class Calculator<T extends num> {
  T value;

  Calculator(this.value);

  T adicionar(T other) {
    return this.value + other as T;
  }
}
