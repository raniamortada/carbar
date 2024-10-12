abstract class EmployeeState{}

class EmployeeInitialState extends EmployeeState{}

class AddEmployeeLoadingState extends EmployeeState{}
class AddEmployeeSuccessState extends EmployeeState{}
class AddEmployeeErrorState extends EmployeeState{
  final error;
  AddEmployeeErrorState(this.error);
}
class GetEmployeeLoadingState extends EmployeeState{}
class GetEmployeeSuccessState extends EmployeeState{}
class GetEmployeeErrorState extends EmployeeState{
  final error;
  GetEmployeeErrorState(this.error);
}
