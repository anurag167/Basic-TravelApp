@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'travel and booking codes'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_RAP_TRAVEL_STATUS
  as select from zrap_status
  association [0..*] to ZI_RAP_TRAVEL_STATUS_T as _Text
    on $projection.OverallStatus = _Text.OverallStatus
{
  key status_code as OverallStatus,
  _Text
}
where status_kind = 'T'
