class Point {
  // Instance variables to hold the coordinates of the point.
  double x;
  double y;

  //Default Constructor
  //If you don't declare a constructor, Dart uses the default constructor.
  //The default constructor is a generative constructor without arguments or name.

  //Generative Constructor
  Point(this.x, this.y);

  //Named Constructors
  //These constructor aren't inherited by the subclass. In other words
  //it's necessary the declare it in subclass

  // x and y values are assigned before constructor being executed
  // named class 'cause it has origin()
  Point.origin() : x = 0, y = 0; // -> Initializer List

  Point.fromJson(Map<String, double> json)
    : x = json['x'] ?? 0.0,
      y = json['y'] ?? 0.0;

  // Redirect Constructors
  // Redirect to the main constructor on the line 11
  Point.alongXAxis(double x) : this(x, 0.0);

  @override
  String toString() {
    return 'Point: {x: $x, y:$y}';
  }
}

class ImmutablePoint {
  //If your class produces unchanging objects, make these objects compile-time constants.

  final double x, y;

  static const ImmutablePoint origin = ImmutablePoint(0.0, 0.0);

  const ImmutablePoint(this.x, this.y);

  @override
  String toString() {
    return 'ImmutablePoint: {x: $x, y:$y}';
  }
}

void classes() {
  //Using default constructor
  //var pointOne = Point();

  //Using generative constructor
  var pointTwo = Point(2.4, 1.56);
  print(pointTwo.x);
  print(pointTwo.y);

  //Using named constructors

  var pointThree = Point.fromJson({'x': 2.8, 'y': 3.1});

  print(pointThree);

  var pointFour = Point.origin();
  pointFour.x = 4;

  print(pointFour);

  // Using constant constructors

  var immutablePointOne = ImmutablePoint(3.7, 2.7);
  print(immutablePointOne);

  var immutablePointTwo = ImmutablePoint.origin;
  print(immutablePointTwo);

  // getting object's types

  print(immutablePointTwo.runtimeType); //ImmutablePoint
  print(immutablePointOne.x.runtimeType); //double
  print('lmao'.runtimeType); //String
}
