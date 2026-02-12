

import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:zomocook_user/bloc/job_list/job_list_service.dart';
import 'package:zomocook_user/bloc/job_list/job_list_states.dart';
import 'package:zomocook_user/utils/share_preference.dart';

import 'model/job_list_model.dart';

class JobListCubit extends Cubit<JobListStates> {
  JobListCubit() : super(JobListInitialState());

  JobListModel? _fullList;

  int _page = 1;
  final int _limit = 10;
  bool _isLastPage = false;
  bool _isLoadingMore = false;
  bool _hasMoreData = true;
  bool isLoading = false;
  String jobType = 'recommended';

  final List<Datum> _currentData = [];

  Map<String, String?> _currentFilters = {};

  List<Datum> _allLoadedData = [];
  List<Datum> _visibleData = [];
  bool _isSearching = false;

  // 🔹 Search-specific pagination
  String _currentSearchQuery = '';
  List<Datum> _searchResults = [];
  int _searchDisplayCount = 10; // How many search results to show initially
  bool _isSearchLastPage = false;

  // 🔹 Expose isLastPage for UI (checks both normal and search mode)
  bool get isLastPage => _isSearching ? _isSearchLastPage : _isLastPage;

  // 🔹 Check if currently in search mode
  bool get isSearchMode => _isSearching;

  /// INITIAL LOAD
  Future<void> jobList(
    BuildContext context,

    String? cityId,
    String? jobTypeId,
    String? jobCategoryId,
    String? jobPositionId,
    String? experienceRangeId,
    String? salaryRangeId,
  ) async {
    updateIsLoading(true, '');
    try {
      _page = 1;
      _isLastPage = false;
      _isLoadingMore = false;
      _currentData.clear();
      _isSearching = false;
      _currentSearchQuery = '';
      _searchDisplayCount = 10;
      _isSearchLastPage = false;

      _currentFilters = {

        'cityId': cityId,
        'jobTypeId': jobTypeId,
        'jobCategoryId': jobCategoryId,
        'jobPositionId': jobPositionId,
        'experienceRangeId': experienceRangeId,
        'salaryRangeId': salaryRangeId,
      };

      emit(JobListLoadingState());

      final response = await JobListService.jobListApi(
        context,

        cityId,
        jobTypeId,
        jobCategoryId,
        jobPositionId,
        experienceRangeId,
        salaryRangeId,
        _page,
        _limit,
        jobType,
      );

      if (response != null && response.status == true) {
        // 🔹 1. Clear old data (new search / refresh case)
        _allLoadedData.clear();
        _visibleData.clear();

        // 🔹 2. Add first page data
        _allLoadedData.addAll(response.data ?? []);

        // 🔹 3. Show same data in UI
        _visibleData = List.from(_allLoadedData);

        // 🔹 4. Update full list
        _fullList = response.copyWith(data: _visibleData);

        // 🔹 5. Pagination check
        _isLastPage = (response.data?.length ?? 0) < _limit;
        updateIsLoading(false, response.count.toString());
        emit(JobListSuccessState(jobListModel: _fullList!));
      } else {
        emit(JobListErrorState(err: response?.message ?? 'No jobs found'));
        updateIsLoading(false, '');
      }
    } catch (e) {
      emit(JobListErrorState(err: 'Failed to load jobs'));
      updateIsLoading(false, '');
    }
  }

  /// LOAD MORE
  Future<void> loadMoreJobs(BuildContext context) async {
    // 🔹 If searching, load more search results instead
    if (_isSearching) {
      _loadMoreSearchResults();
      return;
    }

    if (_isLastPage || _isLoadingMore || _fullList == null) return;

    _isLoadingMore = true;
    _page++;

    try {
      final response = await JobListService.jobListApi(
        context,

        _currentFilters['cityId'],
        _currentFilters['jobTypeId'],
        _currentFilters['jobCategoryId'],
        _currentFilters['jobPositionId'],
        _currentFilters['experienceRangeId'],
        _currentFilters['salaryRangeId'],
        _page,
        _limit,
        jobType,
      );

      if (response != null && response.status == true) {
        final newData = response.data ?? [];

        // 🔥 KEY PART
        if (newData.isEmpty) {
          _isLastPage = true;
          _page--;
          return; // 🔥 NO EMIT → NO CIRCULAR LOADER
        }

        _allLoadedData.addAll(newData);
        _visibleData = List.from(_allLoadedData);

        _fullList = _fullList!.copyWith(data: _visibleData);

        _hasMoreData = newData.length == _limit;
        _isLastPage = !_hasMoreData;

        emit(JobListSuccessState(jobListModel: _fullList!, isLoadMore: true));
      } else {
        _page--;
      }
    } catch (_) {
      _page--;
    } finally {
      _isLoadingMore = false;
    }
  }

