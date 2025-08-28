/// VALIDATION CLASS
class TValidator {
  /// Empty Text Validation
  static String? validateEmptyText(String? fieldName, String? value) {
    if (value == null || value.isEmpty) {
      return '$fieldName is required.';
    }
    return null;
  }

  /// Name Validation
  static String? validateName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Name is required.';
    }

    // You can add additional logic to check for a valid name format if necessary
    // Example: Ensure name does not contain numbers or special characters
    if (RegExp(r'[^a-zA-Z\s]').hasMatch(value)) {
      return 'Name should only contain letters and spaces.';
    }

    return null;
  }

  /// Address Validation
  static String? validateAddress(String? value) {
    if (value == null || value.isEmpty) {
      return 'Address is required.';
    }

    // Optionally, you can add more complex validation for address format
    return null;
  }

  /// Description Validation
  static String? validateDescription(String? value) {
    if (value == null || value.isEmpty) {
      return 'Description is required.';
    }

    // Optional: Add check for minimum length or specific format if needed
    return null;
  }

  /// City Validation
  static String? validateCity(String? value) {
    if (value == null || value.isEmpty) {
      return 'City is required.';
    }

    // Optional: Add checks for city name format (only letters)
    if (RegExp(r'[^a-zA-Z\s]').hasMatch(value)) {
      return 'City should only contain letters and spaces.';
    }

    return null;
  }

  /// State Validation
  static String? validateState(String? value) {
    if (value == null || value.isEmpty) {
      return 'State is required.';
    }

    // Optional: Check if the state matches a valid state abbreviation
    // For example, you could validate against a list of state abbreviations
    return null;
  }

  /// Link Validation (for website, social media, etc.)
  static String? validateLink(String? value) {
    if (value == null || value.isEmpty) {
      return 'Link is required.';
    }

    // Simple regex for URL validation (you can adjust this pattern for stricter matching)
    final linkRegExp = RegExp(
        r'^(https?:\/\/)?([a-zA-Z0-9-]+\.[a-zA-Z0-9-.]+(?:\/[a-zA-Z0-9-]*)*(?:\/\S*)?|\S+)(\.[a-zA-Z]{2,})+.*$');

    // Additional specific social media link regex (for platforms like Facebook, Instagram, Twitter, etc.)
    final socialMediaRegExp = RegExp(
      r'^(https:\/\/)?(www\.)?(facebook|twitter|instagram|linkedin|youtube)\.(com|co|org)\/[a-zA-Z0-9-._~:?#&=\/]*$',
    );

    if (!linkRegExp.hasMatch(value) && !socialMediaRegExp.hasMatch(value)) {
      return 'Invalid link format. Please enter a valid website or social media link.';
    }

    return null;
  }

  static String? validateNotEmptyLink(String? value) {
    if (value != null && value.isNotEmpty) {
      // Simple regex for URL validation (you can adjust this pattern for stricter matching)
      final linkRegExp = RegExp(
        r'^(https?:\/\/)?([a-zA-Z0-9-]+\.[a-zA-Z0-9-.]+(?:\/[a-zA-Z0-9-]*)*(?:\/\S*)?|\S+)(\.[a-zA-Z]{2,})+.*$',
      );

      // Additional specific social media link regex (for platforms like Facebook, Instagram, Twitter, etc.)
      final socialMediaRegExp = RegExp(
        r'^(https:\/\/)?(www\.)?(facebook|twitter|instagram|linkedin|youtube)\.(com|co|org)\/[a-zA-Z0-9-._~:?#&=\/]*$',
      );

      if (!linkRegExp.hasMatch(value) && !socialMediaRegExp.hasMatch(value)) {
        return 'Invalid link format. Please enter a valid website or social media link.';
      }
    }

    return null;
  }

  /// Username Validation
  static String? validateUsername(String? username) {
    if (username == null || username.isEmpty) {
      return 'Username is required.';
    }

    // Define a regular expression pattern for the username.
    const pattern = r"^[a-zA-Z0-9_-]{3,20}$";

    // Create a RegExp instance from the pattern.
    final regex = RegExp(pattern);

    // Use the hasMatch method to check if the username matches the pattern.
    bool isValid = regex.hasMatch(username);

    // Check if the username doesn't start or end with an underscore or hyphen.
    if (isValid) {
      isValid = !username.startsWith('_') &&
          !username.startsWith('-') &&
          !username.endsWith('_') &&
          !username.endsWith('-');
    }

    if (!isValid) {
      return 'Username is not valid.';
    }

    return null;
  }

  /// Email Validation
  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email is required.';
    }

    // Regular expression for email validation
    final emailRegExp = RegExp(r'^[\w-.]+@([\w-]+\.)+[\w-]{2,4}$');

    if (!emailRegExp.hasMatch(value)) {
      return 'Invalid email address.';
    }

    return null;
  }

  /// Password Validation
  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required.';
    }

    // Reject any whitespace character (spaces, tabs, etc.)
    if (RegExp(r'\s').hasMatch(value)) {
      return 'Password must not contain spaces.';
    }
    // Check for minimum password length
    if (value.length < 6) {
      return 'Password must be at least 6 characters long.';
    }

    // Check for uppercase letters
    if (!value.contains(RegExp(r'[A-Z]'))) {
      return 'Password must contain at least one uppercase letter.';
    }

    // Check for numbers
    if (!value.contains(RegExp(r'[0-9]'))) {
      return 'Password must contain at least one number.';
    }

    // Check for special characters
    if (!value.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) {
      return 'Password must contain at least one special character.';
    }

    return null;
  }

  /// Phone Number Validation
  static String? validatePhoneNumber(String? value) {
    if (value == null || value.isEmpty) {
      return 'Phone number is required.';
    }

    // Regular expression for phone number validation (assuming a 10-digit US phone number format)
    final phoneRegExp = RegExp(
        r'^\+?(\d{1,3})?[-.\s]?\(?\d{1,4}\)?[-.\s]?\d{1,4}[-.\s]?\d{1,4}[-.\s]?\d{1,4}$');

    if (!phoneRegExp.hasMatch(value)) {
      return 'Invalid phone number format.';
    }

    return null;
  }

  /// First Name Validation
  static String? validateFirstName(String? value) {
    if (value == null || value.isEmpty) {
      return 'First name is required.';
    }

    // Check if the first name contains only letters and spaces
    if (RegExp(r'[^a-zA-Z\s]').hasMatch(value)) {
      return 'First name should only contain letters and spaces.';
    }

    return null;
  }

  /// Last Name Validation
  static String? validateLastName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Last name is required.';
    }

    // Check if the last name contains only letters and spaces
    if (RegExp(r'[^a-zA-Z\s]').hasMatch(value)) {
      return 'Last name should only contain letters and spaces.';
    }

    return null;
  }
}
