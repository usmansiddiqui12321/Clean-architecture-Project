// auth_validator.dart
import 'dart:io';

enum ValidationError {
  missingEmail,
  invalidEmail,
  missingPassword,
  weakPassword,
  passwordMismatch,
  missingProfileImage,
  missingFullname,
  missingField,
  invalidPhone,
}

class ValidationResult {
  final bool isValid;
  final String message;

  ValidationResult({
    required this.isValid,
    required this.message,
  });
}

class CustomValidator {
  static final RegExp emailPattern =
      RegExp(r'^[a-zA-Z0-9.]+@[a-zA-Z0-9]+\.[a-zA-Z]+');
  static final RegExp phonePattern = RegExp(r'^\+?[0-9]{10,15}$');

  static ValidationResult validateLogin(String email, String password) {
    if (email.isEmpty) {
      return ValidationResult(
        isValid: false,
        message: "Please enter your email address",
      );
    }

    if (!emailPattern.hasMatch(email)) {
      return ValidationResult(
        isValid: false,
        message: "Please enter a valid email address",
      );
    }

    if (password.isEmpty) {
      return ValidationResult(
        isValid: false,
        message: "Please enter your password",
      );
    }

    return ValidationResult(
      isValid: true,
      message: "Validation successful",
    );
  }

  static ValidationResult validateSignup(String email, String password,
      String confirmPassword, bool agreedToPrivacyPolicy) {
    if (email.isEmpty) {
      return ValidationResult(
        isValid: false,
        message: "Please enter your email address",
      );
    }

    if (!emailPattern.hasMatch(email)) {
      return ValidationResult(
        isValid: false,
        message: "Please enter a valid email address",
      );
    }

    if (password.isEmpty) {
      return ValidationResult(
        isValid: false,
        message: "Please enter your password",
      );
    }

    if (password.length < 8) {
      return ValidationResult(
        isValid: false,
        message: "Password must be at least 8 characters",
      );
    }
    if (confirmPassword.isEmpty) {
      return ValidationResult(
        isValid: false,
        message: "Please enter confirm password",
      );
    }
    if (password != confirmPassword) {
      return ValidationResult(
        isValid: false,
        message: "Passwords do not match",
      );
    }

    if (!agreedToPrivacyPolicy) {
      return ValidationResult(
        isValid: false,
        message: "Please accept our Terms of Services & Privacy Policy.",
      );
    }
    return ValidationResult(
      isValid: true,
      message: "Validation successful",
    );
  }

  static ValidationResult validateCreateProfile({
    required File? profileImage,
    required String fullname,
    required String gender,
    required String dob,
    required String phone,
    required String address,
    required String nomadType,
    required String country,
    required String state,
    required String city,
    required String postalCode,
    required List<String> hobbies,
    required String emergencyContact,
    required String insuranceDetails,
  }) {
    if (profileImage == null) {
      return ValidationResult(
        isValid: false,
        message: "Please upload a profile image",
      );
    }

    if (fullname.isEmpty) {
      return ValidationResult(
        isValid: false,
        message: "Please enter your full name",
      );
    }
    if (phone.isEmpty) {
      return ValidationResult(
        isValid: false,
        message: "Please enter your phone number",
      );
    }
    if (!phonePattern.hasMatch(phone)) {
      return ValidationResult(
        isValid: false,
        message: "Please enter a valid phone number",
      );
    }
    if (gender.isEmpty) {
      return ValidationResult(
        isValid: false,
        message: "Please select your gender",
      );
    }

    // List of required fields
    final requiredFields = {
      'Date of Birth': dob,
      'Address': address,
      'Nomad Type': nomadType,
      'Country': country,
      'State': state,
      'City': city,
      'Postal Code': postalCode,
      'Insurance Details': insuranceDetails,
    };

    for (var field in requiredFields.entries) {
      if (field.value.isEmpty) {
        return ValidationResult(
          isValid: false,
          message: "Please enter your ${field.key}",
        );
      }
    }
    //!
    if (emergencyContact.isEmpty) {
      return ValidationResult(
        isValid: false,
        message: "Please enter your phone number",
      );
    }
    if (!phonePattern.hasMatch(emergencyContact)) {
      return ValidationResult(
        isValid: false,
        message: "Please enter a valid phone number",
      );
    }
    if (postalCode.length != 5) {
      return ValidationResult(
        isValid: false,
        message: "Please enter a valid postal code of 5 digits",
      );
    }
    if (hobbies.isEmpty) {
      return ValidationResult(
        isValid: false,
        message: "Please select at least one hobby",
      );
    }

    return ValidationResult(
      isValid: true,
      message: "Validation successful",
    );
  }
}
