/// Holds the exact age breakdown and summary statistics.
class AgeResult {
  final int years;
  final int months;
  final int days;
  final int totalDays;
  final int totalWeeks;
  final int approxTotalMonths;
  final DateTime dateOfBirth;
  final DateTime currentDate;

  const AgeResult({
    required this.years,
    required this.months,
    required this.days,
    required this.totalDays,
    required this.totalWeeks,
    required this.approxTotalMonths,
    required this.dateOfBirth,
    required this.currentDate,
  });
}

/// Holds upcoming birthday information.
class BirthdayCountdown {
  final DateTime nextBirthday;
  final int daysRemaining;
  final bool isBirthdayToday;

  const BirthdayCountdown({
    required this.nextBirthday,
    required this.daysRemaining,
    required this.isBirthdayToday,
  });
}

/// Holds zodiac sign details.
class ZodiacInfo {
  final String sign;
  final String symbol;
  final String dateRange;
  final String description;

  const ZodiacInfo({
    required this.sign,
    required this.symbol,
    required this.dateRange,
    required this.description,
  });
}

/// Pure calculation utilities for AgeWise.
class AgeCalculator {
  static DateTime _dateOnly(DateTime dt) => DateTime(dt.year, dt.month, dt.day);

  /// Returns true if [year] is a Gregorian leap year.
  static bool isLeapYear(int year) {
    if (year % 400 == 0) return true;
    if (year % 100 == 0) return false;
    return year % 4 == 0;
  }

  /// Returns the number of days in [month] of [year].
  static int daysInMonth(int year, int month) {
    return DateTime(year, month + 1, 0).day;
  }

  /// Calculates exact age using actual calendar dates.
  /// Throws [ArgumentError] if [birthDate] is after [referenceDate].
  static AgeResult calculateAge(DateTime birthDate, {DateTime? referenceDate}) {
    final dob = _dateOnly(birthDate);
    final now = _dateOnly(referenceDate ?? DateTime.now());

    if (dob.isAfter(now)) {
      throw ArgumentError('Date of birth cannot be in the future.');
    }

    int years = now.year - dob.year;
    int months = now.month - dob.month;
    int days = now.day - dob.day;

    if (days < 0) {
      months -= 1;
      final prevMonth = now.month == 1 ? 12 : now.month - 1;
      final prevMonthYear = now.month == 1 ? now.year - 1 : now.year;
      days += daysInMonth(prevMonthYear, prevMonth);
    }

    if (months < 0) {
      years -= 1;
      months += 12;
    }

    final totalDays = now.difference(dob).inDays;
    final totalWeeks = totalDays ~/ 7;
    final approxTotalMonths = years * 12 + months;

    return AgeResult(
      years: years,
      months: months,
      days: days,
      totalDays: totalDays,
      totalWeeks: totalWeeks,
      approxTotalMonths: approxTotalMonths,
      dateOfBirth: dob,
      currentDate: now,
    );
  }

  /// Calculates the next birthday and remaining days, handling Feb 29 birthdays
  /// by celebrating on Feb 28 in non-leap years (or Feb 29 in leap years).
  static BirthdayCountdown calculateBirthdayCountdown(
    DateTime birthDate, {
    DateTime? referenceDate,
  }) {
    final dob = _dateOnly(birthDate);
    final now = _dateOnly(referenceDate ?? DateTime.now());

    DateTime birthdayForYear(int year) {
      if (dob.month == 2 && dob.day == 29 && !isLeapYear(year)) {
        return DateTime(year, 2, 28);
      }
      return DateTime(year, dob.month, dob.day);
    }

    var nextBirthday = birthdayForYear(now.year);
    if (nextBirthday.isBefore(now)) {
      nextBirthday = birthdayForYear(now.year + 1);
    }

    final daysRemaining = nextBirthday.difference(now).inDays;
    return BirthdayCountdown(
      nextBirthday: nextBirthday,
      daysRemaining: daysRemaining,
      isBirthdayToday: daysRemaining == 0,
    );
  }

