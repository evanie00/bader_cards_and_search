import 'dart:ui';

class VolunteerRank {
  final String title;
  final Color mainColor;   // للهيدر
  final Color lightColor;  // للخلفيات

  VolunteerRank(this.title, this.mainColor, this.lightColor);
}

VolunteerRank getRank(int points) {
  if (points >= 6000) {
    return VolunteerRank(
      'متطوع رائد',
      Color(0xFFfcd46e),
      Color(0xFFfff9ea),
    );
  } else if (points >= 4500) {
    return VolunteerRank(
      'متطوع مؤثر',
      Color(0xFF60a6ec),
      Color(0xFFf1f7fd),
    );
  } else if (points >= 3000) {
    return VolunteerRank(
      'متطوع متمكن',
      Color(0xFF37f096),
      Color(0xFFebfef5),
    );
  } else if (points >= 1500) {
    return VolunteerRank(
      'متطوع مبادر',
      Color(0xFFfba567),
      Color(0xFFfff9ea),
    );
  } else {
    return VolunteerRank(
      'متطوع مشارك',
      Color(0xFFd3d3d3),
      Color(0xFFf9f9f9),
    );
  }
}