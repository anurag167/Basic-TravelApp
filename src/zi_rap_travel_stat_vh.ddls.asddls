@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'status descriptions'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_RAP_TRAVEL_STAT_VH
  as select from zrap_statustext
{
  key status_code as OverallStatus,
  @Semantics.language: true
  key language as Language,
  @Semantics.text: true
  text as Text
}
where status_kind = 'T' and language = $session.system_language
