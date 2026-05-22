 class  Extention {
  static errorType validate(Object? value) {
    if (value == null || value.toString().trim().isEmpty) return errorType.empty;
    if (value.toString().trim().length > 5) return errorType.check;
    return errorType.valid;
  }

  static String messageEror(errorType error) {
    switch (error) {
      case errorType.empty:
        return "khong  duoc de trong";
      case errorType.check:
        return "ky tu phai dai hon 5";
      case errorType.valid:
        return "hop le";
    }
  }
}

 enum errorType { empty, check, valid }
