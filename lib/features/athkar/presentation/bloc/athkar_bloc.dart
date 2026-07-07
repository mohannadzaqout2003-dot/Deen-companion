import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'athkar_event.dart';
import 'athkar_state.dart';

class AthkarBloc extends Bloc<AthkarEvent, AthkarState> {
final dynamic repo;
  StreamSubscription? _itemsSub;

  AthkarBloc({required this.repo}) : super(const AthkarState()) {
    on<AthkarStarted>(_onStarted);
    on<AthkarSelectCategory>(_onSelectCategory);
    on<AthkarItemsUpdated>(_onItemsUpdated);
    on<AthkarItemsFailed>(_onItemsFailed);
  }

  Future<void> _onStarted(AthkarStarted event, Emitter<AthkarState> emit) async {
    emit(state.copyWith(loading: true, error: null));

    try {
      final cats = await repo.fetchCategories();

      String selectedId = state.selectedCategoryId;
      String selectedTitle = state.selectedCategoryTitle;

      if (selectedId.isEmpty && cats.isNotEmpty) {
        selectedId = (cats.first['id'] ?? '') as String;
        selectedTitle = (cats.first['title'] ?? 'الأذكار') as String;
      }

      emit(state.copyWith(
        loading: false,
        categories: cats,
        selectedCategoryId: selectedId,
        selectedCategoryTitle: selectedTitle,
      ));

      if (selectedId.isNotEmpty) {
        _listenItems(selectedId);
      }
    } catch (e) {
      emit(state.copyWith(loading: false, error: e.toString()));
    }
  }

  void _onSelectCategory(AthkarSelectCategory event, Emitter<AthkarState> emit) {
    emit(state.copyWith(
      selectedCategoryId: event.categoryId,
      selectedCategoryTitle: event.title,
      itemsLoading: true,
      items: const [],
      error: null,
    ));

    _listenItems(event.categoryId);
  }

  void _listenItems(String categoryId) {
    _itemsSub?.cancel();
    _itemsSub = repo.streamItems(categoryId).listen(
      (items) => add(AthkarItemsUpdated(items)),
      onError: (e) => add(AthkarItemsFailed(e.toString())),
    );
  }

  void _onItemsUpdated(AthkarItemsUpdated event, Emitter<AthkarState> emit) {
    emit(state.copyWith(
      itemsLoading: false,
      items: event.items,
      error: null,
    ));
  }

  void _onItemsFailed(AthkarItemsFailed event, Emitter<AthkarState> emit) {
    emit(state.copyWith(itemsLoading: false, error: event.message));
  }

  @override
  Future<void> close() {
    _itemsSub?.cancel();
    return super.close();
  }
}
