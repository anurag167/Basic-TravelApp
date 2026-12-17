CLASS lhc_zi_booking_rap_m DEFINITION INHERITING FROM cl_abap_behavior_handler.

  PRIVATE SECTION.

    METHODS earlynumbering_cba_Bookingsupp
      FOR NUMBERING
      IMPORTING entities
                  FOR CREATE zi_booking_rap_m\_Bookingsuppl.

ENDCLASS.

CLASS lhc_zi_booking_rap_m IMPLEMENTATION.

  METHOD earlynumbering_cba_Bookingsupp.

    DATA lv_max_id TYPE i.

    READ ENTITIES OF zi_travel_rap_m IN LOCAL MODE
      ENTITY zi_booking_rap_m BY \_Bookingsuppl
      FROM CORRESPONDING #( entities )
      LINK DATA(lt_links).

    LOOP AT entities ASSIGNING FIELD-SYMBOL(<booking_group>)
         GROUP BY <booking_group>-%tky.

      CLEAR lv_max_id.
      DATA(ls_booking_key) = <booking_group>-%tky.

      " 1. Find the highest existing ID for this Booking.
      LOOP AT lt_links INTO DATA(ls_link)
           WHERE source-%tky = ls_booking_key.

        IF ls_link-target-BookingSupplementId > lv_max_id.
          lv_max_id = ls_link-target-BookingSupplementId.
        ENDIF.

      ENDLOOP.

      " 2. Include IDs already supplied in this request.
      LOOP AT GROUP <booking_group> ASSIGNING FIELD-SYMBOL(<booking>).
        LOOP AT <booking>-%target INTO DATA(ls_supplement).
          IF ls_supplement-BookingSupplementId > lv_max_id.
            lv_max_id = ls_supplement-BookingSupplementId.
          ENDIF.
        ENDLOOP.
      ENDLOOP.

      " 3. Assign IDs to the rows that still need one.
      LOOP AT GROUP <booking_group> ASSIGNING <booking>.
        LOOP AT <booking>-%target INTO ls_supplement.

          IF ls_supplement-BookingSupplementId IS INITIAL.
            IF lv_max_id >= 9999.
              APPEND VALUE #( %cid = ls_supplement-%cid )
                TO failed-zi_booksuppl_rap_m.

              APPEND VALUE #(
                %cid = ls_supplement-%cid
                %msg = new_message_with_text(
                  severity = if_abap_behv_message=>severity-error
                  text     = 'No more supplement IDs are available for this booking.'
                )
              ) TO reported-zi_booksuppl_rap_m.

              CONTINUE.
            ENDIF.

            lv_max_id += 1.
            ls_supplement-BookingSupplementId = lv_max_id.
          ENDIF.

          ls_supplement-TravelId  = <booking>-TravelId.
          ls_supplement-BookingId = <booking>-BookingId.

          APPEND CORRESPONDING #( ls_supplement )
            TO mapped-zi_booksuppl_rap_m.

        ENDLOOP.
      ENDLOOP.

    ENDLOOP.

  ENDMETHOD.

ENDCLASS.

*"* use this source file for the definition and implementation of
*"* local helper classes, interface definitions and type
*"* declarations

