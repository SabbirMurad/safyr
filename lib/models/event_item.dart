/// Simple data model for an event shown on the home screen list.
class EventItem {
  final String title;
  final String image;
  final String date;
  final String time;
  final List<String> tags;
  final String hostAvatar;
  final int favoriteCount;

  const EventItem({
    required this.title,
    required this.image,
    required this.date,
    required this.time,
    required this.tags,
    required this.hostAvatar,
    required this.favoriteCount,
  });
}
