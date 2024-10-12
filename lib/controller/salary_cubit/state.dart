abstract class SalaryState{}

class SalaryInitialState extends SalaryState{}

class AddSalaryLoadingState extends SalaryState{}
class AddSalarySuccessState extends SalaryState{}
class AddSalaryErrorState extends SalaryState{
  final error;
  AddSalaryErrorState(this.error);
}
class GetSalaryLoadingState extends SalaryState{}
class GetSalarySuccessState extends SalaryState{}
class GetSalaryErrorState extends SalaryState{
  final error;
  GetSalaryErrorState(this.error);
}
