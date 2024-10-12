abstract class ReservationState{}

class ReservationInitialState extends ReservationState{}

class AddReservationLoadingState extends ReservationState{}
class AddReservationSuccessState extends ReservationState{}
class AddReservationErrorState extends ReservationState{
  final error;
  AddReservationErrorState(this.error);
}
class GetReservationLoadingState extends ReservationState{}
class GetReservationSuccessState extends ReservationState{}
class GetReservationErrorState extends ReservationState{
  final error;
  GetReservationErrorState(this.error);
}
