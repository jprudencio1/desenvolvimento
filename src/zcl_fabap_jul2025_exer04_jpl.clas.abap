CLASS zcl_fabap_jul2025_exer04_jpl DEFINITION
                                   PUBLIC
                                   FINAL
                                   CREATE PUBLIC.

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.

  PROTECTED SECTION.

  PRIVATE SECTION.

    DATA lt_tabela TYPE TABLE OF ZI_FABAP_EXER04_JPL.
    DATA lt_tabela2 TYPE TABLE OF ZI_FABAP_EXER05_JPL.
    DATA lt_tabela3 TYPE TABLE OF ZI_FABAP_EXER06_JPL.

ENDCLASS.



CLASS ZCL_FABAP_JUL2025_EXER04_JPL IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    SELECT *
      FROM zi_sabap_exer01_jcs
        INTO TABLE @lt_tabela.

    out->write( lt_tabela ).

    SELECT *
      FROM zi_sabap_exer02_jcs
        INTO TABLE @lt_tabela2.

    out->write( lt_tabela2 ).

    SELECT *
      FROM ZI_FABAP_EXER06_JPL
        INTO TABLE @lt_tabela3.

    out->write( lt_tabela3 ).

  ENDMETHOD.
ENDCLASS.
