import 'package:intl/intl.dart';

import '../../../l10n/l10n.dart';
import '../../library/application/annual_game_log.dart';
import '../domain/statistics_models.dart';

enum RecapFormat {
  horizontal(1920, 1080, '16:9', 'Horizontal'),
  vertical(1080, 1350, '4:5', 'Vertical'),
  story(1080, 1920, '9:16', 'Story');

  const RecapFormat(this.width, this.height, this.aspect, this.fileLabel);
  final int width;
  final int height;
  final String aspect;
  final String fileLabel;

  String label(AppLocalizations l) => switch (this) {
    horizontal => l.recapHorizontal,
    vertical => l.recapVertical,
    story => l.recapStory,
  };

  String filename(int year, int index, int total) {
    final number = (index + 1).toString().padLeft(
      total.toString().length.clamp(2, 10),
      '0',
    );
    final suffix = total > 1 ? '-$number' : '';
    return 'Backlog-Vault-Recap-$year-$fileLabel$suffix.png';
  }
}

typedef RecapGame = ({String title, String? cover});

/// Retains only poster content and the selected local media references.
class RecapDocument {
  RecapDocument._(this.year, this.games, this.summary, this.rating);

  factory RecapDocument(LibraryStatistics stats, AppLocalizations l) {
    final rows =
        stats.personalRecords.toList()
          ..sort(AnnualGameLogState.compareAnnualRows);
    final decimal = NumberFormat('0.0', l.localeName);
    String value(double? number) =>
        number == null ? l.statisticsUnavailable : decimal.format(number);
    final hours = value(stats.totalHours);
    return RecapDocument._(
      stats.year,
      List.unmodifiable([
        for (final row in rows)
          (title: row.title, cover: row.selectedCoverLocalPath),
      ]),
      [
        l.recapGames(stats.totalGames),
        l.recapFinished(stats.completedCount),
        stats.totalHours == null ? hours : '$hours h',
      ].join('  ·  '),
      value(stats.averageRating),
    );
  }
  final int year;
  final List<RecapGame> games;
  final String summary;
  final String rating;
}
