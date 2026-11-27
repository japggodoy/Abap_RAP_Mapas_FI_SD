CLASS lhc_zic_jy_mapa_imob DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
      IMPORTING REQUEST requested_authorizations FOR zic_jy_mapa_imob RESULT result.

    METHODS read FOR READ
      IMPORTING keys FOR READ zic_jy_mapa_imob RESULT result.

    METHODS lock FOR LOCK
      IMPORTING keys FOR LOCK zic_jy_mapa_imob.

    METHODS gerarpdf FOR MODIFY
      IMPORTING keys FOR ACTION zic_jy_mapa_imob~gerarpdf.

ENDCLASS.

CLASS lhc_zic_jy_mapa_imob IMPLEMENTATION.

  METHOD get_global_authorizations.
  ENDMETHOD.

  METHOD read.
  ENDMETHOD.

  METHOD lock.
  ENDMETHOD.

  METHOD gerarpdf.
    " Lê os dados da CDS ZI_JY_MAPA_IMOB
    " Ajuste os campos e filtros conforme os aliases da sua CDS
    SELECT * FROM zi_jy_mapa_imob
      INTO TABLE @DATA(lt_mapa).
    "    where rbukrs = @keys-rbukrs.
    "    and anln1 = @keys_anln1.
    "  and anlkl = keys_anlkl
    "  and gjahr = keys_gjahr
    " and poper = keys_poper
    "  and bldat = keys_bldat
    "    and racct = keys_racct.

*    BREAK-POINT.

    IF lt_mapa IS INITIAL.
      APPEND VALUE #( %msg = new_message_with_text( severity = if_abap_behv_message=>severity-warning
                                                    text     = 'Nenhum registro encontrado para gerar o PDF.' ) )
             TO reported-zic_jy_mapa_imob.
      RETURN.
    ENDIF.

    " Aqui você monta o PDF / chama rotina de geração de PDF com lt_mapa
    " e pode retornar mensagem de sucesso ao Fiori
    APPEND VALUE #( %msg = new_message_with_text( severity = if_abap_behv_message=>severity-success
                                                  text     = |PDF processado com { lines( lt_mapa ) } registro(s).| ) )
           TO reported-zic_jy_mapa_imob.
  ENDMETHOD.

ENDCLASS.

CLASS lsc_zic_jy_mapa_imob DEFINITION INHERITING FROM cl_abap_behavior_saver.
  PROTECTED SECTION.

    METHODS finalize REDEFINITION.

    METHODS check_before_save REDEFINITION.

    METHODS save REDEFINITION.

    METHODS cleanup REDEFINITION.

    METHODS cleanup_finalize REDEFINITION.

ENDCLASS.

CLASS lsc_zic_jy_mapa_imob IMPLEMENTATION.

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
