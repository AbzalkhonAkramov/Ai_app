part of 'generation_bloc.dart';

abstract class GenerationState {}

class GenerationInitial extends GenerationState {}

class GenerationLoading extends GenerationState {}

class GenerationSuccess extends GenerationState {
  final String imageUrl;
  GenerationSuccess(this.imageUrl);
}

class GenerationError extends GenerationState {
  final String message;
  GenerationError(this.message);
}
