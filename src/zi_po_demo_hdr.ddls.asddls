@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Root View for PO header Data'
@ObjectModel.supportedCapabilities: [ #OUTPUT_FORM_DATA_PROVIDER ]
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_PO_DEMO_HDR 
      as select from zpo_demo_hdr
      composition [0..*] of ZI_PO_DEMO_ITM as _Items
{
  key purchase_order        as PurchaseOrder,
      purchase_order_date   as PurchaseOrderDate,
      po_release_date       as POReleaseDate,
      amendment_no          as AmendmentNumber,
      amendment_date        as AmendmentDate,
      rfq_number            as RFQNumber,
      pr_number             as PRNumber,

      supplier              as Supplier,
      supplier_name         as SupplierName,
      supplier_address      as SupplierAddress,
      supplier_street2      as SupplierStreet2,
      supplier_street3      as SupplierStreet3,
      supplier_floor        as SupplierFloor,
      supplier_city         as SupplierCity,
      supplier_state        as SupplierState,
      supplier_postcode     as SupplierPostalCode,
      supplier_country      as SupplierCountry,
      supplier_pan          as SupplierPAN,
      supplier_gstin        as SupplierGSTIN,
      supplier_drug_lic1    as SupplierDrugLicence1,
      supplier_drug_lic2    as SupplierDrugLicence2,

      deliver_to            as DeliverTo,
      delivery_address      as DeliveryAddress,
      delivery_street2      as DeliveryStreet2,
      delivery_city         as DeliveryCity,
      delivery_state        as DeliveryState,
      delivery_postcode     as DeliveryPostalCode,
      delivery_country      as DeliveryCountry,
      delivery_pan          as DeliveryPAN,
      delivery_gstin        as DeliveryGSTIN,
      delivery_drug_lic1    as DeliveryDrugLicence1,
      delivery_drug_lic2    as DeliveryDrugLicence2,

      invoice_to            as InvoiceTo,
      billing_address       as BillingAddress,
      billing_street2       as BillingStreet2,
      billing_city          as BillingCity,
      billing_state         as BillingState,
      billing_postcode      as BillingPostalCode,
      billing_country       as BillingCountry,
      billing_pan           as BillingPAN,
      billing_gstin         as BillingGSTIN,
      billing_drug_lic1     as BillingDrugLicence1,
      billing_drug_lic2     as BillingDrugLicence2,

      insurance_policy_no   as InsurancePolicyNumber,
      insurance_valid_from  as InsuranceValidFrom,
      insurance_valid_to    as InsuranceValidTo,
      insurance_number      as InsuranceNumber,
      transporter_name      as TransporterName,
      payment_terms         as PaymentTerms,
      freight_terms         as FreightTerms,

      currency              as DocumentCurrency,
      @Semantics.amount.currencyCode: 'DocumentCurrency'
      net_amount            as NetAmount,
      @Semantics.amount.currencyCode: 'DocumentCurrency'
      freight_amount        as FreightAmount,
      @Semantics.amount.currencyCode: 'DocumentCurrency'
      gst_amount            as GSTAmount,
      @Semantics.amount.currencyCode: 'DocumentCurrency'
      gross_amount          as GrossAmount,
      total_in_words        as GrandTotalInWords,

      created_by            as CreatedByUser,
      prepared_by_company   as PreparedByCompany,
      approved_by           as ApprovedBy,
      accepted_by           as AcceptedBy,
      term_01               as Term01,
      term_02               as Term02,
      term_03               as Term03,
      term_04               as Term04,
      term_05               as Term05,
      term_06               as Term06,
      term_07               as Term07,
      term_08               as Term08,
      _Items
}
