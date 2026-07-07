import 'package:equatable/equatable.dart';

class AthkarState extends Equatable {
  final bool loading;
  final List<Map<String, dynamic>> categories;

  final String selectedCategoryId;
  final String selectedCategoryTitle;

  final bool itemsLoading;
  final List<Map<String, dynamic>> items;

  final String? error;

  const AthkarState({
    this.loading = false,
    this.categories = const [],
    this.selectedCategoryId = '',
    this.selectedCategoryTitle = '',
    this.itemsLoading = false,
    this.items = const [],
    this.error,
  });

  AthkarState copyWith({
    bool? loading,
    List<Map<String, dynamic>>? categories,
    String? selectedCategoryId,
    String? selectedCategoryTitle,
    bool? itemsLoading,
    List<Map<String, dynamic>>? items,
    String? error,
  }) {
    return AthkarState(
      loading: loading ?? this.loading,
      categories: categories ?? this.categories,
      selectedCategoryId: selectedCategoryId ?? this.selectedCategoryId,
      selectedCategoryTitle: selectedCategoryTitle ?? this.selectedCategoryTitle,
      itemsLoading: itemsLoading ?? this.itemsLoading,
      items: items ?? this.items,
      error: error,
    );
  }

  @override
  List<Object?> get props => [
        loading,
        categories,
        selectedCategoryId,
        selectedCategoryTitle,
        itemsLoading,
        items,
        error,
      ];
}
