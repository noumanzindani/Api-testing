class ListItem {
  final int id;
  final String title;
  final String oldPrice;
  final String newPrice;
  final String location;
  final String description;
  final String condition;

  ListItem({
    required this.id,
    required this.title,
    required this.oldPrice,
    required this.newPrice,
    required this.location,
    required this.description,
    required this.condition,
  });

  factory ListItem.fromJson(Map<String, dynamic> json) {
    return ListItem(
      id: json['id'],
      title: json['title'],
      oldPrice: json['old_price'],
      newPrice: json['new_price'],
      location: json['location'],
      description: json['description'],
      condition: json['condition'],
    );
  }
}
