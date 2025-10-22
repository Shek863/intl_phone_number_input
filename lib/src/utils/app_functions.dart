
import 'package:dlibphonenumber/generated/classes/phone_number/phonenumber.pb.dart';
import 'package:dlibphonenumber/phone_number_util.dart';
import 'package:flutter/material.dart';

class Functions {

  static bool validatePhone(String number, {String isoCode = 'FR'}) {
    try {
      final PhoneNumberUtil phoneUtil = PhoneNumberUtil.instance;
      final PhoneNumber phoneNumber = phoneUtil.parse(number, isoCode);
      final bool validPhoneNumber = phoneUtil.isValidNumber(phoneNumber);
      debugPrint('$validPhoneNumber');
      return validPhoneNumber;
    } catch (e) {
      debugPrint("Numéro invalide: $e");
      return false;
    }
  }

}
