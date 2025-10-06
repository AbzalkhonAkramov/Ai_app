import 'dart:async';
import 'dart:math';

class MockApi {
  Future<String> generate(String prompt) async {
    await Future.delayed(Duration(seconds: 2 + Random().nextInt(2)));
    // 2–3 secund delay

    final isSuccess = Random().nextBool();
    // 50% chance of getting success
    if (!isSuccess) {
      throw Exception("Generation failed. Please try again.");
    }

    // Return image placeholder URL (you can use an asset or network)
    return 'assets/images/img.png';
  }
}
