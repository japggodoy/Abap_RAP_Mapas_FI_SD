CLASS lhc_zi_jy_mapa_imob DEFINITION INHERITING FROM cl_abap_behavior_handler.


  PRIVATE SECTION.

    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR _MapaImob RESULT result.

    METHODS read FOR READ
      IMPORTING keys FOR READ _MapaImob RESULT result.

    METHODS lock FOR LOCK
      IMPORTING keys FOR LOCK _MapaImob.

    METHODS gerarpdf
      FOR MODIFY
      IMPORTING
        keys   FOR ACTION _MapaImob~gerarpdf.
"      RESULT
 "       result.

ENDCLASS.

CLASS lhc_zi_jy_mapa_imob IMPLEMENTATION.

  METHOD get_instance_authorizations.
  ENDMETHOD.

  METHOD read.
  ENDMETHOD.

  METHOD lock.
  ENDMETHOD.

  METHOD gerarpdf.

    IF sy-subrc IS INITIAL.

    ENDIF.

    SELECT SINGLE ranges
        FROM ztjy_filtro_pdf
        WHERE uname      = @sy-uname
          AND context_id = @sy-xprog    "'ZI_JY_C_MAPA_IMOB=============BD'
        INTO @DATA(lv_ranges).
    "    IF sy-subrc is initial AND ls_filter-range IS NOT INITIAL.
    "      MOVE-CORRESPONDING ls_filter-range TO lt_range_campo.
    "    ENDIF.



    TRY.

        SELECT * FROM zi_jy_mapa_imob
         INTO TABLE @DATA(lt_mapa).

        IF lt_mapa IS INITIAL.    "Quantidade Registros SEM filtro


        ENDIF.

        SELECT * FROM zi_jy_mapa_imob
    "         INTO TABLE @DATA(lt_mapa)
            INTO TABLE @lt_mapa
          WHERE (lv_ranges).

        IF lt_mapa IS INITIAL.    "Quantidade Registros SEM filtro


        ENDIF.

        CATCH zcx_rap_query_error INTO DATA(lx_err).
      " 1. Obter a mensagem de erro (se a classe implementar IF_MESSAGE / get_text)
      DATA(lv_msg) = lx_err->get_text( ).

      " 2. Tratar localmente (ex.: registrar log, limpar resultado, preencher mensagem)
"      CLEAR rv_pdf.
      " Ex.: ev_mensagem = lv_msg. ou gravar em tabela/log/BAL


"      CATCH cx_rap_query_filter_no_range
 "   cx_rap_query_provider INTO DATA(lx_rap).
  "      RAISE EXCEPTION NEW zcx_rap_query_error( previous = lx_rap ).

    ENDTRY.

  ENDMETHOD.

ENDCLASS.

CLASS lsc_zi_jy_mapa_imob DEFINITION INHERITING FROM cl_abap_behavior_saver.
  PROTECTED SECTION.

    METHODS finalize REDEFINITION.

    METHODS check_before_save REDEFINITION.

    METHODS save REDEFINITION.

    METHODS cleanup REDEFINITION.

    METHODS cleanup_finalize REDEFINITION.

ENDCLASS.

CLASS lsc_zi_jy_mapa_imob IMPLEMENTATION.

  METHOD finalize.
  ENDMETHOD.

  METHOD check_before_save.
  ENDMETHOD.

  METHOD save.
  ENDMETHOD.

  METHOD cleanup.
  ENDMETHOD.

  METHOD cleanup_finalize.
  ENDMETHOD.

ENDCLASS.
