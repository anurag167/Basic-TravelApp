@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Booking Supplement persistence'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_BOOKSUPPL_RAP_M
  as select from zbooksupp_rap_m
  
  association to parent ZI_BOOKING_RAP_M as _Booking
    on  $projection.TravelId = _Booking.TravelId
    and $projection.BookingId = _Booking.BookingId
    
  association [0..1] to ZI_TRAVEL_RAP_M as _Travel
    on $projection.TravelId = _Travel.TravelId
    
  association [0..1] to ZI_RAP_SUPPLEMENT as _Supplement
    on $projection.SupplementId = _Supplement.SupplementId
    
  association [0..*] to ZI_RAP_SUPPTEXT as _SupplementText
    on $projection.SupplementId = _SupplementText.SupplementId
{
  key travel_id as TravelId,
  key booking_id as BookingId,
  key booking_supplement_id as BookingSupplementId,
  supplement_id as SupplementId,
  
  @Semantics.amount.currencyCode: 'CurrencyCode'
  price as Price,
  
  currency_code as CurrencyCode,
  
  @Semantics.systemDateTime.localInstanceLastChangedAt: true
  last_changed_at as LastChangedAt,
  
  _Supplement,
  _SupplementText,
  _Booking,
  _Travel
}
