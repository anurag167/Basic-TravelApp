@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Child CDS view on PO Item Table'
@Metadata.ignorePropagatedAnnotations: true

define view entity ZI_PO_DEMO_ITM
  as select from zpo_demo_itm

  association to parent ZI_PO_DEMO_HDR as _Header
    on $projection.PurchaseOrder = _Header.PurchaseOrder
{
  key purchase_order        as PurchaseOrder,
  key purchase_order_item   as PurchaseOrderItem,
      serial_no             as SerialNumber,
      material              as Material,
      material_text         as PurchaseOrderItemText,
      hsn_sac               as HSNSAC,
      mfg_date              as ManufacturingDate,
      expiry_date           as ExpiryDate,

      unit                  as OrderUnit,
      @Semantics.quantity.unitOfMeasure: 'OrderUnit'
      quantity              as OrderQuantity,

      currency              as DocumentCurrency,
      @Semantics.amount.currencyCode: 'DocumentCurrency'
      unit_price            as UnitPrice,
      @Semantics.amount.currencyCode: 'DocumentCurrency'
      line_amount           as LineAmount,
      discount_rate         as DiscountRate,
      @Semantics.amount.currencyCode: 'DocumentCurrency'
      discount_amount       as DiscountAmount,
      @Semantics.amount.currencyCode: 'DocumentCurrency'
      net_amount            as NetAmount,

      ugst_rate             as UGSTRate,
      cgst_rate             as CGSTRate,
      sgst_rate             as SGSTRate,
      igst_rate             as IGSTRate,

      @Semantics.amount.currencyCode: 'DocumentCurrency'
      ugst_amount           as UGSTAmount,
      @Semantics.amount.currencyCode: 'DocumentCurrency'
      cgst_amount           as CGSTAmount,
      @Semantics.amount.currencyCode: 'DocumentCurrency'
      sgst_amount           as SGSTAmount,
      @Semantics.amount.currencyCode: 'DocumentCurrency'
      igst_amount           as IGSTAmount,

      @Semantics.amount.currencyCode: 'DocumentCurrency'
      other_charges         as OtherCharges,
      @Semantics.amount.currencyCode: 'DocumentCurrency'
      gross_amount          as GrossAmount,

      _Header
}
