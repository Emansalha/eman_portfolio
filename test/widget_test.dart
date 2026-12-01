import 'package:flutter_test/flutter_test.dart';

import 'package:eman_portfolio/content.dart';

void main() {
  test('every text has English and Arabic', () {
    expect(S.aboutLead.of(false), isNotEmpty);
    expect(S.aboutLead.of(true), isNotEmpty);
    expect(journey.length, 4);
  });

  test('gallery images and demo videos are listed', () {
    expect(satrShots.where((s) => s.image.isNotEmpty), isNotEmpty);
    expect(demoVideos, isNotEmpty);
  });
}
