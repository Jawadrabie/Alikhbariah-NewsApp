import 'package:flutter_test/flutter_test.dart';
import 'package:newsappjs/features/media/presentation/controllers/in_app_video_controller.dart';

void main() {
  const id = 'dQw4w9WgXcQ';
  for (final url in [
    'https://www.youtube.com/watch?v=$id',
    'https://www.youtube.com/watch?v=$id&t=30s',
    'https://youtu.be/$id?si=abc',
    'https://www.youtube.com/embed/$id',
    'https://youtube.com/shorts/$id',
    'https://www.youtube.com/live/$id?feature=share',
  ]) {
    test('reads the video id from $url', () {
      expect(InAppVideoController.extractYoutubeId(url), id);
    });
  }

  test('returns null when there is no video', () {
    expect(InAppVideoController.extractYoutubeId('https://www.youtube.com/@channel'), isNull);
    expect(InAppVideoController.extractYoutubeId('not a url'), isNull);
  });
}
