import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../app_database.dart';
import '../mappers/serialization_mappers.dart';

class ExerciseCatalogSeeder {
  ExerciseCatalogSeeder(this._database);

  final AppDatabase _database;
  final Uuid _uuid = const Uuid();

  Future<void> seedStarterCatalog() async {
    final countExpression = _database.exerciseCatalogEntries.id.count();
    final countQuery = _database.selectOnly(_database.exerciseCatalogEntries)
      ..addColumns([countExpression]);

    final existingCount = await countQuery
        .map((row) => row.read(countExpression) ?? 0)
        .getSingle();

    if (existingCount > 0) {
      return;
    }

    final nowMs = DateTime.now().millisecondsSinceEpoch;
    final entries = _starterExercises
        .map(
          (entry) => ExerciseCatalogEntriesCompanion.insert(
            id: _uuid.v4(),
            slug: entry.slug,
            name: entry.name,
            primaryMuscle: entry.primaryMuscle,
            secondaryMusclesJson: encodeStringList(entry.secondaryMuscles),
            equipment: entry.equipment,
            movementPattern: entry.movementPattern,
            instructions: entry.instructions,
            isCustom: const Value(false),
            createdAt: nowMs,
            updatedAt: nowMs,
          ),
        )
        .toList(growable: false);

    await _database.batch((batch) {
      batch.insertAll(
        _database.exerciseCatalogEntries,
        entries,
        mode: InsertMode.insertOrIgnore,
      );
    });
  }
}

class _SeedExercise {
  const _SeedExercise({
    required this.slug,
    required this.name,
    required this.primaryMuscle,
    required this.secondaryMuscles,
    required this.equipment,
    required this.movementPattern,
    required this.instructions,
  });

  final String slug;
  final String name;
  final String primaryMuscle;
  final List<String> secondaryMuscles;
  final String equipment;
  final String movementPattern;
  final String instructions;
}

