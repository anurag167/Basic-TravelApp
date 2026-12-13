@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'travel agencies'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_RAP_AGENCY
  as select from zrap_agency
{
  key agency_id as AgencyId,
  name as Name,
  city as City
}
