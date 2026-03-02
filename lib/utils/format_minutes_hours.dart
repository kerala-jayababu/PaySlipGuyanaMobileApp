String formatDecimalHours(dynamic hoursValue) {
  try {
    if (hoursValue == null) return "0 hrs";

    final double hoursDouble =
    double.parse(hoursValue.toString());

    if (hoursDouble <= 0) return "0 hrs";

    final int hours = hoursDouble.floor();
    final int minutes =
    ((hoursDouble - hours) * 100).round(); // 🔥 decimal → minutes

    if (minutes == 0) {
      return "$hours hrs";
    }

    return "$hours hrs $minutes min";
  } catch (e) {
    return "0 hrs";
  }
}
