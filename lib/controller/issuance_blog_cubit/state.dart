abstract class IssuanceState{}

class IssuanceInitialState extends IssuanceState{}

class AddIssuanceBlogLoadingState extends IssuanceState{}
class AddIssuanceBlogSuccessState extends IssuanceState{}
class AddIssuanceBlogErrorState extends IssuanceState{
  final error;
  AddIssuanceBlogErrorState(this.error);
}
class GetIssuanceBlogLoadingState extends IssuanceState{}
class GetIssuanceBlogSuccessState extends IssuanceState{}
class GetIssuanceBlogErrorState extends IssuanceState{
  final error;
  GetIssuanceBlogErrorState(this.error);
}
