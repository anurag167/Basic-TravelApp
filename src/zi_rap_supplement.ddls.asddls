@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'supplement catalog'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_RAP_SUPPLEMENT
  as select from zrap_supplement
{
  key supplement_id as SupplementId,
  category as Category,
  @Semantics.amount.currencyCode: 'CurrencyCode'
  price as Price,
  currency_code as CurrencyCode
}
