abstract class IssuanceState{}

class IssuanceInitialState extends IssuanceState{}

class AddIssuanceLoadingState extends IssuanceState{}
class AddIssuanceSuccessState extends IssuanceState{}
class AddIssuanceErrorState extends IssuanceState{
  final error;
  AddIssuanceErrorState(this.error);
}
class GetIssuanceLoadingState extends IssuanceState{}
class GetIssuanceSuccessState extends IssuanceState{}
class GetIssuanceErrorState extends IssuanceState{
  final error;
  GetIssuanceErrorState(this.error);
}
