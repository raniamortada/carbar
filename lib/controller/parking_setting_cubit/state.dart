abstract class ParkingSettingState{}

class ParkingSettingInitialState extends ParkingSettingState{}

class AddParkingSettingLoadingState extends ParkingSettingState{}
class AddParkingSettingSuccessState extends ParkingSettingState{}
class AddParkingSettingErrorState extends ParkingSettingState{
  final error;
  AddParkingSettingErrorState(this.error);
}
class GetParkingSettingLoadingState extends ParkingSettingState{}
class GetParkingSettingSuccessState extends ParkingSettingState{}
class GetParkingSettingErrorState extends ParkingSettingState{
  final error;
  GetParkingSettingErrorState(this.error);
}
