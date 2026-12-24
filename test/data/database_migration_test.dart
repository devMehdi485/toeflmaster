import 'dart:io';

import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:toefl_master/data/database.dart';

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;

  test('a Phase 2 database (version 2) gains the analysis tables', () async {
    final dir = Directory.systemTemp.createTempSync('toefl_db');
    addTearDown(() => dir.deleteSync(recursive: true));
    final file = File('${dir.path}/app.sqlite');

    // A version 2 database: today's schema without the analysis tables.
    final v2 = AppDatabase(NativeDatabase(file));
    await v2.customSelect('SELECT 1').get();
    await v2.customStatement('DROP TABLE analysis_entries');
    await v2.customStatement('DROP TABLE analysis_groups');
    await v2.customStatement('PRAGMA user_version = 2');
    await v2.close();

    final db = AppDatabase(NativeDatabase(file));
    addTearDown(db.close);
    final now = DateTime.utc(2026, 12, 23, 9);
    await db.saveAnalysis(
      AnalysisEntriesCompanion.insert(
        id: '7f7c1e2a-0000-4000-8000-000000000001',
        taskType: 'writeEmail',
        purpose: 'practice',
        recordJson: '{}',
        requestJson: '{}',
        devicePrompt: '',
        defaultReformulation: '',
        fallbackJson: '{}',
        stage: 'preparing',
        engine: 'server',
        createdAt: now,
        updatedAt: now,
      ),
    );
    await db.saveAnalysisGroup(
      AnalysisGroupsCompanion.insert(
        id: 'g1',
        kind: 'diagnostic',
        payloadJson: '{}',
        createdAt: now,
      ),
    );
    expect(await db.recentAnalyses(), hasLength(1));
    expect(await db.openAnalysisGroups(), hasLength(1));
    final version = await db.customSelect('PRAGMA user_version').getSingle();
    expect(version.data.values.single, 3);
  });
}
