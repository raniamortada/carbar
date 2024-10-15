abstract class PartnerState{}

class PartnerInitialState extends PartnerState{}

class AddPartnerLoadingState extends PartnerState{}
class AddPartnerSuccessState extends PartnerState{}
class AddPartnerErrorState extends PartnerState{
  final error;
  AddPartnerErrorState(this.error);
}
class GetPartnerLoadingState extends PartnerState{}
class GetPartnerSuccessState extends PartnerState{}
class GetPartnerErrorState extends PartnerState{
  final error;
  GetPartnerErrorState(this.error);
}
