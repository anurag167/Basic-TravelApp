@EndUserText.label: 'Purchase Order PDF'
@ObjectModel.query.implementedBy: 'ABAP:ZCL_PO_PDF_QUERY'
define root custom entity ZCE_PO_PDF
{
  key PurchaseOrder : abap.char(10);

  @Semantics.largeObject: {
    mimeType: 'MimeType',
    fileName: 'FileName',
    acceptableMimeTypes: [ 'application/pdf' ],
    contentDispositionPreference: #INLINE
  }
  FormContent : abap.rawstring(0);

  @Semantics.mimeType: true
  MimeType : abap.char(80);

  FileName : abap.char(80);
}
