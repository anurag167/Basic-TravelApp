@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'travel customers'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_RAP_CUSTOMER
  as select from zrap_customer
{
  key customer_id as CustomerId,
  first_name as FirstName,
  last_name as LastName,
  city as City
}
