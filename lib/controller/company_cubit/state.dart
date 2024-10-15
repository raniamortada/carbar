abstract class CompanyState{}

class CompanyInitialState extends CompanyState{}

class AddCompanyLoadingState extends CompanyState{}
class AddCompanySuccessState extends CompanyState{}
class AddCompanyErrorState extends CompanyState{
  final error;
  AddCompanyErrorState(this.error);
}
class GetCompanyLoadingState extends CompanyState{}
class GetCompanySuccessState extends CompanyState{}
class GetCompanyErrorState extends CompanyState{
  final error;
  GetCompanyErrorState(this.error);
}
class GetCompanyTypeLoadingState extends CompanyState{}
class GetCompanyTypeSuccessState extends CompanyState{}
class GetCompanyTypeErrorState extends CompanyState{
  final error;
  GetCompanyTypeErrorState(this.error);
}
