@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'currencies'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_RAP_CURRENCY
  as select from zrap_currency
{
  key currency_code as Currency,
  name as Name
}
