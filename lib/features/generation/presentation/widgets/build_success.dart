import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../logic/generation_bloc.dart';

Widget buildSuccess(BuildContext context, String imageUrl, String prompt) {
  return AnimatedSwitcher(
    duration: const Duration(milliseconds: 500),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 300,
          height: 200,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            image: DecorationImage(
              image: AssetImage(imageUrl),
              fit: BoxFit.cover,
            ),
          ),
        ),
        const SizedBox(height: 20),
        Text(
          '"$prompt"',
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 30),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            FilledButton(
              onPressed: () {
                context.read<GenerationBloc>().add(GenerateRequested(prompt));
              },
              child: const Text('Try another'),
            ),
            OutlinedButton(
              onPressed: () {
                context.go('/', extra: prompt);
              },
              child: const Text('New prompt'),
            ),
          ],
        ),
      ],
    ),
  );
}
