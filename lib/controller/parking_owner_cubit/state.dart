abstract class ParkingPowerState{}

class ParkingPowerInitialState extends ParkingPowerState{}

class AddParkingPowerLoadingState extends ParkingPowerState{}
class AddParkingPowerSuccessState extends ParkingPowerState{}
class AddParkingPowerErrorState extends ParkingPowerState{
  final error;
  AddParkingPowerErrorState(this.error);
}
class GetParkingPowerLoadingState extends ParkingPowerState{}
class GetParkingPowerSuccessState extends ParkingPowerState{}
class GetParkingPowerErrorState extends ParkingPowerState{
  final error;
  GetParkingPowerErrorState(this.error);
}
