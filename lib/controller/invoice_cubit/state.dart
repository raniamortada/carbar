abstract class InvoiceState{}

class InvoiceInitialState extends InvoiceState{}

class AddInvoiceLoadingState extends InvoiceState{}
class AddInvoiceSuccessState extends InvoiceState{}
class AddInvoiceErrorState extends InvoiceState{
  final error;
  AddInvoiceErrorState(this.error);
}
class GetInvoiceLoadingState extends InvoiceState{}
class GetInvoiceSuccessState extends InvoiceState{}
class GetInvoiceErrorState extends InvoiceState{
  final error;
  GetInvoiceErrorState(this.error);
}
