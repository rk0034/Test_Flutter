import 'package:profile_showcase/models/profile_owner.dart';

// Compile-time defines; use: flutter run --dart-define-from-file=env.json
// (env.json is gitignored). Web requires const + fromEnvironment only.
const OwnerProfile kOwner = OwnerProfile(
  fullName: String.fromEnvironment(
    'PROFILE_FULL_NAME',
    defaultValue: 'Ivanov Ivan Ivanovich',
  ),
  birthYear: int.fromEnvironment('PROFILE_BIRTH_YEAR', defaultValue: 1990),
  birthMonth: int.fromEnvironment('PROFILE_BIRTH_MONTH', defaultValue: 1),
  birthDay: int.fromEnvironment('PROFILE_BIRTH_DAY', defaultValue: 1),
  phoneDigits: String.fromEnvironment(
    'PROFILE_PHONE_DIGITS',
    defaultValue: '70000000000',
  ),
  genderLabel: String.fromEnvironment(
    'PROFILE_GENDER',
    defaultValue: 'Not set',
  ),
);
