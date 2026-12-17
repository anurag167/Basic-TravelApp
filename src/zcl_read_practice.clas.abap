CLASS zcl_read_practice DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.

  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_read_practice IMPLEMENTATION.

  METHOD if_oo_adt_classrun~main.
* READ ENTITY : short form
* Single Entity with Multiple Instances

* to get limited fields with for one travel id
*    READ ENTITY zi_travel_rap_m
*    FIELDS ( AgencyId CreatedAt CustomerId ) WITH
*    VALUE #( ( %key-TravelId = '10000006' ) )
*    RESULT DATA(lt_result_short)
*    FAILED DATA(lt_failed_short).

* to get all fields with for one travel id
*    READ ENTITY zi_travel_rap_m
*    ALL FIELDS WITH
*    VALUE #( ( %key-TravelId = '10000006' ) )
*    RESULT DATA(lt_result_short)
*    FAILED DATA(lt_failed_short).

* to get all fields with for multiple travel id's
*    READ ENTITY zi_travel_rap_m
*    ALL FIELDS WITH
*    VALUE #( ( %key-TravelId = '10000006' ) ( %key-TravelId = '10000005' ) )
*    RESULT DATA(lt_result_short)
*    FAILED DATA(lt_failed_short).

* READ ENTITY with Association

*    READ ENTITY zi_travel_rap_m
*    BY \_Booking
*    ALL FIELDS WITH
*    VALUE #( ( %key-TravelId = '10000001' ) ( %key-TravelId = '10000002' ) )
*    RESULT DATA(lt_result_short)
*    FAILED DATA(lt_failed_short).

* READ ENTITIES : Long Form

*  READ ENTITIES OF zi_travel_rap_m
*
*    ENTITY zi_travel_rap_m
*    ALL FIELDS WITH
*    VALUE #( ( %key-TravelId = '10000001' ) ( %key-TravelId = '10000002' ) )
*    RESULT DATA(lt_result_travel)
*
*    ENTITY zi_booking_rap_m
*    ALL FIELDS WITH
*    VALUE #( ( %key-TravelId = '10000001' %key-BookingId = '2001' ) )
*    RESULT data(lt_result_booking)
*
*    FAILED DATA(lt_failed).
*
*
*
*    IF lt_failed IS NOT INITIAL.
*      out->write( 'Read Failed' ).
*    ELSE.
*      out->write( lt_result_travel ).
*      out->write( lt_result_booking ).
*    ENDIF.

* READ ENTITIES OPERATIONS : Dynamic Form
*    DATA : it_optab TYPE abp_behv_retrievals_tab,
*           it_travel TYPE TABLE FOR READ IMPORT zi_travel_rap_m,
*           it_travel_result TYPE TABLE FOR READ RESULT zi_travel_rap_m.
*
*    it_travel = VALUE #( ( %key-TravelId = '10000001'
*                           %control = VALUE #( AgencyId = if_abap_behv=>mk-on
*                                               CustomerId = if_abap_behv=>mk-on
*                                               BeginDate = if_abap_behv=>mk-on   )
*                       ) ).
*
*    it_optab = VALUE #( ( op = if_abap_behv=>op-r
*                          entity_name = 'ZI_TRAVEL_RAP_M'
*                          instances = REF #( it_travel )
*                          results = REF #( it_travel_result )
*                      ) ).
*
*    READ ENTITIES
*         OPERATIONS  it_optab
*         FAILED data(lt_failed_dy).
*
*    IF lt_failed_dy IS NOT INITIAL.
*      out->write( 'Read Failed' ).
*    ELSE.
*      out->write( it_travel_result ).
*    ENDIF.

* Read entites by association
    DATA : it_optab TYPE abp_behv_retrievals_tab,
           it_travel TYPE TABLE FOR READ IMPORT zi_travel_rap_m,
           it_travel_result TYPE TABLE FOR READ RESULT zi_travel_rap_m,
           it_booking TYPE TABLE FOR READ IMPORT zi_travel_rap_m\_Booking,
           it_booking_result TYPE TABLE FOR READ RESULT zi_travel_rap_m\_Booking.

    it_travel = VALUE #( ( %key-TravelId = '10000001'
                           %control = VALUE #( AgencyId = if_abap_behv=>mk-on
                                               CustomerId = if_abap_behv=>mk-on
                                               BeginDate = if_abap_behv=>mk-on   )
                       ) ).

    it_booking = VALUE #( ( %key-TravelId = '10000001'
                             %control = VALUE #( BookingDate = if_abap_behv=>mk-on
                                                 BookingStatus = if_abap_behv=>mk-on
                                                 BookingId = if_abap_behv=>mk-on )
                         ) ).

    it_optab = VALUE #( ( op = if_abap_behv=>op-r-read
                          entity_name = 'ZI_TRAVEL_RAP_M'
                          instances = REF #( it_travel )
                          results = REF #( it_travel_result ) )
                        ( op = if_abap_behv=>op-r-read_ba
                          entity_name = 'ZI_TRAVEL_RAP_M'
                          sub_name = '_BOOKING'
                          instances = REF #( it_booking )
                          results = REF #( it_booking_result ) )
                       ).

    READ ENTITIES
         OPERATIONS  it_optab
         FAILED data(lt_failed_dy).

    IF lt_failed_dy IS NOT INITIAL.
      out->write( 'Read Failed' ).
    ELSE.
      out->write( it_travel_result ).
      out->write( it_booking_result ).
    ENDIF.

  ENDMETHOD.

ENDCLASS.
