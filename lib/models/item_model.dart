import 'dart:convert';

class Item {
  String id;
  String content;

  Item({
    required this.id,
    required this.content,
  });

  Item copyWith({
    String? id,
    String? content,
  }) {
    return Item(
      id: id ?? this.id,
      content: content ?? this.content,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'content': content,
    };
  }

  factory Item.fromMap(Map<String, dynamic> map) {
    return Item(
      id: map['id'] ?? '',
      content: map['content'] ?? '',
    );
  }

  String toJson() => json.encode(toMap());

  factory Item.fromJson(String source) => Item.fromMap(json.decode(source));
  
  @override
  String toString() => 'Item(id: $id, content: $content)';

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
  
    return other is Item &&
      other.id == id &&
      other.content == content;
  }

  @override
  int get hashCode => id.hashCode ^ content.hashCode;
}