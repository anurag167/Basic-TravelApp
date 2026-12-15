@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Booking persistence'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_BOOKING_RAP_M
  as select from zbooking_rap_m
  composition [0..*] of ZI_BOOKSUPPL_RAP_M as _BookingSuppl
  
  association to parent ZI_TRAVEL_RAP_M as _Travel
    on $projection.TravelId = _Travel.TravelId
    
  association [0..1] to ZI_RAP_CARRIER as _Carrier
    on $projection.CarrierId = _Carrier.AirlineId
    
  association [0..1] to ZI_RAP_CUSTOMER as _Customer
    on $projection.CustomerId = _Customer.CustomerId
    
  association [0..1] to ZI_RAP_CONNECTION as _Connection
    on  $projection.CarrierId = _Connection.AirlineId
    and $projection.ConnectionId = _Connection.ConnectionId
    
  association [0..1] to ZI_RAP_BOOKING_STATUS as _Booking_status
    on $projection.BookingStatus = _Booking_status.BookingStatus
{
  key travel_id as TravelId,
  key booking_id as BookingId,
  booking_date as BookingDate,
  customer_id as CustomerId,
  carrier_id as CarrierId,
  connection_id as ConnectionId,
  flight_date as FlightDate,
  
  @Semantics.amount.currencyCode: 'CurrencyCode'
  flight_price as FlightPrice,
  
  currency_code as CurrencyCode,
  booking_status as BookingStatus,
  
  @Semantics.systemDateTime.localInstanceLastChangedAt: true
  last_changed_at as LastChangedAt,
  
//  cast( get_numeric_value( flight_price ) as abap.dec( 17, 2 ) )
//  as FlightPriceDisplay,
  
  _Carrier,
  _Customer,
  _Connection,
  _Booking_status,
  _Travel,
  _BookingSuppl
}
