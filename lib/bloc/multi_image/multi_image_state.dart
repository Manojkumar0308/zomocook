import 'dart:io';

abstract class MultiImageState {}

class MultiImageInitial extends MultiImageState {}
class MultiImageLoading extends MultiImageState {}
class MultiImageError extends MultiImageState {
  final String err;

  MultiImageError(this.err);
}
class MultiImageUpdated extends MultiImageState {
  final List<File> images;
  MultiImageUpdated(this.images);
}