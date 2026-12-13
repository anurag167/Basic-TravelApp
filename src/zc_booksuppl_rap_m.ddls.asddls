@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Booking Suplement Projection View'
@Metadata.ignorePropagatedAnnotations: false
@Metadata.allowExtensions: true
define view entity ZC_BOOKSUPPL_RAP_M 
as projection on ZI_BOOKSUPPL_RAP_M
{
    key TravelId,
    key BookingId,
    key BookingSupplementId,
    SupplementId,
    Price,
    CurrencyCode,
    LastChangedAt,
    /* Associations */
    _Booking : redirected to parent ZC_BOOKING_RAP_M,
    _Supplement,
    _SupplementText,
    _Travel : redirected to ZC_TRAVEL_RAP_M
}
