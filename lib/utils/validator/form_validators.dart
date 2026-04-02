

class FormValidators {
  static String? userNameValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Username cannot be blank";
    } else if (value.trim().length < 3) {
      return "Username must be at least 3 characters";
    }
    return null;
  }

  static String? emailValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Email cannot be blank";
    }

    final bool isEmailValid = RegExp(
      r"^[a-z0-9\.]+@[a-z]+\.[a-z]",
    ).hasMatch(value.trim());

    if (!isEmailValid) {
      return "Please enter a valid email address";
    }

    return null;
  }

  static String? passwordValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Password cannot be blank";
    } else if (value.trim().length < 6) {
      return "Password must be at least 6 characters";
    }
    return null;
  }

  static String? confirmPasswordValidator(String? value, String? v) {
    if (value == null || value.trim().isEmpty) {
      return "Confirm Password cannot be blank";
    } else if (value.trim().length < 6) {
      return "Confirm Password must be at least 6 characters";
    } else if (value.trim() != v) {
      return "Password and Confirm are not equal";
    }
    return null;
  }

  static String? nameValidator(String? value) {
    if (value!.isEmpty) {
      return "Please fill this field";
    } else if (value.trim().length < 3) {
      return "Name Should length 3 ";
    }
    return null;
  }

  static String? phoneValidator(String? value) {
    if (value!.isEmpty) {
      return "Please fill this field";
    }
    // if (value.length < 12) {
    //   return "Please Enter valid 10 digit Mobile No  ";
    // }

    // if (!RegExp(r'^[0-9]{10}').hasMatch(value.trim())) {
    //   return "Please Enter valid 10 digit Mobile No  ";
    // }
    return null;
  }

  static String? addressValidator(String? value) {
    if (value!.isEmpty) {
      return "Please fill this field";
    }
    return null;
  }

  static String? cityValidator(String? value) {
    if (value == null) {
      return "Please fill this field";
    }
    return null;
  }

  static String? ageValidator(String? value) {
    if (value!.isEmpty) {
      return "Please fill this field";
    }
    final age = int.tryParse(value.trim());
    if (age == null) {
      return "Enter valid age";
    }
    if (age < 1 || age > 110) {
      return "Please Enter valid Age range between 1 to 110";
    }
    return null;
  }

  static String? dobValidator(String? value) {
    if (value!.isEmpty) {
      return "Please fill this field";
    }
    return null;
  }

  static String? stateValidator(String? value) {
    if (value == null) {
      return "Please fill this field";
    }
    return null;
  }

  static String? blankValidator(String? value) {
    if (value!.isEmpty) {
      return "Please fill this field";
    }
    if (value.length < 3) {
      return "title must be 3 or more";
    }
    return null;
  }
}
