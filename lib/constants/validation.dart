String? isValidMobileNumber(String value) {
  String pattern = r'^[6-9][0-9]{9}$';
  RegExp regExp = RegExp(pattern);
  // if (alt) {
  //   if (value != '') {
  //     if (!regExp.hasMatch(value)) {
  //       return 'Please enter valid mobile number';
  //     }
  //   }
  //   return null;
  // } else {
  if (value.isEmpty) {
    return 'Please enter mobile number';
  } else if (!regExp.hasMatch(value)) {
    return 'Please enter valid mobile number';
  } else if (value.length != 10) {
    return 'Please enter 10 digit mobile number';
  }
  return null;
  //}
}
