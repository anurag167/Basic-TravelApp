@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Travel Root Projection View'
@Metadata.allowExtensions: true
define root view entity ZC_TRAVEL_RAP_M 
    provider contract transactional_query
    as projection on ZI_TRAVEL_RAP_M
{
    key TravelId,
    
    @ObjectModel.text.element: [ 'AgencyName' ]
    AgencyId,
    _Agency.Name as AgencyName,
    
    @ObjectModel.text.element: [ 'CustomerName' ]
    CustomerId,
    _Customer.LastName as CustomerName,
    
    BeginDate,
    EndDate, 
    BookingFee,
    TotalPrice,
    CurrencyCode,
    Description,
    
    @ObjectModel.text.element: [ 'OverallStatus' ]
    OverallStatus,
    _Status._Text.Text as OverallStatusText : localized ,
    
    CreatedBy,
    CreatedAt,
    LastChangedBy,
    LastChangedAt,
//    TotalLastChangedAt,
    /* Associations */
    _Agency,
    _Booking : redirected to composition child ZC_BOOKING_RAP_M,
    _Currency,
    _Customer,
    _Status
}
