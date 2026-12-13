@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'status descriptions'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_RAP_BOOKING_STATUS_T
  as select from zrap_statustext
{
  key status_code as BookingStatus,
  @Semantics.language: true
  key language as Language,
  @Semantics.text: true
  text as Text
}
where status_kind = 'B'