  /// Identifies the Western zodiac sign for [birthDate].
  static ZodiacInfo getZodiacSign(DateTime birthDate) {
    final m = birthDate.month;
    final d = birthDate.day;

    if ((m == 3 && d >= 21) || (m == 4 && d <= 19)) {
      return const ZodiacInfo(
        sign: 'Aries',
        symbol: '♈',
        dateRange: 'Mar 21 – Apr 19',
        description:
            'Bold, energetic, and pioneering. Aries brings enthusiasm and courage to every new beginning.',
      );
    } else if ((m == 4 && d >= 20) || (m == 5 && d <= 20)) {
      return const ZodiacInfo(
        sign: 'Taurus',
        symbol: '♉',
        dateRange: 'Apr 20 – May 20',
        description:
            'Grounded, patient, and reliable. Taurus appreciates comfort, beauty, and steady progress.',
      );
    } else if ((m == 5 && d >= 21) || (m == 6 && d <= 20)) {
      return const ZodiacInfo(
        sign: 'Gemini',
        symbol: '♊',
        dateRange: 'May 21 – Jun 20',
        description:
            'Curious, adaptable, and expressive. Gemini loves learning, connecting, and sharing ideas.',
      );
    } else if ((m == 6 && d >= 21) || (m == 7 && d <= 22)) {
      return const ZodiacInfo(
        sign: 'Cancer',
        symbol: '♋',
        dateRange: 'Jun 21 – Jul 22',
        description:
            'Nurturing, intuitive, and loyal. Cancer values home, deep bonds, and heartfelt care.',
      );
    } else if ((m == 7 && d >= 23) || (m == 8 && d <= 22)) {
      return const ZodiacInfo(
        sign: 'Leo',
        symbol: '♌',
        dateRange: 'Jul 23 – Aug 22',
        description:
            'Warm-hearted, creative, and confident. Leo radiates generosity and natural leadership.',
      );
    } else if ((m == 8 && d >= 23) || (m == 9 && d <= 22)) {
      return const ZodiacInfo(
        sign: 'Virgo',
        symbol: '♍',
        dateRange: 'Aug 23 – Sep 22',
        description:
            'Thoughtful, practical, and detail-oriented. Virgo brings clarity and kindness to everyday life.',
      );
    } else if ((m == 9 && d >= 23) || (m == 10 && d <= 22)) {
      return const ZodiacInfo(
        sign: 'Libra',
        symbol: '♎',
        dateRange: 'Sep 23 – Oct 22',
        description:
            'Harmonious, fair-minded, and charming. Libra seeks balance, peace, and meaningful connection.',
      );
    } else if ((m == 10 && d >= 23) || (m == 11 && d <= 21)) {
      return const ZodiacInfo(
        sign: 'Scorpio',
        symbol: '♏',
        dateRange: 'Oct 23 – Nov 21',
        description:
            'Passionate, resourceful, and determined. Scorpio dives deep with focus and quiet strength.',
      );
    } else if ((m == 11 && d >= 22) || (m == 12 && d <= 21)) {
      return const ZodiacInfo(
        sign: 'Sagittarius',
        symbol: '♐',
        dateRange: 'Nov 22 – Dec 21',
        description:
            'Optimistic, adventurous, and philosophical. Sagittarius loves exploring new horizons.',
      );
    } else if ((m == 12 && d >= 22) || (m == 1 && d <= 19)) {
      return const ZodiacInfo(
        sign: 'Capricorn',
        symbol: '♑',
        dateRange: 'Dec 22 – Jan 19',
        description:
            'Disciplined, wise, and ambitious. Capricorn builds lasting achievements step by step.',
      );
    } else if ((m == 1 && d >= 20) || (m == 2 && d <= 18)) {
      return const ZodiacInfo(
        sign: 'Aquarius',
        symbol: '♒',
        dateRange: 'Jan 20 – Feb 18',
        description:
            'Original, humanitarian, and independent. Aquarius imagines brighter futures for everyone.',
      );
    } else {
      return const ZodiacInfo(
        sign: 'Pisces',
        symbol: '♓',
        dateRange: 'Feb 19 – Mar 20',
        description:
            'Compassionate, artistic, and gentle. Pisces brings empathy and imagination to the world.',
      );
    }
  }

  /// Formats a [DateTime] as `MMM d, yyyy` (e.g., `Mar 15, 1998`) without external packages.
  static String formatDate(DateTime date) {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
    ];
    return '${months[date.month - 1]} ${date.day}, ${date.year}';
  }
}
