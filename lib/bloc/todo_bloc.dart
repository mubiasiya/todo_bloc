import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:todo_list/models/ToDo.dart';

part 'todo_event.dart';

class TodoBloc extends Bloc<AddTodo, List<toDo>> {
  TodoBloc() : super([]) {
    on<AddTodo>((event, emit) {
      state.add(event.item);
      emit([...state]);
    });
  }
}
