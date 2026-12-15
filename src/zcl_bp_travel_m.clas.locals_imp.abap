CLASS lhc_ZI_TRAVEL_RAP_M DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_instance_authorizations
      FOR INSTANCE AUTHORIZATION
      IMPORTING keys
      REQUEST requested_authorizations
      FOR zi_travel_rap_m
      RESULT result.

    METHODS get_global_authorizations
      FOR GLOBAL AUTHORIZATION
      REQUEST requested_authorizations
      FOR zi_travel_rap_m
      RESULT result.

ENDCLASS.

CLASS lhc_ZI_TRAVEL_RAP_M IMPLEMENTATION.

  METHOD get_instance_authorizations.
  ENDMETHOD.

  METHOD get_global_authorizations.
  ENDMETHOD.

ENDCLASS.
