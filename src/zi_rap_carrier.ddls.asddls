@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'airlines'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_RAP_CARRIER
  as select from zrap_carrier
{
  key carrier_id as AirlineId,
  name as Name,
  currency_code as CurrencyCode
}
