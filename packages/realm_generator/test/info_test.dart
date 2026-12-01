import 'dart:io';

import 'package:term_glyph/term_glyph.dart';
import 'package:test/test.dart';

import 'test_util.dart';

void main() async {
  const directory = 'test/info_test_data';
  ascii = false; // force unicode glyphs

  await for (final infoFile in Directory(directory).list(recursive: true).where((f) => f.path.endsWith('.expected')).cast<File>()) {
    final sourceFile = File(infoFile.path.replaceFirst('.expected', '.dart'));
    String? firstLog;
    testCompile(
      'log from compile $sourceFile',
      sourceFile,
      completion(predicate((_) {
        return firstLog?.normalizeLineEndings() == infoFile.readAsStringSync().normalizeLineEndings();
      })),
      onLog: (record) {
        // build_runner 2.16+ logs builder messages with an empty logger name
        // under a "  <builder> on <input>:" line. Strip that line, skip
        // source_gen's "Running <generator>" line, and rebuild the
        // "[LEVEL] testBuilder: message" shape the goldens use.
        final envelope = _builderLogEnvelope.firstMatch(record.message);
        if (firstLog == null && envelope != null) {
          final message = record.message.substring(envelope.end);
          if (!message.startsWith('Running ')) {
            firstLog = '[${record.level.name}] testBuilder: $message';
          }
        }
      },
    );
  }
}

final _builderLogEnvelope = RegExp(r'^\s*\S+ on \S+:\n');
