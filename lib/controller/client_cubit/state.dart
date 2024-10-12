abstract class ClientState{}

class ClientInitialState extends ClientState{}

class AddClientLoadingState extends ClientState{}
class AddClientSuccessState extends ClientState{}
class AddClientErrorState extends ClientState{
  final error;
  AddClientErrorState(this.error);
}
class GetClientLoadingState extends ClientState{}
class GetClientSuccessState extends ClientState{}
class GetClientErrorState extends ClientState{
  final error;
  GetClientErrorState(this.error);
}
