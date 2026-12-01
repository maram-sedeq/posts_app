import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/post.dart';

part 'post_model.freezed.dart';
part 'post_model.g.dart';

@freezed
abstract class PostModel extends Post with _$PostModel {
  const PostModel._({super.id, required super.title, required super.body})
    : super.new();

  const factory PostModel({
    @JsonKey(fromJson: _postIdFromJson) int? id,
    required String title,
    required String body,
  }) = _PostModel;

  factory PostModel.fromJson(Map<String, dynamic> json) =>
      _$PostModelFromJson(json);
}

int? _postIdFromJson(Object? id) {
  if (id is! int) {
    throw const FormatException('A loaded post must have an integer id.');
  }
  return id;
}
