

double weeklyHoursProgress(int? hours) {
  return ((hours ?? 0) / 15).clamp(0.0, 1.0).toDouble();
}
