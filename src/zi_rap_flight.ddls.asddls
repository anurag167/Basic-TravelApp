@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'dated flights'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_RAP_FLIGHT
  as select from zrap_flight
{
  key carrier_id as AirlineId,
  key connection_id as ConnectionId,
  key flight_date as FlightDate,
  @Semantics.amount.currencyCode: 'CurrencyCode'
  flight_price as FlightPrice,
  currency_code as CurrencyCode
}