  /// 🔹 LOAD MORE SEARCH RESULTS (PAGINATION FOR SEARCH)
  void _loadMoreSearchResults() {
    if (_isSearchLastPage || _searchResults.isEmpty) return;

    _searchDisplayCount += 10;

    // Check if we've reached the end
    if (_searchDisplayCount >= _searchResults.length) {
      _searchDisplayCount = _searchResults.length;
      _isSearchLastPage = true;
    }

    // Emit with paginated search results
    final paginatedResults = _searchResults.take(_searchDisplayCount).toList();

    emit(
      JobListSuccessState(
        jobListModel: _fullList!.copyWith(data: paginatedResults),
        isLoadMore: true,
      ),
    );
  }

  /// SEARCH (LOCAL) - WITH PAGINATION
  void searchJobs(String query) {
    if (_fullList == null) return;

    // 🔹 If query is empty, exit search mode
    if (query.trim().isEmpty) {
      _isSearching = false;
      _currentSearchQuery = '';
      _searchResults.clear();
      _searchDisplayCount = 10;
      _isSearchLastPage = false;
      _visibleData = List.from(_allLoadedData);

      emit(
        JobListSuccessState(
          jobListModel: _fullList!.copyWith(data: _visibleData),
        ),
      );
      return;
    }

    // 🔹 Enter search mode
    _isSearching = true;
    _currentSearchQuery = query;

    // 🔹 Filter all loaded data
    _searchResults = _allLoadedData.where((job) {
      final position = job.jobPosition?.toLowerCase() ?? '';
      final category = job.jobCategory?.toLowerCase() ?? '';
      final city = job.city?.toLowerCase() ?? '';
      final state = job.state?.toLowerCase() ?? '';
      final outlet = job.outletName?.toLowerCase() ?? '';

      final searchQuery = query.toLowerCase();

      return position.contains(searchQuery) ||
          category.contains(searchQuery) ||
          city.contains(searchQuery) ||
          state.contains(searchQuery) ||
          outlet.contains(searchQuery);
    }).toList();
    _searchDisplayCount = 10;
    _isSearchLastPage = _searchResults.length <= _searchDisplayCount;
    final paginatedResults = _searchResults.take(_searchDisplayCount).toList();

    emit(
      JobListSuccessState(
        jobListModel: _fullList!.copyWith(data: paginatedResults),
      ),
    );
  }

  void updateIsLoading(bool value, String count) {
    isLoading = value;
    if(jobType == 'recommended'){
      if (count.isNotEmpty) {
        SharePreference.setRecommendedCount = count;
      } else {
        SharePreference.setRecommendedCount = '0';
      }
    }
    else if(jobType == 'all'){
      if (count.isNotEmpty) {
        SharePreference.setAllJobCount = count;
      } else {
        SharePreference.setAllJobCount = '0';
      }
    }
    else if(jobType == 'saved'){
      if (count.isNotEmpty) {
        SharePreference.setSavedJobCount = count;
      } else {
        SharePreference.setSavedJobCount = '0';
      }
    }
    else{

    }
    emit(ChangeState());
  }

  void updateJoType(String value) {
    jobType = value;
    emit(ChangeState());
  }
  DateTime parseApiDateSafe(String date) {
    try {
      // Format 1: 2026-02-02 05:24 PM
      return DateFormat('yyyy-MM-dd hh:mm a').parse(date, true).toLocal();
    } catch (_) {}

    try {
      // Format 2: 2026-02-20 11:03:45
      return DateFormat('yyyy-MM-dd HH:mm:ss').parse(date, true).toLocal();
    } catch (_) {}

    try {
      // Format 3: 2026-02-20
      return DateFormat('yyyy-MM-dd').parse(date, true).toLocal();
    } catch (_) {}

    // Last fallback (never crash)
    return DateTime.now();
  }

  String getPostedTimeAgo(String createdAt) {
    final DateTime postTime = parseApiDateSafe(createdAt);
    final DateTime now = DateTime.now();

    final Duration diff = now.difference(postTime);

    if (diff.inDays == 0) {
      if (diff.inHours > 0) {
        return 'Posted ${diff.inHours} hour${diff.inHours > 1 ? 's' : ''} ago';
      } else if (diff.inMinutes > 0) {
        return 'Posted ${diff.inMinutes} min ago';
      } else {
        return 'Posted just now';
      }
    } else {
      return 'Posted ${diff.inDays} day${diff.inDays > 1 ? 's' : ''} ago';
    }
  }
  String formatToDDMMYYYY(String createdAt) {
    final DateTime date = parseApiDateSafe(createdAt);
    final format = DateFormat('dd-MM-yyyy');
    return format.format(date);
  }

}
