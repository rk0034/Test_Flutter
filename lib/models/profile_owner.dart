class OwnerProfile {
  const OwnerProfile({
    required this.fullName,
    required this.birthYear,
    required this.birthMonth,
    required this.birthDay,
    required this.phoneDigits,
    required this.genderLabel,
  });

  final String fullName;
  final int birthYear;
  final int birthMonth;
  final int birthDay;
  final String phoneDigits;
  final String genderLabel;

  DateTime get birthDate => DateTime(birthYear, birthMonth, birthDay);

  String get phoneDisplay {
    final d = phoneDigits;
    if (d.length == 11 && d.startsWith('7')) {
      final a = d.substring(1, 4);
      final b = d.substring(4, 7);
      final c = d.substring(7, 9);
      final e = d.substring(9, 11);
      return '+7 ($a) $b-$c-$e';
    }
    return phoneDigits;
  }
}

extension OwnerProfileAge on OwnerProfile {
  int ageOn(DateTime on) {
    final bd = birthDate;
    var age = on.year - bd.year;
    final hadBirthday = DateTime(on.year, bd.month, bd.day);
    if (on.isBefore(hadBirthday)) age--;
    return age;
  }

  DateTime nextBirthdayFrom(DateTime now) {
    final bd = birthDate;
    final y = now.year;
    var next = DateTime(y, bd.month, bd.day);
    if (!next.isAfter(now)) {
      next = DateTime(y + 1, bd.month, bd.day);
    }
    return next;
  }
}
