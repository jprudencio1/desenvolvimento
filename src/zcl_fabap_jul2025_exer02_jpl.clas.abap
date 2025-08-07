CLASS zcl_fabap_jul2025_exer02_jpl DEFINITION
                                   PUBLIC
                                   ABSTRACT
                                   CREATE PUBLIC.

  PUBLIC SECTION.

    METHODS constructor
      IMPORTING
        i_name TYPE string
        i_id TYPE string
        i_basesalary TYPE decfloat16.

    METHODS calcular_salario
      RETURNING VALUE(r_salario) TYPE decfloat16.

      METHODS exibir_dados
        RETURNING VALUE(r_dados) TYPE string.

  PROTECTED SECTION.

    DATA g_name TYPE string.
    DATA g_id TYPE string.
    DATA g_basesalary TYPE decfloat16.

  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_FABAP_JUL2025_EXER02_JPL IMPLEMENTATION.


  METHOD calcular_salario.
    r_salario = g_basesalary .
  ENDMETHOD.


  METHOD constructor.

    g_name = i_name.
    g_id   = i_id.
    g_basesalary = i_basesalary.

  ENDMETHOD.


  METHOD exibir_dados.
    r_dados = |ID: { g_id } Name: { g_name } Salário Base: { g_basesalary } |.
  ENDMETHOD.
ENDCLASS.
