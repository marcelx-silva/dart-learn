void typeSystem() {
  /*
class Tiger extends Animal {
  //@override
  //void chase(Dog a) {} //✗ static analysis: failure
}
*/

  // This code is not type safe because it would then be possible to define a cat and send it after an alligator:
  Animal animal = HoneyBadger();
  animal.chase(Alligator()); // Not type safe or feline safe.

  //Don't use a dynamic list as a typed list
  //List<Dog> dogs = <dynamic>[Dog()]; // ✗ static analysis: failure
  List<dynamic> dogs = <dynamic>[Tiger(), Dog()];

  // the following code throws an exception at runtime because it's an error
  //to cast a list of dogs to a list of cats
  //List<Animal> animals = <Dog>[Dog()];
  //List<Alligator> alligators = animals as List<Alligator>;
}

// Soundness is about ensuring your program can't get into certain invalid states.
//A sound type system means you can never get into a state where an expression evaluates
//to a value that doesn't match the expression's static type.

// use sound return types when overriding methods
class Animal {
  void chase(Animal a) {}
  Animal? get getParent => Animal();
}

class HoneyBadger extends Animal {
  @override
  void chase(Object a) {}

  @override
  HoneyBadger? get getParent => HoneyBadger();
}

class Alligator extends Animal {
  //@override
  //String? get getParent => "This is not an Animal"; //✗ static analysis: failure
}

//USE SOUND PARAMETER TYPES WHEN OVERRIDING METHODS

// ->  Don't "tighten" the parameter type by replacing the
//type with a subtype of the original parameter.

class Dog extends Animal {
  @override
  void chase(Object a) {}
}

class Tiger extends Animal {
  //@override
  //void chase(Dog a) {} //✗ static analysis: failure
}
