import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/mock_api.dart';
import '../../logic/generation_bloc.dart';
import '../widgets/build_error.dart';
import '../widgets/build_success.dart';

class ResultScreen extends StatelessWidget {
  final String prompt;

  const ResultScreen({super.key, required this.prompt});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => GenerationBloc(api: MockApi())..add(GenerateRequested(prompt)),
      child: _ResultView(prompt: prompt),
    );
  }
}

class _ResultView extends StatelessWidget {
  final String prompt;

  const _ResultView({required this.prompt});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Result'),
        centerTitle: true,
      ),
      body: BlocBuilder<GenerationBloc, GenerationState>(
        builder: (context, state) {
          if (state is GenerationLoading) {
            return const Center(child: CircularProgressIndicator.adaptive());
          }

          if (state is GenerationSuccess) {
            return buildSuccess(context, state.imageUrl, prompt);
          }

          if (state is GenerationError) {
            return buildError(context, state.message, prompt);
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }




}
