void maps() {
  // In general, a map is an object that associates keys and values.
  //commonly known as a dictionary or hash,
  //Both keys and values can be any type of object.
  //Each key occurs only once, but you can use the same value multiple times.

  var gifts = {'first': 'ball', 'second': 'book', 'third': 'video game'};

  print(gifts);

  var nobleGases = {2: 'helium', 10: 'neon', 18: 'argon'};

  print(nobleGases);

  var fruits = Map<String, String>();
  fruits['yellow'] = 'banana';
  fruits['red'] = 'red apple';
  fruits['red'] = 'strawberry';

  print(fruits); //{yellow: banana, red: strawberry}

  print(fruits['green']); // null

  print(fruits['red']); //strawberry

  // contains

  var hawaiianBeaches = {
    'Oahu': ['Waikiki', 'Kailua', 'Waimanalo'],
    'Big Island': ['Wailea Bay', 'Pololu Beach'],
    'Kauai': ['Hanalei', 'Poipu'],
  };

  print(hawaiianBeaches.containsKey('Kauai')); //true

  print(hawaiianBeaches.containsValue(['Hanalei'])); //false

  //In Dart, two lists with the same elements are not considered
  //equal unless they are the same instance.
  print(hawaiianBeaches.containsValue(['Hanalei'])); // false
}
