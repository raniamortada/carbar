abstract class ExpenseState{}

class ExpenseInitialState extends ExpenseState{}

class AddExpenseTypeLoadingState extends ExpenseState{}
class AddExpenseTypeSuccessState extends ExpenseState{}
class AddExpenseTypeErrorState extends ExpenseState{
  final error;
  AddExpenseTypeErrorState(this.error);
}
class GetExpenseTypeLoadingState extends ExpenseState{}
class GetExpenseTypeSuccessState extends ExpenseState{}
class GetExpenseTypeErrorState extends ExpenseState{
  final error;
  GetExpenseTypeErrorState(this.error);
}
class AddExpenseLoadingState extends ExpenseState{}
class AddExpenseSuccessState extends ExpenseState{}
class AddExpenseErrorState extends ExpenseState{
  final error;
  AddExpenseErrorState(this.error);
}
class AddCarExpenseLoadingState extends ExpenseState{}
class AddCarExpenseSuccessState extends ExpenseState{}
class AddCarExpenseErrorState extends ExpenseState{
  final error;
  AddCarExpenseErrorState(this.error);
}
class GetExpenseLoadingState extends ExpenseState{}
class GetExpenseSuccessState extends ExpenseState{}
class GetExpenseErrorState extends ExpenseState{
  final error;
  GetExpenseErrorState(this.error);
}
