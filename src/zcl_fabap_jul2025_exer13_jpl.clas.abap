CLASS zcl_fabap_jul2025_exer13_jpl DEFINITION
                                   PUBLIC
                                   FINAL
                                   CREATE PUBLIC.

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.

  PROTECTED SECTION.

  PRIVATE SECTION.

ENDCLASS.


CLASS zcl_fabap_jul2025_exer13_jpl IMPLEMENTATION.
  METHOD if_oo_adt_classrun~main.
    DATA(lv_carrid) = 'AA'.
    ##NO_TEXT
    out->write( |New Version - Carrier ID: { lv_carrid }| ).

    TYPES: BEGIN OF ty_flight_new,
             carridnew      TYPE /dmo/carrier_id,
             connidnew      TYPE /dmo/connection_id,
             flight_datenew TYPE /dmo/flight_date,
           END OF ty_flight_new.

    DATA lt_flight_new TYPE STANDARD TABLE OF ty_flight_new WITH EMPTY KEY.
    lt_flight_new = VALUE #( ( carridnew = 'LH' connidnew = '0400' flight_datenew = '20250725' ) ).
    LOOP AT lt_flight_new INTO DATA(ls_flight_new).
      ##NO_TEXT
      out->write( |New Version - Flight: { ls_flight_new-carridnew }-{ ls_flight_new-connidnew }| ).
    ENDLOOP.

    DATA lt_flight_select_new TYPE STANDARD TABLE OF /dmo/flight.

    SELECT * FROM /dmo/flight
      ORDER BY PRIMARY KEY
      INTO TABLE @lt_flight_select_new
      UP TO 2 ROWS.
    ##NO_TEXT
    out->write( |New Version - Flights found: { lines( lt_flight_select_new ) }| ).

    TRY.
        DATA(ls_flight_expr) = lt_flight_new[ 1 ].
        ##NO_TEXT
        out->write( |New Version - First Flight: { ls_flight_expr-carridnew }-{ ls_flight_expr-connidnew }| ).
      CATCH cx_sy_itab_line_not_found.
        ##NO_TEXT
        out->write( | No first flight found. | ).
    ENDTRY.

    TRY.
        DATA(ls_flight_key) = lt_flight_new[ carridnew = 'LH' ].
        ##NO_TEXT
        out->write( |New Version - Flight LH-0400: { ls_flight_key-carridnew }-{ ls_flight_key-connidnew }| ).
      CATCH cx_sy_itab_line_not_found.
        ##NO_TEXT
        out->write( | No Flight LH-0400 found.| ).
    ENDTRY.

    DATA(lv_conv_new) = '12345'.
    DATA(lv_int_new) = CONV i( lv_conv_new ).
    ##NO_TEXT
    out->write( |New Version - Converted to INT: { lv_int_new }| ).

    DATA(ls_flight_value) = VALUE /dmo/connection( airport_to_id   = 'FRA'
                                                   airport_from_id = 'JFK' ).
    ##NO_TEXT
    out->write( |New Version - Connection: { ls_flight_value-airport_to_id }-{ ls_flight_value-airport_from_id } | ).

    TYPES: BEGIN OF ty_s_flight_new,
             carrid TYPE /dmo/carrier_id,
             connid TYPE /dmo/connection_id,
           END OF ty_s_flight_new.

    TYPES ty_flight_newt TYPE STANDARD TABLE OF ty_s_flight_new WITH EMPTY KEY.
    DATA(lt_flights_value) = VALUE ty_flight_newt( ( carrid = 'UA' connid = '0001' )
                                                   ( carrid = 'DL' connid = '0002' ) ).
    ##NO_TEXT
    out->write( |New Version - Flights Count: { lines( lt_flights_value ) }| ).

    DATA(lt_flights_for) = VALUE ty_flight_newt( FOR ls_flight_new2 IN lt_flights_value WHERE ( carrid = 'UA' )
                                                 ( carrid = ls_flight_new2-carrid connid = ls_flight_new2-connid ) ).
    ##NO_TEXT
    out->write( |New Version - Flights for UA: { lines( lt_flights_for ) }| ).

    TYPES ty_numeros TYPE STANDARD TABLE OF i WITH EMPTY KEY.
    DATA(lt_numeros_reduce) = VALUE ty_numeros( ( 1 ) ( 2 ) ( 3 ) ).
    DATA(lt_numeros_sum) = REDUCE i( INIT s = 0 FOR n IN lt_numeros_reduce NEXT s = s + n ). " Não entendi muito bem, a DEMO auxiliou muito, mas procurar entender mais.
    ##NO_TEXT
    out->write( |New Version - SUM: { lt_numeros_sum }| ).

    DATA(lv_codigo_cond) = 1.
    DATA(lv_codigo_status) = COND string( ##NO_TEXT
        " TODO: check spelling: Sucess (typo) -> Success (ABAP cleaner)
        WHEN lv_codigo_cond = 1 THEN 'Sucess' ##NO_TEXT
        WHEN lv_codigo_cond = 2 THEN 'Warning' ##NO_TEXT
        ELSE                         'Error' ).
    ##NO_TEXT
    out->write( |New Version - STATUS: { lv_codigo_status }| ).

    DATA(lv_codigo_switch) = 2.
    DATA(lv_status_switch) = SWITCH string( lv_codigo_switch
                                            WHEN 1 THEN 'SUCESS' ##NO_TEXT
                                            WHEN 2 THEN 'Warning' ##NO_TEXT
                                            ELSE        'Error' ).
    ##NO_TEXT
    out->write( |New Version - SWITCH: { lv_status_switch }| ).

    TYPES: BEGIN OF ty_s1_new,
             campo1 TYPE string,
             campo2 TYPE string,
           END OF ty_s1_new.

    TYPES: BEGIN OF ty_s2_new,
             campo1 TYPE string,
             campo3 TYPE string,
           END OF ty_s2_new.

    DATA ls_s1_new TYPE ty_s1_new.
    ##NO_TEXT
    ls_s1_new-campo1 = 'Value1'.
    ##NO_TEXT
    ls_s1_new-campo2 = 'Value2'.

    DATA(ls_s2_new) = CORRESPONDING ty_s2_new( ls_s1_new ).
    ##NO_TEXT
    out->write( |New Version - S2 FIELD1 (CORRESPONDING): { ls_s2_new-campo1 } | ).

    ##NO_TEXT
    DATA(lv_variavel1) = 'Hello'.

    ##NO_TEXT
    DATA(lv_variavel2) = 'World!'.

    DATA(lv_resultado) = |{ lv_variavel1 }{ lv_variavel2 }|.
    ##NO_TEXT

    out->write( |New Version - Chaining Operators: { lv_resultado }| ).

    ##NO_TEXT
    DATA(lv_nome) = 'Abap'.

    ##NO_TEXT
    DATA(lv_versao) = '7.40'.

    ##NO_TEXT
    DATA(lv_template) = | Welcome to { lv_nome } { lv_versao }|.

    ##NO_TEXT
    out->write( |New Version - String Template: { lv_template }| ).

    ##NO_TEXT
    DATA(lv_numero_delivery) = '0080003371'.

    DATA(lv_numerodelivery_formatado) = |{ lv_numero_delivery ALPHA = OUT }|.
    ##NO_TEXT

    out->write( |New Version - Embedded Expression (ALPHA): { lv_numerodelivery_formatado }| ). " Estudar mais.

    TYPES: BEGIN OF ty_flight_group_new,
             voo     TYPE /dmo/carrier_id,
             conexao TYPE /dmo/connection_id,
             preco   TYPE /dmo/flight_price,
           END OF ty_flight_group_new.

    TYPES ty_flights_group_new_t TYPE STANDARD TABLE OF ty_flight_group_new WITH EMPTY KEY.

    DATA(lt_flights_group_new) = VALUE ty_flights_group_new_t( ( voo = 'LH' conexao = '0400' preco = '100' )
                                                               ( voo = 'LH' conexao = '0401' preco = '150' )
                                                               ( voo = 'UA' conexao = '0001' preco = '200' ) ).

    LOOP AT lt_flights_group_new INTO DATA(ls_flight_group_new)
         GROUP BY ls_flight_group_new-voo.
      DATA(lv_total_preco_group)
      = REDUCE /dmo/flight_price( INIT s = 0 FOR member IN GROUP ls_flight_group_new NEXT s = s + member-preco ).
      ##NO_TEXT
      out->write( |New Version - Carrier { ls_flight_group_new-voo } Total Price (Group By): { lv_total_preco_group } | ).
    ENDLOOP.

    DATA lt_flights_new2 TYPE SORTED TABLE OF ty_flight_new WITH UNIQUE KEY carridnew connidnew.
    DATA(lt_flights_filter_new) = FILTER #( lt_flights_new2 WHERE carridnew = CONV #( 'AA' ) ).
    ##NO_TEXT

    out->write( |New Version - Filtered Flights (LH): { lines( lt_flights_filter_new ) }| ).
  ENDMETHOD.

ENDCLASS.
