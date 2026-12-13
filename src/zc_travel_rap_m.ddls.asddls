@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Travel Root Projection View'
@Metadata.allowExtensions: true
define root view entity ZC_TRAVEL_RAP_M 
    provider contract transactional_query
    as projection on ZI_TRAVEL_RAP_M
{
    key TravelId,
    
    AgencyId,
    _Agency.Name as AgencyName,
    
    CustomerId,
    _Customer.LastName as CustomerName,
    
    BeginDate,
    EndDate,
    BookingFee,
    TotalPrice,
    CurrencyCode,
    Description,
    
    OverallStatus,
    _Status._Text.Text : localized ,
    
    CreatedBy,
    CreatedAt,
    LastChangedBy,
    LastChangedAt,
    TotalLastChangedAt,
    /* Associations */
    _Agency,
    _Booking : redirected to composition child ZC_BOOKING_RAP_M,
    _Currency,
    _Customer,
    _Status
}
