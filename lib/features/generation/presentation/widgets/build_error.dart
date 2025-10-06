import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../logic/generation_bloc.dart';

Widget buildError(BuildContext context, String message, String prompt) {
  return Center(
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          'Error: ${message.replaceFirst("Exception:", "").trim()}',
          textAlign: TextAlign.center,
          style: const TextStyle(color: Colors.red),
        ),
        const SizedBox(height: 20),
        FilledButton(
          onPressed: () {
            context.read<GenerationBloc>().add(GenerateRequested(prompt));
          },
          child: const Text('Retry'),
        ),
      ],
    ),
  );
}