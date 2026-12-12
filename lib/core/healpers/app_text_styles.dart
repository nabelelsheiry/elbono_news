import 'package:flutter/material.dart';

abstract final class AppTextStyles {

  // ---------------- Titles ----------------

  /// Bold 24 — app name "News App"
  static const TextStyle appNameTitle = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w700,
  );

  /// Medium 24 — "Good Morning Here is Some News", "View All"
  static const TextStyle sectionTitle = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w500,
  );

  /// Bold 20 — settings titles: "Go To Home", "Them", "Language"
  static const TextStyle settingsTitle = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w700,
  );

  /// Medium 20 — screen title / category tabs: "Home", "General"
  static const TextStyle categoryTabTitle = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w500,
  );

  /// Medium 20 — settings option values: "Dark", "English"
  static const TextStyle settingsOptionValue = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w500,
  );

  // ---------------- News card ----------------

  /// Bold 16 — news headline, e.g. "Nobel Prize in physics awarded"
  static const TextStyle newsHeadline = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w700,
  );

  /// Medium 14 — news source name: "Aftenposten", "ANSA.it", "Ary News"
  static const TextStyle newsSourceName = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,
  );

  /// Medium 12 — author and time: "By : Jon Haworth", "15 minutes ago"
  static const TextStyle newsAuthorAndTime = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w500,
  );

  // ---------------- Splash ----------------

  /// SemiBold 64 — splash title "Task"
  static const TextStyle splashTitle = TextStyle(
    fontSize: 64,
    fontWeight: FontWeight.w600,
  );

  /// Regular 14 — splash credit "Supervised by Mohamed Nabil"
  static const TextStyle splashSupervisorCredit = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w400,
  );
}
