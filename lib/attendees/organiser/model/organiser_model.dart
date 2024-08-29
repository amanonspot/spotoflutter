import 'dart:convert';

// ignore_for_file: public_member_api_docs, sort_constructors_first
class OrganiserModel {
  final String image;
  final String  name;
  final int events ;
  final int followers;
  final double ratings;
  List<String> socialLinks;
  OrganiserModel({
    required this.image,
    required this.name,
    required this.events,
    required this.followers,
    required this.ratings,
    required this.socialLinks,
  });
  
  

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'image': image,
      'name': name,
      'events': events,
      'followers': followers,
      'ratings': ratings,
      'socialLinks': socialLinks,
    };
  }

  factory OrganiserModel.fromMap(Map<String, dynamic> map) {
    return OrganiserModel(
      image: map['image'] as String,
      name: map['name'] as String,
     events : map['events'] as int,
      followers: map['followers'] as int,
      ratings: map['ratings'] as double,
      socialLinks: List<String>.from((map['socialLinks'] as List<String>),
    ));
  }

  String toJson() => json.encode(toMap());

  factory OrganiserModel.fromJson(String source) => OrganiserModel.fromMap(json.decode(source) as Map<String, dynamic>);
}
