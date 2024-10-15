abstract class GarageState{}

class GarageInitialState extends GarageState{}

class AddGarageLoadingState extends GarageState{}
class AddGarageSuccessState extends GarageState{
  final garageId;
  AddGarageSuccessState(this.garageId);
}
class AddGarageErrorState extends GarageState{
  final error;
  AddGarageErrorState(this.error);
}
class GetGarageLoadingState extends GarageState{}
class GetGarageSuccessState extends GarageState{}
class GetGarageErrorState extends GarageState{
  final error;
  GetGarageErrorState(this.error);
}
