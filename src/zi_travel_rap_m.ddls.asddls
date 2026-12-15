@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Travel persistence'
@Metadata.ignorePropagatedAnnotations: false
define root view entity ZI_TRAVEL_RAP_M
  as select from ztravel_rap_m
  composition [0..*] of ZI_BOOKING_RAP_M as _Booking
  
  association [0..1] to ZI_RAP_AGENCY as _Agency
    on $projection.AgencyId = _Agency.AgencyId
    
  association [0..1] to ZI_RAP_CUSTOMER as _Customer
    on $projection.CustomerId = _Customer.CustomerId
    
  association [0..1] to ZI_RAP_CURRENCY as _Currency
    on $projection.CurrencyCode = _Currency.Currency
    
  association [1..1] to ZI_RAP_TRAVEL_STATUS as _Status
    on $projection.OverallStatus = _Status.OverallStatus
{
  key travel_id as TravelId,
  agency_id as AgencyId,
  customer_id as CustomerId,
  begin_date as BeginDate,
  end_date as EndDate,
  
  @Semantics.amount.currencyCode: 'CurrencyCode'
  booking_fee as BookingFee,
  
  @Semantics.amount.currencyCode: 'CurrencyCode'
  total_price as TotalPrice,
  
  currency_code as CurrencyCode,
  description as Description,
  overall_status as OverallStatus,
  
  @Semantics.user.createdBy: true
  created_by as CreatedBy,
  
  @Semantics.systemDateTime.createdAt: true
  created_at as CreatedAt,
  
  @Semantics.user.localInstanceLastChangedBy: true
  last_changed_by as LastChangedBy,
  
  // the persistant field last_changed_at plays a special role as field ETag
  // declare below line to this field as Etag
  @Semantics.systemDateTime.localInstanceLastChangedAt: true
  last_changed_at as LastChangedAt,
  
//  @Semantics.systemDateTime.lastChangedAt: true
//  total_last_changed_at as TotalLastChangedAt,
  
  _Agency,
  _Customer,
  _Currency,
  _Status,
  _Booking
}
