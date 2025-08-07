CLASS zcl_fabap_jul2025_exer01_e_jpl DEFINITION
                                   PUBLIC
                                   FINAL
                                   CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.

  PROTECTED SECTION.

  PRIVATE SECTION.

ENDCLASS.



CLASS ZCL_FABAP_JUL2025_EXER01_E_JPL IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    DATA(lo_produto1) = NEW zcl_fabap_jul2025_exer01_jpl( i_codigo = '001'
                                                          i_prodname = 'Computador'
                                                          i_price = '1200.00' ).

    lo_produto1->adicionar_estoque( 20 ).

    out->write( |Produto:        { lo_produto1->get_prodname( ) }| ).
    out->write( |Código:         { lo_produto1->get_codigo( ) }| ).
    out->write( |Preço unitário: { lo_produto1->get_price( ) }| ).
    out->write( |Estoque atual:  { lo_produto1->get_quant( ) }| ).

    lo_produto1->remover_estoque( 5 ).
    out->write( |Produto:        { lo_produto1->get_prodname( ) }| ).
    out->write( |Estoque atual:  { lo_produto1->get_quant( ) }| ).


    lo_produto1->remover_estoque( EXPORTING i_quant = 17
                                EXCEPTIONS ex_quant_error = 1
                                           OTHERS = 2
                                ).
    IF sy-subrc <> 0.
      MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
        WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4
        INTO DATA(v_mensagem).
      out->write( v_mensagem ).
    ELSE.
      out->write( |Produto:        { lo_produto1->get_prodname( ) }| ).
      out->write( |Estoque atual:  { lo_produto1->get_quant( ) }| ).
    ENDIF.

    DATA(lv_valor_total) = lo_produto1->valor_total( ).
    out->write( |Valor total em estoque: { lv_valor_total }| ).



  ENDMETHOD.
ENDCLASS.
