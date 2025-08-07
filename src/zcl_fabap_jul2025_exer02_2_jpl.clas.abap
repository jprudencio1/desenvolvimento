CLASS zcl_fabap_jul2025_exer02_2_jpl DEFINITION
                                     PUBLIC
                                     INHERITING FROM zcl_fabap_jul2025_exer02_jpl
                                     FINAL
                                     CREATE PUBLIC .

  PUBLIC SECTION.

    METHODS constructor
      IMPORTING
        i_name TYPE string
        i_id TYPE string
        i_basesalary TYPE decfloat16
        i_bonus TYPE decfloat16.

    METHODS calcular_salario REDEFINITION.

  PROTECTED SECTION.

  PRIVATE SECTION.

    DATA g_bonus TYPE decfloat16.

ENDCLASS.



CLASS ZCL_FABAP_JUL2025_EXER02_2_JPL IMPLEMENTATION.


  METHOD calcular_salario.

    r_salario = g_bonus + g_basesalary.

  ENDMETHOD.


  METHOD CONSTRUCTOR.

    super->constructor( i_name = i_name i_id = i_id i_basesalary = i_basesalary ).
    g_bonus = i_bonus.

  ENDMETHOD.
ENDCLASS.
