part of 'blog_bloc.dart';

@immutable
sealed class BlogEvent {}

final class BlocBlogUpload extends BlogEvent {
  final File image;
  final String posterId;
  final String title;
  final String content;
  final List<String> topics;

  BlocBlogUpload({
    required this.image,
    required this.posterId,
    required this.title,
    required this.content,
    required this.topics,
  });
}

final class BlogFetchAllBlogs extends BlogEvent {}
