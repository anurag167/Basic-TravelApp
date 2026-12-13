@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'travel and booking codes'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_RAP_BOOKING_STATUS
  as select from zrap_status
  association [0..*] to ZI_RAP_BOOKING_STATUS_T as _Text
    on $projection.BookingStatus = _Text.BookingStatus
{
  key status_code as BookingStatus,
  _Text
}
where status_kind = 'B'
