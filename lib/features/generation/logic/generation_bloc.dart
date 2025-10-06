import 'package:flutter_bloc/flutter_bloc.dart';
import '../../generation/data/mock_api.dart';

part 'generation_event.dart';
part 'generation_state.dart';

class GenerationBloc extends Bloc<GenerationEvent, GenerationState> {
  final MockApi api;

  GenerationBloc({required this.api}) : super(GenerationInitial()) {
    on<GenerateRequested>(_onGenerateRequested);
  }

  Future<void> _onGenerateRequested(
      GenerateRequested event, Emitter<GenerationState> emit) async {
    emit(GenerationLoading());
    try {
      final imageUrl = await api.generate(event.prompt);
      emit(GenerationSuccess(imageUrl));
    } catch (e) {
      emit(GenerationError(e.toString()));
    }
  }
}
