abstract class CustomerAccountState{}

class CustomerAccountInitialState extends CustomerAccountState{}

class AddCustomerAccountLoadingState extends CustomerAccountState{}
class AddCustomerAccountSuccessState extends CustomerAccountState{}
class AddCustomerAccountErrorState extends CustomerAccountState{
  final error;
  AddCustomerAccountErrorState(this.error);
}
class GetCustomerAccountLoadingState extends CustomerAccountState{}
class GetCustomerAccountSuccessState extends CustomerAccountState{}
class GetCustomerAccountErrorState extends CustomerAccountState{
  final error;
  GetCustomerAccountErrorState(this.error);
}
