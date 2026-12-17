CLASS lhc_ZI_TRAVEL_RAP_M DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_instance_authorizations
      FOR INSTANCE AUTHORIZATION
      IMPORTING keys
                  REQUEST requested_authorizations
                  FOR zi_travel_rap_m
      RESULT    result.

    METHODS get_global_authorizations
      FOR GLOBAL AUTHORIZATION
      REQUEST requested_authorizations
      FOR zi_travel_rap_m
      RESULT result.

    METHODS earlynumbering_create
      FOR NUMBERING
      IMPORTING entities
                  FOR CREATE zi_travel_rap_m.

    METHODS earlynumbering_cba_booking
      FOR NUMBERING
      IMPORTING entities
                  FOR CREATE zi_travel_rap_m\_booking.

ENDCLASS.

CLASS lhc_ZI_TRAVEL_RAP_M IMPLEMENTATION.

  METHOD get_instance_authorizations.
  ENDMETHOD.

  METHOD get_global_authorizations.
  ENDMETHOD.

  METHOD earlynumbering_create.
    DATA(lt_entities) = entities.

    DELETE lt_entities WHERE TravelId IS NOT INITIAL.

    TRY.
        cl_numberrange_runtime=>number_get(
          EXPORTING
*        ignore_buffer     =
            nr_range_nr       = '01'
            object            = 'ZNR_TRAVEL'
            quantity          = CONV #( lines( lt_entities ) )
*        subobject         =
*        toyear            =
          IMPORTING
            number            = DATA(lv_latest_num)
            returncode        = DATA(lv_code)
            returned_quantity = DATA(lv_qty)
        ).
      CATCH cx_nr_object_not_found.
      CATCH cx_number_ranges INTO DATA(lo_error).

        LOOP AT lt_entities INTO DATA(ls_entities1).
          APPEND VALUE #(
                          %cid = ls_entities1-%cid
                          %key = ls_entities1-%key )
                 TO failed-zi_travel_rap_m.

          APPEND VALUE #(
                          %cid = ls_entities1-%cid
                          %key = ls_entities1-%key
                          %msg = lo_error )
                 TO reported-zi_travel_rap_m.
        ENDLOOP.
        EXIT.

    ENDTRY.

    ASSERT lv_qty = lines( lt_entities ).

    DATA : lt_travel_rap_m TYPE TABLE FOR MAPPED EARLY zi_travel_rap_m,
           ls_travel_rap_m LIKE LINE OF lt_travel_rap_m.

    DATA(lv_curr_num) = lv_latest_num - lv_qty.

    LOOP AT lt_entities INTO DATA(ls_entities).

      lv_curr_num = lv_curr_num + 1.
      ls_travel_rap_m = VALUE #( %cid = ls_entities-%cid
                                  travelid = lv_curr_num
                               ).
      APPEND ls_travel_rap_m TO mapped-zi_travel_rap_m.
    ENDLOOP.

  ENDMETHOD.

  METHOD earlynumbering_cba_booking.

    DATA lv_max_booking TYPE n LENGTH 4.

    READ ENTITIES OF zi_travel_rap_m IN LOCAL MODE
      ENTITY zi_travel_rap_m BY \_Booking
      FROM CORRESPONDING #( entities )
      LINK DATA(lt_link_data).

    LOOP AT entities ASSIGNING FIELD-SYMBOL(<ls_group_entity>)
         GROUP BY <ls_group_entity>-TravelId.

      CLEAR lv_max_booking.

      LOOP AT lt_link_data INTO DATA(ls_link)
           WHERE source-TravelId = <ls_group_entity>-TravelId.

        IF ls_link-target-BookingId > lv_max_booking.
          lv_max_booking = ls_link-target-BookingId.
        ENDIF.

      ENDLOOP.

      LOOP AT GROUP <ls_group_entity> ASSIGNING FIELD-SYMBOL(<ls_entities>).

        LOOP AT <ls_entities>-%target ASSIGNING FIELD-SYMBOL(<ls_booking>).

          IF <ls_booking>-BookingId IS INITIAL.
            lv_max_booking += 1.

            APPEND CORRESPONDING #( <ls_booking> )
              TO mapped-zi_booking_rap_m
              ASSIGNING FIELD-SYMBOL(<ls_new_map_book>).

            <ls_new_map_book>-BookingId = lv_max_booking.
          ENDIF.

        ENDLOOP.

      ENDLOOP.

    ENDLOOP.

  ENDMETHOD.

ENDCLASS.
