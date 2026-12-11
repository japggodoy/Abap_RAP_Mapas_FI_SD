CLASS zcl_rap_query_select DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.
    INTERFACES if_rap_query_provider.
ENDCLASS.


CLASS zcl_rap_query_select IMPLEMENTATION.
  METHOD if_rap_query_provider~select.
    TRY.
        " 1. Obtém o objeto de filtro enviado pelo Fiori / OData
        DATA(lo_filter) = io_request->get_filter( ).
        " TODO: variable is assigned but never used (ABAP cleaner)
        DATA(lt_ranges) = lo_filter->get_as_ranges( ).

        " 2. Extrai os ranges de cada campo filtrado
        lt_ranges = lo_filter->get_as_ranges( ).

        " Exemplo: ler o range específico do campo CLIENTEID
        "        DATA lt_range_cliente TYPE if_rap_query_filter=>tt_range_option.
        "        READ TABLE lt_ranges INTO DATA(ls_range_cliente)
        "             WITH KEY name = 'CLIENTEID'.
        "      IF sy-subrc = 0.
        "        lt_range_cliente = ls_range_cliente-range.
        "       ENDIF.

        " 3. Aplica a cláusula SQL gerada automaticamente pelo filtro
        DATA(lv_sql_filter) = lo_filter->get_as_sql_string( ).

        " 4.
        DATA lt_data TYPE STANDARD TABLE OF zi_jy_c_mapa_imob.
        DATA lt_page LIKE lt_data.

        " 1. Ler parâmetros de paginação
        DATA(lo_paging) = io_request->get_paging( ).
        DATA(lv_top)  = lo_paging->get_page_size( ).
        DATA(lv_skip) = lo_paging->get_offset( ).

        " 5. Seleção dos dados aplicando o filtro dinâmico ou range

        SELECT * FROM zi_jy_mapa_imob
          INTO TABLE @DATA(lt_mapa).

        IF lt_mapa IS INITIAL.    " Quantidade Registros SEM filtro

        ENDIF.

        SELECT * FROM zi_jy_mapa_imob
         "         INTO TABLE @DATA(lt_mapa)
          INTO TABLE @lt_mapa
          WHERE (lv_sql_filter).

        IF lt_mapa IS INITIAL.     " Quantidade Registros COM filtro

        ENDIF.

        "  ===================================
        " No if_rap_query_provider~select:
        " TODO: variable is assigned but never used (ABAP cleaner)
        DATA mt_filter_ranges TYPE if_rap_query_filter=>tt_name_range_pairs.

        IF io_request->get_filter( ) IS BOUND.
          TRY.
              mt_filter_ranges = io_request->get_filter( )->get_as_ranges( ).

            CATCH cx_rap_query_filter_no_range.
              " Tratar filtro não conversível em range
          ENDTRY.
        ENDIF.

        "  ===================================

        " 3. Calcular total antes de cortar a página
        DATA(lv_count) = lines( lt_mapa ).
        DATA(lv_total) = CONV int8( lv_count ).

        " 4. Aplicar skip e top apenas se a paginação estiver ativa e não for ilimitada
        IF lv_top > 0 AND lv_top <> if_rap_query_paging=>page_size_unlimited.
          DATA(lv_from) = lv_skip + 1.
          DATA(lv_to)   = lv_skip + lv_top.

          IF lv_from <= lv_count.
            IF lv_to > lv_count.
              lv_to = lv_count.
            ENDIF.
            APPEND LINES OF lt_mapa FROM lv_from TO lv_to TO lt_page.
          ENDIF.
        ELSE.
          lt_page = lt_mapa.
        ENDIF.

        " 5. Devolver total e apenas a página solicitada
        IF io_request->is_total_numb_of_rec_requested( ).
          io_response->set_total_number_of_records( lv_total ).
        ENDIF.

        io_response->set_data( lt_page ).

        "       cl_salv_table=>factory( IMPORTING
        "                               " TODO: variable is assigned but never used (ABAP cleaner)
        "                                        r_salv_table = DATA(alv_table)
        "                            CHANGING  t_table      = lt_mapa ).

        "     SELECT pedido_id  AS pedidoid,
        "            cliente_id AS clienteid,
        "            status     AS status,
        "             valor_total AS valortotal
        "        FROM ztab_pedido
        "      WHERE (lv_sql_filter)
        "        INTO CORRESPONDING FIELDS OF TABLE @lt_pedidos
        "        UP TO @lv_top ROWS OFFSET @lv_skip.

        " Se o consumidor pedir contagem total de registros
        " Se passar de X poderá não exibir nenhum registro
        "    IF io_request->is_total_numb_of_rec_requested( ).
        "     SELECT COUNT(*) FROM zi_jy_mapa_imob
        "          WHERE (lv_sql_filter)
        "          INTO @DATA(lv_total).
        "         io_response->set_total_number_of_records( lv_total ).
        "      ENDIF.

        "        io_response->set_data( lt_mapa ).

        " ==================================================================================
        " Exemplo: serializar lt_ranges (ex.: JSON via /ui2/cl_json ou tabela Z por campo)
        "       DATA(lv_json_ranges) = /ui2/cl_json=>serialize( data = lt_ranges ).

        GET TIME STAMP FIELD DATA(lv_tstamp).

        DATA(ls_filtro_z) = VALUE ztjy_filtro_pdf( uname      = sy-uname
                                                   context_id = 'ZI_JY_C_MAPA_IMOB=============BD'
                                                   tstamp     = lv_tstamp
                                                   ranges     = lv_sql_filter ).

        MODIFY ztjy_filtro_pdf FROM @ls_filtro_z.
        " =====================================================================0

      CATCH cx_rap_query_filter_no_range
            cx_rap_query_provider INTO DATA(lx_rap).
        RAISE EXCEPTION NEW zcx_rap_query_error( previous = lx_rap ).

    ENDTRY.
  ENDMETHOD.







ENDCLASS.
