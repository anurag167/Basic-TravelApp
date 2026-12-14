@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Booking Projection'
@Metadata.ignorePropagatedAnnotations: false
@Metadata.allowExtensions: true
define view entity ZC_BOOKING_RAP_M 
 as projection on ZI_BOOKING_RAP_M
{
    key TravelId,
    key BookingId,
    BookingDate,
    
    @ObjectModel.text.element: [ 'CustomerName' ]
    CustomerId,
    _Customer.LastName as CustomerName,
    
    @ObjectModel.text.element: [ 'CarrierName' ]
    CarrierId,
    _Carrier.Name as CarrierName,
    
    ConnectionId,
    FlightDate,
    FlightPrice,
    CurrencyCode,
    
    @ObjectModel.text.element: [ 'BookibgStatusText' ]
    BookingStatus,
    _Booking_status._Text.Text as BookibgStatusText :localized,
    
    LastChangedAt,
    /* Associations */
    _BookingSuppl : redirected to composition child ZC_BOOKSUPPL_RAP_M,
    _Booking_status,
    _Carrier,
    _Connection,
    _Customer,
    _Travel: redirected to parent ZC_TRAVEL_RAP_M
}
