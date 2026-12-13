@EndUserText.label: 'Purchase Orders with Forms'
@AccessControl.authorizationCheck: #NOT_REQUIRED
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZC_PO_FORM_LIST
  as select from ZI_PO_DEMO_HDR
{
  @UI.lineItem: [{ position: 10, label: 'PO Number' }]
  @UI.selectionField: [{ position: 10 }]
  key PurchaseOrder,

  @UI.lineItem: [{ position: 20, label: 'PO Date' }]
  PurchaseOrderDate,

  @UI.lineItem: [{ position: 30, label: 'Supplier' }]
  SupplierName,

  @UI.lineItem: [{ position: 40, label: 'Grand Total' }]
  @Semantics.amount.currencyCode: 'DocumentCurrency'
  GrossAmount,

  DocumentCurrency,

  @UI.lineItem: [{
    position: 50,
    label: 'Forms',
    type: #WITH_URL,
    url: 'FormUrl'
  }]
  cast( 'View PDF' as abap.char(10) ) as Forms,

  concat(
    '/sap/opu/odata4/sap/zui_po_pdf_o4/srvd_a2x/sap/zui_po_pdf_api/0001/POForms(''',
    concat( PurchaseOrder, ''')/FormContent?sap-client=080' )
  ) as FormUrl
}
