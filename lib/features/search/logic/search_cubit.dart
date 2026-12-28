import 'package:cineplus/core/network/network_exceptions.dart';
import 'package:cineplus/core/utils/debouncer.dart';
import 'package:cineplus/features/search/data/repos/search_repo.dart';
import 'package:cineplus/features/search/logic/search_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SearchCubit extends Cubit<SearchState> {
  final SearchRepo _searchRepo;
  final Debouncer _debouncer = Debouncer();
  int _requestId = 0;

  SearchCubit(this._searchRepo) : super(const SearchInitial());

  void onQueryChanged(String query) {
    final trimmed = query.trim();

    if (trimmed.isEmpty) {
      _requestId++;
      _debouncer.dispose();
      emit(const SearchInitial());
      return;
    }

    _debouncer.run(() => searchMovies(trimmed));
  }

  Future<void> searchMovies(String query) async {
    final currentId = ++_requestId;
    emit(const SearchLoading());

    try {
      final movies = await _searchRepo.searchMovies(query);
      if (currentId != _requestId) return;
      emit(SearchSuccess(movies));
    } on NetworkException catch (e) {
      if (currentId != _requestId) return;
      emit(SearchError(e.message));
    } catch (e) {
      if (currentId != _requestId) return;
      emit(const SearchError('Something went wrong while searching.'));
    }
  }

  void clearSearch() {
    _requestId++;
    _debouncer.dispose();
    emit(const SearchInitial());
  }

  @override
  Future<void> close() {
    _requestId++;
    _debouncer.dispose();
    return super.close();
  }
}
