CLASS zcl_fabap_jul2025_exer02_4_jpl DEFINITION
                                     PUBLIC
                                     FINAL
                                     CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.

  PROTECTED SECTION.

  PRIVATE SECTION.

ENDCLASS.



CLASS ZCL_FABAP_JUL2025_EXER02_4_JPL IMPLEMENTATION.


    METHOD if_oo_adt_classrun~main.

        DATA lt_funcionarios TYPE TABLE OF REF TO zcl_fabap_jul2025_exer02_jpl.

        DATA(lo_integral) = NEW zcl_fabap_jul2025_exer02_2_jpl( i_name = 'Marcos'
                                                                i_id = 'T001'
                                                                i_basesalary = '4500.00'
                                                                i_bonus = '560' ).

        DATA(lo_horista) = NEW zcl_fabap_jul2025_exer02_3_jpl( i_name = 'Angela'
                                                               i_id = 'T002'
                                                               i_basesalary = '4350.00'
                                                               i_eHours = 240 ).

        APPEND lo_integral TO lt_funcionarios.
        APPEND lo_horista TO lt_funcionarios.

        LOOP AT lt_funcionarios INTO DATA(lo_funcionario).
            out->write( lo_funcionario->exibir_dados(  ) ).
            out->write( |Salário Calculado: { lo_funcionario->calcular_salario(  ) }| ).
            out->write( | ______________________ | ).
        ENDLOOP.

    ENDMETHOD.
ENDCLASS.
