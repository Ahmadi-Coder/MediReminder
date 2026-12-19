String greetingKeyFor(DateTime now) {
  final hour = now.hour;
  if (hour >= 5 && hour < 12) return 'morning';
  if (hour >= 12 && hour < 17) return 'afternoon';
  if (hour >= 17 && hour < 21) return 'evening';
  return 'night';
}

String greetingLabelFor(DateTime now) => switch (greetingKeyFor(now)) {
  'morning' => 'Good morning',
  'afternoon' => 'Good afternoon',
  'evening' => 'Good evening',
  _ => 'Good night',
};