const List<_SeedExercise> _starterExercises = <_SeedExercise>[
  _SeedExercise(
    slug: 'barbell-back-squat',
    name: 'Barbell Back Squat',
    primaryMuscle: 'Quadriceps',
    secondaryMuscles: ['Glutes', 'Hamstrings', 'Core'],
    equipment: 'Barbell',
    movementPattern: 'Squat',
    instructions:
        'Brace the core, keep chest up, squat to depth, and drive through mid-foot.',
  ),
  _SeedExercise(
    slug: 'barbell-bench-press',
    name: 'Barbell Bench Press',
    primaryMuscle: 'Chest',
    secondaryMuscles: ['Triceps', 'Front Delts'],
    equipment: 'Barbell',
    movementPattern: 'Horizontal Push',
    instructions:
        'Set shoulders down and back, lower with control to sternum, press up powerfully.',
  ),
  _SeedExercise(
    slug: 'conventional-deadlift',
    name: 'Conventional Deadlift',
    primaryMuscle: 'Posterior Chain',
    secondaryMuscles: ['Hamstrings', 'Glutes', 'Lats'],
    equipment: 'Barbell',
    movementPattern: 'Hinge',
    instructions:
        'Hinge at hips, keep spine neutral, pull bar close to body, and stand tall.',
  ),
  _SeedExercise(
    slug: 'overhead-press',
    name: 'Standing Overhead Press',
    primaryMuscle: 'Shoulders',
    secondaryMuscles: ['Triceps', 'Upper Chest', 'Core'],
    equipment: 'Barbell',
    movementPattern: 'Vertical Push',
    instructions:
        'Brace abs and glutes, press bar overhead in a straight line, lockout softly.',
  ),
  _SeedExercise(
    slug: 'pull-up',
    name: 'Pull-up',
    primaryMuscle: 'Lats',
    secondaryMuscles: ['Biceps', 'Mid Back'],
    equipment: 'Pull-up Bar',
    movementPattern: 'Vertical Pull',
    instructions:
        'Start from dead hang, pull elbows down, and control the descent.',
  ),
  _SeedExercise(
    slug: 'barbell-row',
    name: 'Bent-over Barbell Row',
    primaryMuscle: 'Mid Back',
    secondaryMuscles: ['Lats', 'Biceps', 'Rear Delts'],
    equipment: 'Barbell',
    movementPattern: 'Horizontal Pull',
    instructions:
        'Maintain hinged torso, pull bar to lower ribs, and avoid shrugging shoulders.',
  ),
  _SeedExercise(
    slug: 'walking-lunge',
    name: 'Walking Lunge',
    primaryMuscle: 'Quadriceps',
    secondaryMuscles: ['Glutes', 'Hamstrings', 'Core'],
    equipment: 'Dumbbell',
    movementPattern: 'Lunge',
    instructions:
        'Step forward, lower with balance, keep torso upright, and push through front leg.',
  ),
  _SeedExercise(
    slug: 'romanian-deadlift',
    name: 'Romanian Deadlift',
    primaryMuscle: 'Hamstrings',
    secondaryMuscles: ['Glutes', 'Lower Back'],
    equipment: 'Barbell',
    movementPattern: 'Hinge',
    instructions:
        'Hinge hips back with soft knees, feel hamstring stretch, then return to standing.',
  ),
  _SeedExercise(
    slug: 'dumbbell-incline-press',
    name: 'Dumbbell Incline Press',
    primaryMuscle: 'Upper Chest',
    secondaryMuscles: ['Triceps', 'Front Delts'],
    equipment: 'Dumbbell',
    movementPattern: 'Horizontal Push',
    instructions:
        'Press dumbbells upward and slightly inward while controlling elbow path.',
  ),
  _SeedExercise(
    slug: 'lat-pulldown',
    name: 'Lat Pulldown',
    primaryMuscle: 'Lats',
    secondaryMuscles: ['Biceps', 'Mid Back'],
    equipment: 'Cable',
    movementPattern: 'Vertical Pull',
    instructions:
        'Pull bar to upper chest, keep torso steady, and allow full stretch at top.',
  ),
  _SeedExercise(
    slug: 'leg-press',
    name: 'Leg Press',
    primaryMuscle: 'Quadriceps',
    secondaryMuscles: ['Glutes'],
    equipment: 'Machine',
    movementPattern: 'Squat',
    instructions:
        'Lower sled under control, maintain neutral pelvis, and drive through full foot.',
  ),
  _SeedExercise(
    slug: 'seated-cable-row',
    name: 'Seated Cable Row',
    primaryMuscle: 'Mid Back',
    secondaryMuscles: ['Lats', 'Biceps', 'Rear Delts'],
    equipment: 'Cable',
    movementPattern: 'Horizontal Pull',
    instructions:
        'Keep chest tall, pull handle to torso, and squeeze shoulder blades together.',
  ),
  _SeedExercise(
    slug: 'hip-thrust',
    name: 'Barbell Hip Thrust',
    primaryMuscle: 'Glutes',
    secondaryMuscles: ['Hamstrings', 'Core'],
    equipment: 'Barbell',
    movementPattern: 'Hip Extension',
    instructions:
        'Drive hips upward, hold a brief squeeze at top, and avoid overextending lower back.',
  ),
  _SeedExercise(
    slug: 'cable-face-pull',
    name: 'Cable Face Pull',
    primaryMuscle: 'Rear Delts',
    secondaryMuscles: ['Mid Traps', 'Rotator Cuff'],
    equipment: 'Cable',
    movementPattern: 'Horizontal Pull',
    instructions:
        'Pull rope toward face with elbows high, focusing on rear shoulder contraction.',
  ),
  _SeedExercise(
    slug: 'plank',
    name: 'Forearm Plank',
    primaryMuscle: 'Core',
    secondaryMuscles: ['Glutes', 'Shoulders'],
    equipment: 'Bodyweight',
    movementPattern: 'Core Stability',
    instructions:
        'Keep a straight line from head to heels and brace core through the hold.',
  ),
];
