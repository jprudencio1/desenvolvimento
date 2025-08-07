CLASS zcl_fabap_jul2025_exer08_jpl DEFINITION
                                   PUBLIC
                                   FINAL
                                   CREATE PUBLIC.

  PUBLIC SECTION.

  INTERFACES if_amdp_marker_hdb.

    CLASS-METHODS get_data
      FOR TABLE FUNCTION ZI_FABAP_EXER07_JPL.
  PROTECTED SECTION.

  PRIVATE SECTION.

ENDCLASS.



CLASS ZCL_FABAP_JUL2025_EXER08_JPL IMPLEMENTATION.


 METHOD get_data BY DATABASE FUNCTION
   FOR HDB LANGUAGE SQLSCRIPT
     USING /dmo/booking.
    RETURN select * from "/DMO/BOOKING"
    WHERE client = session_context('CLIENT');

  ENDMETHOD.
ENDCLASS.
