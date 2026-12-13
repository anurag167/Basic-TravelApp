CLASS zcl_po_demo_pdf_http DEFINITION
  PUBLIC FINAL CREATE PUBLIC.

  PUBLIC SECTION.
    INTERFACES if_http_service_extension.

  PRIVATE SECTION.
    CONSTANTS form_name TYPE c LENGTH 30 VALUE 'ZAF_PO_DEMO'.
ENDCLASS.



CLASS ZCL_PO_DEMO_PDF_HTTP IMPLEMENTATION.


  METHOD if_http_service_extension~handle_request.

    TRY.
        response->set_header_field(
          i_name  = 'Cache-Control'
          i_value = 'no-store' ).

        IF request->get_method( ) <> 'GET'.
          response->set_header_field(
            i_name  = 'Allow'
            i_value = 'GET' ).
          response->set_status( i_code = 405 ).
          response->set_text( 'Use GET to open the PO preview.' ).
          RETURN.
        ENDIF.

        DATA(po_input) = request->get_form_field( i_name = 'po' ).

        IF po_input IS INITIAL.
          DATA(html) =
            `<!doctype html>` &&
            `<html lang="en"><head><meta charset="utf-8">` &&
            `<title>Purchase Order PDF</title></head><body>` &&
            `<h1>Purchase Order PDF</h1>` &&
            `<form method="get" target="_blank">` &&
            |<input type="hidden" name="sap-client" value="{ sy-mandt }">| &&
            `<label for="po">PO Number</label> ` &&
            `<input id="po" name="po" type="text" inputmode="numeric"` &&
            ` maxlength="10" pattern="[0-9]{10}" required` &&
            ` placeholder="9900000101"> ` &&
            `<button type="submit">View PDF</button>` &&
            `</form></body></html>`.

          response->set_content_type( 'text/html; charset=utf-8' ).
          response->set_text( html ).
          RETURN.
        ENDIF.

        IF strlen( po_input ) <> 10 OR po_input CN '0123456789'.
          response->set_status( i_code = 400 ).
          response->set_text( 'Enter a 10-digit PO number.' ).
          RETURN.
        ENDIF.

        SELECT SINGLE PurchaseOrder
          FROM zi_po_demo_hdr
          WHERE PurchaseOrder = @po_input
          INTO @DATA(purchase_order).

        IF sy-subrc <> 0.
          response->set_status( i_code = 404 ).
          response->set_text( 'PO not found in this SAP client.' ).
          RETURN.
        ENDIF.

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
          response->set_status( i_code = 500 ).
          response->set_text( 'PurchaseOrder key is missing in the form data provider.' ).
          RETURN.
        ENDIF.

        DATA(xml) = provider->read_to_xml_v2( it_select = keys ).

        cl_fp_ads_util=>render_pdf(
          EXPORTING
            iv_locale     = 'en_US'
            iv_xdp_layout = form->get_layout( )
            iv_xml_data   = xml
            is_options    = VALUE #( embed_fonts = form->get_font_embed( ) )
          IMPORTING
            ev_pdf        = DATA(pdf) ).

        IF pdf IS INITIAL.
          response->set_status( i_code = 500 ).
          response->set_text( 'Adobe Document Services returned an empty PDF.' ).
          RETURN.
        ENDIF.

        response->set_content_type( 'application/pdf' ).
        response->set_header_field(
          i_name  = 'Content-Disposition'
          i_value = |inline; filename="PO_{ purchase_order }.pdf"| ).
        response->set_binary( pdf ).

      CATCH cx_root INTO DATA(render_error).
        " Inspect render_error in the ADT debugger during testing.
        TRY.
            response->set_status( i_code = 500 ).
            response->set_content_type( 'text/plain; charset=utf-8' ).
            response->set_text( 'Could not generate the PO PDF. Check the form and ADS in ADT.' ).
          CATCH cx_web_message_error.
            " The HTTP response could not be written.
        ENDTRY.
    ENDTRY.

  ENDMETHOD.
ENDCLASS.
