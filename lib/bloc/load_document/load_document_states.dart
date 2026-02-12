import 'load_document_model.dart';

abstract class LoadDocumentStates {}

class LoadDocumentInitial extends LoadDocumentStates {}

class LoadDocumentLoading extends LoadDocumentStates {}

class LoadDocumentSuccess extends LoadDocumentStates {
  final LoadDocumentModel loadDocumentModel;

  LoadDocumentSuccess({required this.loadDocumentModel});
}

class LoadDocumentError extends LoadDocumentStates {
  final String err;

  LoadDocumentError({required this.err});
}
