CLASS zcl_fabap_jul2025_exer01_jpl DEFINITION
                                   PUBLIC
                                   FINAL
                                   CREATE PUBLIC.



  PUBLIC SECTION.
    METHODS CONSTRUCTOR
        IMPORTING
            i_codigo TYPE string
            i_prodname TYPE string
            i_price TYPE decfloat16.

    METHODS adicionar_estoque
        IMPORTING
            i_quant TYPE i.
    METHODS remover_estoque
    IMPORTING i_quant TYPE i
    EXCEPTIONS ex_quant_error.

    METHODS valor_total
        RETURNING VALUE(r_price) TYPE decfloat16.

    METHODS get_prodname
        RETURNING VALUE(r_prodname) TYPE string.
    METHODS get_codigo
        RETURNING VALUE(r_codigo) TYPE string.
    METHODS get_price
        RETURNING VALUE(r_price)  TYPE decfloat16.
    METHODS get_quant
        RETURNING VALUE(r_quant)  TYPE i.

  PROTECTED SECTION.
  PRIVATE SECTION.
    DATA gv_codigo TYPE string.
    DATA gv_prodname TYPE string.
    DATA gv_price TYPE decfloat16.
    DATA gv_quant TYPE i.

ENDCLASS.



CLASS ZCL_FABAP_JUL2025_EXER01_JPL IMPLEMENTATION.


  METHOD adicionar_estoque.
    gv_quant += i_quant.
  ENDMETHOD.                "Adicionar stock


  METHOD constructor.

    gv_codigo = i_codigo.
    gv_prodname = i_prodname.
    gv_price = i_price.
    gv_quant = 0.           "Inicializado a 0

  ENDMETHOD.                "Construtor


  METHOD get_codigo.
    r_codigo = gv_codigo.
  ENDMETHOD.


  METHOD get_price.
    r_price = gv_price.
  ENDMETHOD.


  METHOD get_prodname.
    r_prodname = gv_prodname.
  ENDMETHOD.


  METHOD get_quant.
    r_quant = gv_quant.
  ENDMETHOD.


  METHOD remover_estoque.
    if i_quant <= gv_quant.
        gv_quant = gv_quant - i_quant.
    else.
        MESSAGE s001(zfabap_jul2025_jpl) WITH i_quant
                                              gv_quant
        DISPLAY LIKE 'E'
        RAISING ex_quant_error.

    ENDIF.
  ENDMETHOD.            "


  METHOD valor_total.
    r_price = gv_quant * gv_price.
  ENDMETHOD.
ENDCLASS.
