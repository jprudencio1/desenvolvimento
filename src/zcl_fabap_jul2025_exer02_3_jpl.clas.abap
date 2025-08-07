CLASS zcl_fabap_jul2025_exer02_3_jpl DEFINITION
                                     PUBLIC
                                     INHERITING FROM zcl_fabap_jul2025_exer02_jpl
                                     FINAL
                                     CREATE PUBLIC.

  PUBLIC SECTION.
    METHODS constructor
      IMPORTING
        i_name TYPE string
        i_id TYPE string
        i_basesalary TYPE decfloat16
        i_eHours TYPE i.

    METHODS calcular_salario REDEFINITION.

  PROTECTED SECTION.
  PRIVATE SECTION.
    DATA g_eHours TYPE i.
ENDCLASS.



CLASS ZCL_FABAP_JUL2025_EXER02_3_JPL IMPLEMENTATION.


  METHOD calcular_salario.

    r_salario = g_basesalary * g_eHours.

  ENDMETHOD.


  METHOD constructor.

    super->constructor( i_name = i_name i_id = i_id i_basesalary = i_basesalary ).

    g_eHours = i_eHours.

  ENDMETHOD.
ENDCLASS.
