CLASS zcl_po_pdf_query DEFINITION
  PUBLIC FINAL CREATE PUBLIC.

  PUBLIC SECTION.
    INTERFACES if_rap_query_provider.

  PRIVATE SECTION.
    TYPES:
      BEGIN OF ty_po_pdf,
        PurchaseOrder TYPE c LENGTH 10,
        FormContent   TYPE xstring,
        MimeType      TYPE c LENGTH 80,
        FileName      TYPE c LENGTH 80,
      END OF ty_po_pdf.

    CONSTANTS form_name TYPE c LENGTH 30 VALUE 'ZAF_PO_DEMO'.
ENDCLASS.



CLASS ZCL_PO_PDF_QUERY IMPLEMENTATION.


  METHOD if_rap_query_provider~select.
    DATA result TYPE STANDARD TABLE OF ty_po_pdf WITH EMPTY KEY.
    DATA purchase_order TYPE c LENGTH 10.
    DATA record_count TYPE int8.

    TRY.
        DATA(filters) = io_request->get_filter( )->get_as_ranges( ).
        READ TABLE filters WITH KEY name = 'PURCHASEORDER'
          INTO DATA(po_filter).

        IF sy-subrc = 0 AND lines( filters ) = 1
                       AND lines( po_filter-range ) = 1.
          DATA(po_range) = po_filter-range[ 1 ].

          IF po_range-sign = 'I' AND po_range-option = 'EQ'
             AND strlen( po_range-low ) = 10
             AND po_range-low CO '0123456789'.

            SELECT SINGLE PurchaseOrder
              FROM zi_po_demo_hdr
              WHERE PurchaseOrder = @po_range-low
              INTO @purchase_order.

            IF sy-subrc = 0.
              record_count = 1.
            ENDIF.
          ENDIF.
        ENDIF.

        IF io_request->is_total_numb_of_rec_requested( ).
          io_response->set_total_number_of_records( record_count ).
        ENDIF.

        IF io_request->is_data_requested( ).
          DATA(paging) = io_request->get_paging( ).

          IF record_count = 1
             AND paging->get_offset( ) = 0
             AND paging->get_page_size( ) <> 0.

            DATA(form) = cl_fp_form_reader=>create_form_reader( form_name ).
            DATA(provider) = cl_fp_fdp_services=>get_instance(
              iv_service_definition = CONV #( form->get_fdp_name( ) ) ).

            DATA(keys) = provider->get_keys( ).
            DATA(po_key_found) = abap_false.

            LOOP AT keys ASSIGNING FIELD-SYMBOL(<key>).
                IF to_upper( <key>-name ) = 'PURCHASEORDER'.
                    <key>-value = purchase_order.
                    po_key_found = abap_true.
                    EXIT.
                ENDIF.
            ENDLOOP.

IF po_key_found = abap_false.
  RAISE EXCEPTION TYPE lcx_po_pdf_query.
ENDIF.

            DATA(xml) = provider->read_to_xml_v2( it_select = keys ).

            cl_fp_ads_util=>render_pdf(
              EXPORTING
                iv_locale     = 'en_US'
                iv_xdp_layout = form->get_layout( )
                iv_xml_data   = xml
              IMPORTING
                ev_pdf        = DATA(pdf) ).

            IF pdf IS INITIAL.
              RAISE EXCEPTION TYPE lcx_po_pdf_query.
            ENDIF.

            APPEND VALUE #(
              PurchaseOrder = purchase_order
              FormContent   = pdf
              MimeType      = 'application/pdf'
              FileName      = |PO_{ purchase_order }.pdf|
            ) TO result.
          ENDIF.

          io_response->set_data( result ).
        ENDIF.

      CATCH cx_rap_query_filter_no_range
            cx_fp_form_reader
            cx_fp_fdp_error
            cx_fp_ads_util INTO DATA(error).
        RAISE EXCEPTION NEW lcx_po_pdf_query( previous = error ).
    ENDTRY.
  ENDMETHOD.
ENDCLASS.
