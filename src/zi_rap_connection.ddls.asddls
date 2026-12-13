@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'airline routes'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_RAP_CONNECTION
  as select from zrap_connection
{
  key carrier_id as AirlineId,
  key connection_id as ConnectionId,
  airport_from as AirportFromId,
  airport_to as AirportToId
}
