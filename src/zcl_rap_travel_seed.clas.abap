CLASS zcl_rap_travel_seed DEFINITION
  PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
ENDCLASS.

CLASS zcl_rap_travel_seed IMPLEMENTATION.

  METHOD if_oo_adt_classrun~main.

    " Run only in a practice client. Each run replaces all three transaction tables.
    TYPES: BEGIN OF ty_summary,
             table_name TYPE c LENGTH 30,
             deleted    TYPE i,
             inserted   TYPE i,
           END OF ty_summary.

    DATA summary TYPE STANDARD TABLE OF ty_summary WITH EMPTY KEY.
    DATA now TYPE timestampl.
    DATA(technical_user) = cl_abap_context_info=>get_user_technical_name( ).
    GET TIME STAMP FIELD now.

    DATA agency_rows TYPE STANDARD TABLE OF zrap_agency WITH EMPTY KEY.
    agency_rows = VALUE #(
      ( agency_id = '400001' name = 'Demo Delhi Travel'
        city = 'New Delhi' )
      ( agency_id = '400002' name = 'Demo Mumbai Trips'
        city = 'Mumbai' )
      ( agency_id = '400003' name = 'Demo Bengaluru Tours'
        city = 'Bengaluru' )
    ).

    DATA customer_rows TYPE STANDARD TABLE OF zrap_customer WITH EMPTY KEY.
    customer_rows = VALUE #(
      ( customer_id = '500001' first_name = 'Aarav'
        last_name = 'Demo' city = 'New Delhi' )
      ( customer_id = '500002' first_name = 'Diya'
        last_name = 'Example' city = 'Mumbai' )
      ( customer_id = '500003' first_name = 'Kabir'
        last_name = 'Sample' city = 'Bengaluru' )
      ( customer_id = '500004' first_name = 'Anaya'
        last_name = 'Test' city = 'Hyderabad' )
      ( customer_id = '500005' first_name = 'Arjun'
        last_name = 'Practice' city = 'Pune' )
      ( customer_id = '500006' first_name = 'Meera'
        last_name = 'Fixture' city = 'Kochi' )
    ).

    DATA carrier_rows TYPE STANDARD TABLE OF zrap_carrier WITH EMPTY KEY.
    carrier_rows = VALUE #(
      ( carrier_id = 'D1' name = 'Demo Air One'
        currency_code = 'INR' )
      ( carrier_id = 'D2' name = 'Demo Air Two'
        currency_code = 'INR' )
      ( carrier_id = 'D3' name = 'Demo Euro Air'
        currency_code = 'EUR' )
    ).

    DATA connection_rows TYPE STANDARD TABLE OF zrap_connection WITH EMPTY KEY.
    connection_rows = VALUE #(
      ( carrier_id = 'D1' connection_id = '0001'
        airport_from = 'DEL' airport_to = 'BOM' )
      ( carrier_id = 'D2' connection_id = '0001'
        airport_from = 'BLR' airport_to = 'HYD' )
      ( carrier_id = 'D3' connection_id = '0001'
        airport_from = 'FRA' airport_to = 'BER' )
      ( carrier_id = 'D1' connection_id = '0002'
        airport_from = 'BOM' airport_to = 'COK' )
      ( carrier_id = 'D2' connection_id = '0002'
        airport_from = 'HYD' airport_to = 'PNQ' )
    ).

    DATA flight_rows TYPE STANDARD TABLE OF zrap_flight WITH EMPTY KEY.
    flight_rows = VALUE #(
      ( carrier_id = 'D1' connection_id = '0001'
        flight_date = '20271210' flight_price = '4500.00'
        currency_code = 'INR' )
      ( carrier_id = 'D1' connection_id = '0001'
        flight_date = '20271211' flight_price = '4700.00'
        currency_code = 'INR' )
      ( carrier_id = 'D2' connection_id = '0001'
        flight_date = '20271210' flight_price = '3200.00'
        currency_code = 'INR' )
      ( carrier_id = 'D3' connection_id = '0001'
        flight_date = '20271220' flight_price = '105.00'
        currency_code = 'EUR' )
      ( carrier_id = 'D3' connection_id = '0001'
        flight_date = '20271222' flight_price = '120.00'
        currency_code = 'EUR' )
      ( carrier_id = 'D1' connection_id = '0002'
        flight_date = '20271212' flight_price = '3600.00'
        currency_code = 'INR' )
      ( carrier_id = 'D2' connection_id = '0002'
        flight_date = '20271213' flight_price = '2800.00'
        currency_code = 'INR' )
    ).

    DATA supplement_rows TYPE STANDARD TABLE OF zrap_supplement WITH EMPTY KEY.
    supplement_rows = VALUE #(
      ( supplement_id = '0001' category = 'BAGGAGE'
        price = '500.00' currency_code = 'INR' )
      ( supplement_id = '0002' category = 'MEAL'
        price = '250.00' currency_code = 'INR' )
      ( supplement_id = '0003' category = 'SEAT'
        price = '350.00' currency_code = 'INR' )
      ( supplement_id = '0004' category = 'BAGGAGE'
        price = '25.00' currency_code = 'EUR' )
      ( supplement_id = '0005' category = 'MEAL'
        price = '12.00' currency_code = 'EUR' )
    ).

    DATA supptext_rows TYPE STANDARD TABLE OF zrap_supptext WITH EMPTY KEY.
    supptext_rows = VALUE #(
      ( supplement_id = '0001' language = 'E'
        description = 'Extra baggage' )
      ( supplement_id = '0001' language = 'D'
        description = 'Zusatzgepaeck' )
      ( supplement_id = '0002' language = 'E'
        description = 'Vegetarian meal' )
      ( supplement_id = '0002' language = 'D'
        description = 'Vegetarisches Essen' )
      ( supplement_id = '0003' language = 'E'
        description = 'Window seat' )
      ( supplement_id = '0003' language = 'D'
        description = 'Fensterplatz' )
      ( supplement_id = '0004' language = 'E'
        description = 'Extra baggage EU' )
      ( supplement_id = '0004' language = 'D'
        description = 'Zusatzgepaeck EU' )
      ( supplement_id = '0005' language = 'E'
        description = 'Snack service EU' )
      ( supplement_id = '0005' language = 'D'
        description = 'Snackservice EU' )
    ).

    DATA currency_rows TYPE STANDARD TABLE OF zrap_currency WITH EMPTY KEY.
    currency_rows = VALUE #(
      ( currency_code = 'INR' name = 'Indian Rupee' )
      ( currency_code = 'EUR' name = 'Euro' )
    ).

    DATA status_rows TYPE STANDARD TABLE OF zrap_status WITH EMPTY KEY.
    status_rows = VALUE #(
      ( status_kind = 'T' status_code = 'O' )
      ( status_kind = 'T' status_code = 'A' )
      ( status_kind = 'T' status_code = 'X' )
      ( status_kind = 'B' status_code = 'N' )
      ( status_kind = 'B' status_code = 'B' )
      ( status_kind = 'B' status_code = 'X' )
    ).

    DATA statustext_rows TYPE STANDARD TABLE OF zrap_statustext WITH EMPTY KEY.
    statustext_rows = VALUE #(
      ( status_kind = 'T' status_code = 'O'
        language = 'E' text = 'Open' )
      ( status_kind = 'T' status_code = 'O'
        language = 'D' text = 'Offen' )
      ( status_kind = 'T' status_code = 'A'
        language = 'E' text = 'Accepted' )
      ( status_kind = 'T' status_code = 'A'
        language = 'D' text = 'Angenommen' )
      ( status_kind = 'T' status_code = 'X'
        language = 'E' text = 'Cancelled' )
      ( status_kind = 'T' status_code = 'X'
        language = 'D' text = 'Storniert' )
      ( status_kind = 'B' status_code = 'N'
        language = 'E' text = 'New' )
      ( status_kind = 'B' status_code = 'N'
        language = 'D' text = 'Neu' )
      ( status_kind = 'B' status_code = 'B'
        language = 'E' text = 'Booked' )
      ( status_kind = 'B' status_code = 'B'
        language = 'D' text = 'Gebucht' )
      ( status_kind = 'B' status_code = 'X'
        language = 'E' text = 'Cancelled' )
      ( status_kind = 'B' status_code = 'X'
        language = 'D' text = 'Storniert' )
    ).

    DATA travel_rows TYPE STANDARD TABLE OF ztravel_rap_m WITH EMPTY KEY.
    travel_rows = VALUE #(
      ( travel_id = '10000001' agency_id = '400001'
        customer_id = '500001' begin_date = '20271210'
        end_date = '20271215' booking_fee = '250.00'
        total_price = '9450.00' currency_code = 'INR'
        description = 'Delhi and Mumbai itinerary' overall_status = 'O'
        created_by = technical_user created_at = now
        last_changed_by = technical_user last_changed_at = now )
      ( travel_id = '10000002' agency_id = '400002'
        customer_id = '500002' begin_date = '20271210'
        end_date = '20271217' booking_fee = '300.00'
        total_price = '7400.00' currency_code = 'INR'
        description = 'South India itinerary' overall_status = 'A'
        created_by = technical_user created_at = now
        last_changed_by = technical_user last_changed_at = now
        )
      ( travel_id = '10000003' agency_id = '400003'
        customer_id = '500003' begin_date = '20271220'
        end_date = '20271225' booking_fee = '15.00'
        total_price = '289.00' currency_code = 'EUR'
        description = 'Germany itinerary' overall_status = 'A'
        created_by = technical_user created_at = now
        last_changed_by = technical_user last_changed_at = now
         )
      ( travel_id = '10000004' agency_id = '400001'
        customer_id = '500004' begin_date = '20271211'
        end_date = '20271213' booking_fee = '0.00'
        total_price = '4700.00' currency_code = 'INR'
        description = 'Cancelled demo itinerary' overall_status = 'X'
        created_by = technical_user created_at = now
        last_changed_by = technical_user last_changed_at = now
        )
      ( travel_id = '10000005' agency_id = '400002'
        customer_id = '500005' begin_date = '20271221'
        end_date = '20271224' booking_fee = '0.00'
        total_price = '0.00' currency_code = 'INR'
        description = 'Header without bookings' overall_status = 'O'
        created_by = technical_user created_at = now
        last_changed_by = technical_user last_changed_at = now
        )
    ).

    DATA booking_rows TYPE STANDARD TABLE OF zbooking_rap_m WITH EMPTY KEY.
    booking_rows = VALUE #(
      ( travel_id = '10000001' booking_id = '2001'
        booking_date = '20271101' customer_id = '500001'
        carrier_id = 'D1' connection_id = '0001'
        flight_date = '20271210' flight_price = '4500.00'
        currency_code = 'INR' booking_status = 'B'
        last_changed_at = now )
      ( travel_id = '10000001' booking_id = '2002'
        booking_date = '20271101' customer_id = '500006'
        carrier_id = 'D1' connection_id = '0002'
        flight_date = '20271212' flight_price = '3600.00'
        currency_code = 'INR' booking_status = 'N'
        last_changed_at = now )
      ( travel_id = '10000002' booking_id = '2003'
        booking_date = '20271101' customer_id = '500002'
        carrier_id = 'D2' connection_id = '0001'
        flight_date = '20271210' flight_price = '3200.00'
        currency_code = 'INR' booking_status = 'B'
        last_changed_at = now )
      ( travel_id = '10000002' booking_id = '2004'
        booking_date = '20271101' customer_id = '500002'
        carrier_id = 'D2' connection_id = '0002'
        flight_date = '20271213' flight_price = '2800.00'
        currency_code = 'INR' booking_status = 'B'
        last_changed_at = now )
      ( travel_id = '10000003' booking_id = '2005'
        booking_date = '20271101' customer_id = '500003'
        carrier_id = 'D3' connection_id = '0001'
        flight_date = '20271220' flight_price = '105.00'
        currency_code = 'EUR' booking_status = 'B'
        last_changed_at = now )
      ( travel_id = '10000003' booking_id = '2006'
        booking_date = '20271101' customer_id = '500003'
        carrier_id = 'D3' connection_id = '0001'
        flight_date = '20271222' flight_price = '120.00'
        currency_code = 'EUR' booking_status = 'N'
        last_changed_at = now )
      ( travel_id = '10000004' booking_id = '2007'
        booking_date = '20271101' customer_id = '500004'
        carrier_id = 'D1' connection_id = '0001'
        flight_date = '20271211' flight_price = '4700.00'
        currency_code = 'INR' booking_status = 'X'
        last_changed_at = now )
    ).

    DATA booksupp_rows TYPE STANDARD TABLE OF zbooksupp_rap_m WITH EMPTY KEY.
    booksupp_rows = VALUE #(
      ( travel_id = '10000001' booking_id = '2001'
        booking_supplement_id = '3001' supplement_id = '0001'
        price = '500.00' currency_code = 'INR'
        last_changed_at = now )
      ( travel_id = '10000001' booking_id = '2001'
        booking_supplement_id = '3002' supplement_id = '0002'
        price = '250.00' currency_code = 'INR'
        last_changed_at = now )
      ( travel_id = '10000001' booking_id = '2002'
        booking_supplement_id = '3003' supplement_id = '0003'
        price = '350.00' currency_code = 'INR'
        last_changed_at = now )
      ( travel_id = '10000002' booking_id = '2003'
        booking_supplement_id = '3004' supplement_id = '0002'
        price = '250.00' currency_code = 'INR'
        last_changed_at = now )
      ( travel_id = '10000002' booking_id = '2003'
        booking_supplement_id = '3005' supplement_id = '0003'
        price = '350.00' currency_code = 'INR'
        last_changed_at = now )
      ( travel_id = '10000002' booking_id = '2004'
        booking_supplement_id = '3006' supplement_id = '0001'
        price = '500.00' currency_code = 'INR'
        last_changed_at = now )
      ( travel_id = '10000003' booking_id = '2005'
        booking_supplement_id = '3007' supplement_id = '0004'
        price = '25.00' currency_code = 'EUR'
        last_changed_at = now )
      ( travel_id = '10000003' booking_id = '2005'
        booking_supplement_id = '3008' supplement_id = '0005'
        price = '12.00' currency_code = 'EUR'
        last_changed_at = now )
      ( travel_id = '10000003' booking_id = '2006'
        booking_supplement_id = '3009' supplement_id = '0005'
        price = '12.00' currency_code = 'EUR'
        last_changed_at = now )
    ).

    TRY.
        INSERT zrap_agency FROM TABLE @agency_rows ACCEPTING DUPLICATE KEYS.
        INSERT VALUE #( table_name = 'ZRAP_AGENCY' inserted = sy-dbcnt ) INTO TABLE summary.

        INSERT zrap_customer FROM TABLE @customer_rows ACCEPTING DUPLICATE KEYS.
        INSERT VALUE #( table_name = 'ZRAP_CUSTOMER' inserted = sy-dbcnt ) INTO TABLE summary.

        INSERT zrap_carrier FROM TABLE @carrier_rows ACCEPTING DUPLICATE KEYS.
        INSERT VALUE #( table_name = 'ZRAP_CARRIER' inserted = sy-dbcnt ) INTO TABLE summary.

        INSERT zrap_connection FROM TABLE @connection_rows ACCEPTING DUPLICATE KEYS.
        INSERT VALUE #( table_name = 'ZRAP_CONNECTION' inserted = sy-dbcnt ) INTO TABLE summary.

        INSERT zrap_flight FROM TABLE @flight_rows ACCEPTING DUPLICATE KEYS.
        INSERT VALUE #( table_name = 'ZRAP_FLIGHT' inserted = sy-dbcnt ) INTO TABLE summary.

        INSERT zrap_supplement FROM TABLE @supplement_rows ACCEPTING DUPLICATE KEYS.
        INSERT VALUE #( table_name = 'ZRAP_SUPPLEMENT' inserted = sy-dbcnt ) INTO TABLE summary.

        INSERT zrap_supptext FROM TABLE @supptext_rows ACCEPTING DUPLICATE KEYS.
        INSERT VALUE #( table_name = 'ZRAP_SUPPTEXT' inserted = sy-dbcnt ) INTO TABLE summary.

        INSERT zrap_currency FROM TABLE @currency_rows ACCEPTING DUPLICATE KEYS.
        INSERT VALUE #( table_name = 'ZRAP_CURRENCY' inserted = sy-dbcnt ) INTO TABLE summary.

        INSERT zrap_status FROM TABLE @status_rows ACCEPTING DUPLICATE KEYS.
        INSERT VALUE #( table_name = 'ZRAP_STATUS' inserted = sy-dbcnt ) INTO TABLE summary.

        INSERT zrap_statustext FROM TABLE @statustext_rows ACCEPTING DUPLICATE KEYS.
        INSERT VALUE #( table_name = 'ZRAP_STATUSTEXT' inserted = sy-dbcnt ) INTO TABLE summary.
        " Delete transactional rows in child-to-parent order in the current client.
        DELETE FROM zbooksupp_rap_m.
        DATA(deleted_supplements) = sy-dbcnt.

        DELETE FROM zbooking_rap_m.
        DATA(deleted_bookings) = sy-dbcnt.

        DELETE FROM ztravel_rap_m.
        DATA(deleted_travels) = sy-dbcnt.

        " Reload in parent-to-child order. A duplicate raises an SQL exception.
        INSERT ztravel_rap_m FROM TABLE @travel_rows.
        INSERT VALUE #( table_name = 'ZTRAVEL_RAP_M'
                        deleted    = deleted_travels
                        inserted   = sy-dbcnt ) INTO TABLE summary.

        INSERT zbooking_rap_m FROM TABLE @booking_rows.
        INSERT VALUE #( table_name = 'ZBOOKING_RAP_M'
                        deleted    = deleted_bookings
                        inserted   = sy-dbcnt ) INTO TABLE summary.

        INSERT zbooksupp_rap_m FROM TABLE @booksupp_rows.
        INSERT VALUE #( table_name = 'ZBOOKSUPP_RAP_M'
                        deleted    = deleted_supplements
                        inserted   = sy-dbcnt ) INTO TABLE summary.

        COMMIT WORK.
      CATCH cx_sy_open_sql_db INTO DATA(sql_error).
        ROLLBACK WORK.
        out->write( |Reset failed and was rolled back: { sql_error->get_text( ) }| ).
        RETURN.
    ENDTRY.

    out->write( 'Travel practice data reset and reloaded in the current client.' ).
    out->write( 'Deleted and inserted rows by table. Existing lookup rows were kept.' ).
    out->write( summary ).
  ENDMETHOD.
ENDCLASS.

