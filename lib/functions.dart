void functions() {
  enableFlags(bold: true, hidden: false); // bold: true, hidden: false
  enableFlagsDefaultParams(hidden: true); // bold: false, hidden: true
  enableFlagsDefaultParams(); // bold: false, hidden: null
  // enableFlagsRequiredParams(); // error
  enableFlagsRequiredParams(hidden: null);
  print(say('Bobby', 'Hello, how are you?'));
}

var _nobleGases = [];

// with types annotations
bool isNoble(int atomicNumber) {
  return _nobleGases[atomicNumber] != null;
}

// without type annotations
// -> dynamic
isNobleV2(atomicNumber) {
  return _nobleGases[atomicNumber] != null;
}

// typed arrow sintax
bool isNobleV3(int atomicNumber) => _nobleGases[atomicNumber] != null;

// non typed arrow sintax
isNobleV4(atomicNumber) => _nobleGases[atomicNumber] != null;

// paremeters
// a function might have named parameters or optional positional parameters
// (but not both).

// named parameters

void enableFlags({bool? bold, bool? hidden}) {
  print('bold: $bold, hidden: $hidden');
}

// default values

void enableFlagsDefaultParams({bool bold = false, bool? hidden}) {
  print('bold: $bold, hidden: $hidden');
}

// required params
// required and null params can coexists like the example below
void enableFlagsRequiredParams({bool bold = false, required bool? hidden}) {
  print('bold: $bold, hidden: $hidden');
}

// posistional parameters

String say(String from, String msg) {
  return '$from says: $msg';
}

// optional posisitional parameters
// Wrapping a set of function parameters in [] marks them as optional positional
//parameters. If you don't provide a default value, their types must be nullable
//as their default value will be null:
String sayFromWhichDevice(String from, String msg, [String? device = 'phone']) {
  var result = '$from says $msg';
  if (device != null) {
    result = '$result with a $device';
  }
  return result;
}
