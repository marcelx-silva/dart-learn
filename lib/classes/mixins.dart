//Mixins are a way of defining code that can be reused in multiple class hierarchies.
//Mixins and mixin classes cannot have an extends clause, and must not declare any generative constructors.
mixin Musical {
  bool canPlayPiano = false;
  bool canCompose = false;
  bool canConduct = false;

  void entertainMe() {
    if (canPlayPiano) {
      print('Playing Piano');
    } else if (canConduct) {
      print('Waving hands');
    } else {
      print('Humming to self');
    }
  }
}

class Maestro with Musical {
  String name;

  Maestro(this.name) {
    canConduct = true;
  }
}

mixin Musician {
  // mixins can't use constructor parameters to instantiate their own fields
  void playInstrument(String instrumentName); // Abstract method

  void playPiano() {
    playInstrument('Piano');
  }

  void playFlute() {
    playInstrument('Flute');
  }
}

class Virtuoso with Musician {
  @override
  void playInstrument(String instrumentName) {
    print('Plays the $instrumentName beautifully');
  }
}

abstract interface class Turner {
  void tuneInstrument();
}

mixin Guitarrist implements Turner {
  void playSong() {
    tuneInstrument();
    print('Strums guitar majestically');
  }
}

class PunkRocker with Guitarrist {
  @override
  void tuneInstrument() {
    print('Tuning guitar');
  }
}

void mixins() {
  var artist = Virtuoso();
  artist.playFlute();
  artist.playPiano();
  artist.playInstrument('Guitar');

  var guitarrist = PunkRocker();
  guitarrist.playSong();
}
