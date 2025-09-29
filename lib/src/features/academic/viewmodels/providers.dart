import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../timetable_repository.dart';
import '../announcements_repository.dart';
import '../faculty_repository.dart';
import '../results_repository.dart';
import 'timetable_viewmodel.dart';
import 'announcements_viewmodel.dart';
import 'faculty_viewmodel.dart';
import 'results_viewmodel.dart';

// Repository providers
final timetableRepositoryProvider = Provider((ref) => TimetableRepository());
final announcementsRepositoryProvider = Provider(
  (ref) => AnnouncementsRepository(),
);
final facultyRepositoryProvider = Provider((ref) => FacultyRepository());
final resultsRepositoryProvider = Provider((ref) => ResultsRepository());

// ViewModel providers
final timetableViewModelProvider =
    StateNotifierProvider<TimetableViewModel, TimetableState>(
      (ref) => TimetableViewModel(ref.read(timetableRepositoryProvider)),
    );
final announcementsViewModelProvider =
    StateNotifierProvider<AnnouncementsViewModel, AnnouncementsState>(
      (ref) =>
          AnnouncementsViewModel(ref.read(announcementsRepositoryProvider)),
    );
final facultyViewModelProvider =
    StateNotifierProvider<FacultyViewModel, FacultyState>(
      (ref) => FacultyViewModel(ref.read(facultyRepositoryProvider)),
    );
final resultsViewModelProvider =
    StateNotifierProvider<ResultsViewModel, ResultsState>(
      (ref) => ResultsViewModel(ref.read(resultsRepositoryProvider)),
    );
