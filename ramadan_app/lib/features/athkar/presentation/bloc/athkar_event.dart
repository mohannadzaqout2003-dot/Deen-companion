import 'package:equatable/equatable.dart';

sealed class AthkarEvent extends Equatable {
  const AthkarEvent();
  @override
  List<Object?> get props => [];
}

class AthkarStarted extends AthkarEvent {}

class AthkarSelectCategory extends AthkarEvent {
  final String categoryId;
  final String title;
  const AthkarSelectCategory({required this.categoryId, required this.title});

  @override
  List<Object?> get props => [categoryId, title];
}

class AthkarItemsUpdated extends AthkarEvent {
  final List<Map<String, dynamic>> items;
  const AthkarItemsUpdated(this.items);

  @override
  List<Object?> get props => [items];
}

class AthkarItemsFailed extends AthkarEvent {
  final String message;
  const AthkarItemsFailed(this.message);

  @override
  List<Object?> get props => [message];
}
