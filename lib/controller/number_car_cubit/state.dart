abstract class NumberCarState{}

class NumberCarInitialState extends NumberCarState{}

class AddNumberCarLoadingState extends NumberCarState{}
class AddNumberCarSuccessState extends NumberCarState{}
class AddNumberCarErrorState extends NumberCarState{
  final error;
  AddNumberCarErrorState(this.error);
}
class GetNumberCarLoadingState extends NumberCarState{}
class GetNumberCarSuccessState extends NumberCarState{}
class GetNumberCarErrorState extends NumberCarState{
  final error;
  GetNumberCarErrorState(this.error);
}
