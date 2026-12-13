@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'supplement descriptions'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_RAP_SUPPTEXT
  as select from zrap_supptext
{
  key supplement_id as SupplementId,
  @Semantics.language: true
  key language as Language,
  @Semantics.text: true
  description as Description
}
