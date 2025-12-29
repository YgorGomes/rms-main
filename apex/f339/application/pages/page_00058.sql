prompt --application/pages/page_00058
begin
--   Manifest
--     PAGE: 00058
--   Manifest End
wwv_flow_imp.component_begin (
 p_version_yyyy_mm_dd=>'2024.11.30'
,p_release=>'24.2.11'
,p_default_workspace_id=>14422258495952708
,p_default_application_id=>339
,p_default_id_offset=>119132433203042183
,p_default_owner=>'RMSOWN'
);
wwv_flow_imp_page.create_page(
 p_id=>58
,p_name=>'RMS-DETALHAMENTO DA COMPRA (PROTOCOLO)'
,p_alias=>'BFN-DETALHAMENTO-DA-COMPRA-PROTOCOLO'
,p_page_mode=>'MODAL'
,p_step_title=>'Pagamento de protocolo'
,p_autocomplete_on_off=>'OFF'
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'.ValorTotal{',
'    font-size: 21px;',
'    margin-left: 50px;',
'}',
'',
'.Produto{',
'    margin-left: -15px;',
'}',
'',
'.t-Region .t-Region-body {',
'    font-size: 17px;',
'    margin-left: 12px;',
'}',
'',
'.t-Region .t-Region-body {',
'    padding: 16px;',
'    padding-top: 0px;',
'}',
'#dValor {',
'    font-weight: 600;',
'    color: #242424;',
'    font-size: 24px;',
'}',
'#dValorLabel {',
'    font-weight: 600;',
'    color: #CE1D1D;',
'    font-size: 24px;',
'}'))
,p_step_template=>wwv_flow_imp.id(251255879017003865)
,p_page_template_options=>'#DEFAULT#'
,p_dialog_height=>'500'
,p_dialog_width=>'1000'
,p_page_component_map=>'23'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(224450830891313736)
,p_plug_name=>'selos'
,p_region_template_options=>'#DEFAULT#:t-Region--removeHeader:t-Region--textContent:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>50
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_grid_column_span=>5
,p_plug_display_column=>7
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div>',
'<img src="#APP_IMAGES#selopci.png" width="150px" height="69px"  /> <img src="#APP_IMAGES#selossl.png" width="148px" height="69px" />',
'</div>'))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(300744152961829120)
,p_plug_name=>'Buttons'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(401049327609715723)
,p_plug_display_sequence=>10
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_display_point=>'REGION_POSITION_03'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(300744353537829122)
,p_plug_name=>'Dados'
,p_region_template_options=>'#DEFAULT#:t-Region--removeHeader:t-Region--textContent:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>20
,p_include_in_reg_disp_sel_yn=>'Y'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(300745883695829137)
,p_plug_name=>'Produto'
,p_region_template_options=>'#DEFAULT#:t-Region--removeHeader:t-Region--textContent:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>40
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_grid_column_span=>9
,p_plug_display_column=>3
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="Produto">',
' <p><b>Protocolo: </b> &P58_PROTOCOLO. </p>',
' <p><b>Data: </b> &P58_DATA. <b>Hora: </b> &P58_HORA. </p>',
' <p><b>Credenciado: </b> &P58_PREST. </p>',
' <p><b>Cidade Agendamento: </b> &P58_CITY. </p>',
' <br>',
' <p><spam id="dValor"><b>Valor a pagar: </b> </spam><spam id="dValorLabel">R$&P58_DSP_VALOR_PRODUTO. </spam></p>',
'</div>',
''))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(306828203413126857)
,p_plug_name=>'LISTA_PAGAMENTO'
,p_region_template_options=>'#DEFAULT#:margin-right-lg'
,p_component_template_options=>'t-WizardSteps--displayLabels'
,p_plug_template=>wwv_flow_imp.id(401048254937715723)
,p_plug_display_sequence=>40
,p_plug_display_point=>'REGION_POSITION_01'
,p_list_id=>wwv_flow_imp.id(223068833606213039)
,p_plug_source_type=>'NATIVE_LIST'
,p_list_template_id=>wwv_flow_imp.id(401135012686715776)
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(587100515822574440)
,p_plug_name=>unistr('Cart\00E3o Selecionado')
,p_region_name=>'RegionCartoes'
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--textContent:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>30
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_grid_column_span=>6
,p_plug_display_column=>3
,p_location=>'WEB_SOURCE'
,p_web_src_module_id=>wwv_flow_imp.id(243373320700161551)
,p_query_where=>'IDCARTAOFORMAPAGAMENTO = :P58_ID_FORMA_PAGAMENTO'
,p_source_post_processing=>'WHERE_ORDER_BY_CLAUSE'
,p_lazy_loading=>false
,p_plug_source_type=>'NATIVE_CARDS'
,p_plug_query_num_rows_type=>'SCROLL'
,p_plug_query_no_data_found=>unistr('Nenhum cart\00E3o cadastrado')
,p_show_total_row_count=>false
);
wwv_flow_imp_page.create_card(
 p_id=>wwv_flow_imp.id(223065462146205343)
,p_region_id=>wwv_flow_imp.id(587100515822574440)
,p_layout_type=>'ROW'
,p_title_adv_formatting=>false
,p_title_column_name=>'NOMETITULAR'
,p_sub_title_adv_formatting=>false
,p_sub_title_column_name=>'NUMEROEXIBICAO'
,p_body_adv_formatting=>false
,p_second_body_adv_formatting=>false
,p_icon_source_type=>'URL'
,p_icon_image_url=>'#APP_IMAGES#&BANDEIRA..png'
,p_icon_css_classes=>'iconeCartao'
,p_icon_position=>'START'
,p_media_adv_formatting=>false
,p_pk1_column_name=>'IDCARTAOFORMAPAGAMENTO'
);
wwv_flow_imp_shared.create_web_source_comp_param(
 p_id=>wwv_flow_imp.id(223066042768205345)
,p_page_id=>58
,p_web_src_param_id=>wwv_flow_imp.id(243379008800208676)
,p_page_plug_id=>wwv_flow_imp.id(587100515822574440)
,p_value_type=>'ITEM'
,p_value=>'GLOBAL_ID_BENEFICIARIO_IUGU'
);
wwv_flow_imp_shared.create_web_source_comp_param(
 p_id=>wwv_flow_imp.id(223066565169205345)
,p_page_id=>58
,p_web_src_param_id=>wwv_flow_imp.id(243376440945174845)
,p_page_plug_id=>wwv_flow_imp.id(587100515822574440)
,p_value_type=>'NULL'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(223061661052205329)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(300744152961829120)
,p_button_name=>'BTN_FINALIZAR_COMPRA'
,p_button_action=>'REDIRECT_URL'
,p_button_template_options=>'#DEFAULT#:t-Button--danger:t-Button--iconLeft'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'Finalizar Pagamento'
,p_button_position=>'BELOW_BOX'
,p_button_alignment=>'RIGHT'
,p_button_redirect_url=>'javascript:fncConfirmaPgto(''EFETIVAR_COBRANCA'', ''&P58_DSP_VALOR_PRODUTO.'');'
,p_icon_css_classes=>'fa-check'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(223062038023205331)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(300744152961829120)
,p_button_name=>'BTN_VOLTAR'
,p_button_static_id=>'btnVoltar'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--danger:t-Button--simple:t-Button--iconLeft:t-Button--hoverIconPush:t-Button--gapRight'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'Voltar'
,p_button_position=>'BELOW_BOX'
,p_button_alignment=>'LEFT'
,p_button_redirect_url=>'f?p=&APP_ID.:57:&SESSION.::&DEBUG.:39::'
,p_icon_css_classes=>'fa-arrow-left'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(223068398907205351)
,p_branch_name=>'BTN_FINALIZAR_COMPRA'
,p_branch_action=>'f?p=&APP_ID.:3:&SESSION.::&DEBUG.:3:P3_NUM_PROTOCOLO:&P58_NUMEROPROTOCOLO.&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>10
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(220548984501035959)
,p_name=>'P58_VALOR'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(300744353537829122)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(220549080331035960)
,p_name=>'P58_NUMEROPROTOCOLO'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(300744353537829122)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(220550066233035970)
,p_name=>'P58_DSP_PAGAMENTO'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(300744353537829122)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(223062756862205336)
,p_name=>'P58_ID_FORMA_PAGAMENTO'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(300744353537829122)
,p_use_cache_before_default=>'NO'
,p_item_default=>'P58_ID_FORMA_PAGAMENTO'
,p_item_default_type=>'ITEM'
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(223063199601205338)
,p_name=>'P58_ID_PROTOCOLO'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(300744353537829122)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(223064007414205338)
,p_name=>'P58_DSP_VALOR_PRODUTO'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(300744353537829122)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(224449777616313725)
,p_name=>'P58_PROTOCOLO'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(300745883695829137)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(224449882720313726)
,p_name=>'P58_ESPE'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(300745883695829137)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(224450026345313727)
,p_name=>'P58_DATA'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(300745883695829137)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(224450094394313728)
,p_name=>'P58_HORA'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(300745883695829137)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(224450161808313729)
,p_name=>'P58_PREST'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(300745883695829137)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(224450321732313730)
,p_name=>'P58_CITY'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(300745883695829137)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(223066932752205349)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'PRC_REALIZA_COBRANCA'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'V_EXISTE NUMBER;',
'V_RETORNO NUMBER;',
'V_ID_IUGU VARCHAR2(1000);',
'--',
'BEGIN',
'  SELECT COUNT(*) INTO V_EXISTE',
'    FROM CRM_PROTOCOLO_PAGAMENTO PRPG',
'   WHERE PRPG.ID_PROTOCOLO = :P58_ID_PROTOCOLO;',
'  --',
'  SELECT CLBE.ID_BENEFICIARIO_IUGU INTO V_ID_IUGU',
'    FROM RMS_CLIENTE_BENEFICIARIO  CLBE',
'  WHERE CLBE.ID = :GLOBAL_ID_CLIENTE_BENEFICIARIO;',
'  --',
'  IF V_EXISTE = 0',
'   THEN',
'    INSERT INTO CRM_PROTOCOLO_PAGAMENTO (ID_PROTOCOLO, TIPO, STATUS, ID_BENEFICIARIO_IUGU, ID_FORMA_PAGAMENTO, DATA, USUARIO) ',
'        VALUES (:P58_ID_PROTOCOLO, ''S'', ''P'', V_ID_IUGU, :P58_ID_FORMA_PAGAMENTO, SYSDATE, :GLOBAL_APP_USER);',
'   END IF;',
'',
' PKG_INTEGRACOES_IUGU.PRC_COBRANCA_DIRETA_IUGU(P_ID_CLIENTE_BENEFICIARIO   => :GLOBAL_ID_CLIENTE_BENEFICIARIO,',
'                                                            P_ID_CARTAO_FORMA_PAGAMENTO => :P58_ID_FORMA_PAGAMENTO,',
'                                                            P_ITENS_DESCRICAO           => :P58_DSP_PAGAMENTO,',
'                                                            P_ITENS_QUANTIDADE          => 1,',
'                                                            P_ITENS_PRECO_CENTAVOS      => REPLACE(FNC_MASCARA_MONETARIA(:P58_VALOR),'',''),',
'                                                            P_PARCELA                   => 1,',
'                                                            P_DESCONTO_CENTAVOS         => 0,',
'                                                            P_ID_PROTOCOLO              => :P58_ID_PROTOCOLO,',
'                                                            PO_RETORNO                  => V_RETORNO); ',
' ',
'  IF V_RETORNO = 0 THEN',
'    RAISE_APPLICATION_ERROR(-20001,''Falha ao realizar o pagamento'');',
'  ELSE',
'    UPDATE CRM_PROTOCOLO_PAGAMENTO PRPG',
'       SET PRPG.STATUS = ''S''',
'     WHERE PRPG.ID_PROTOCOLO = :P58_ID_PROTOCOLO;',
'  END IF;',
'',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_process_error_message=>'Falha ao realizar o pagamento, tente novamente mais tarde.'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when=>'EFETIVAR_COBRANCA'
,p_process_when_type=>'REQUEST_IN_CONDITION'
,p_process_success_message=>'Pagamento realizado com sucesso.'
,p_internal_uid=>103934499549163166
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(220550148067035971)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'PRC_CARREGA_DADOS'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT V.numeroprotocolo INTO :P58_NUMEROPROTOCOLO',
'  FROM VW_AGENDAMENTOS_PORTAL V',
' WHERE V.idprotocolo = :P58_ID_PROTOCOLO;',
'--',
unistr('/*SELECT (''Pagamento referente \00E0  '' || initcap(ESPECIALIDADE) || '' em '' || DATACONFIRMADA || '' \00E0s '' || HORACONFIRMADA || '' horas.'' '),
'       || '' No prestador '' ||',
'       initcap(PRESTADORSEGMENTO)||'' '' || initcap(PRESTADOR) || '' em '' ||',
unistr('       initcap(CIDADEPRESTADOR) || ''/'' || upper(ESTADOPRESTADOR) || ''. Protocolo n\00BA '' || v.NUMEROPROTOCOLO) DSP_PRODUTO'),
'	INTO :P58_DSP_PRODUTO',
'   FROM VW_AGENDAMENTOS_PORTAL V',
'  WHERE V.idprotocolo = :P58_ID_PROTOCOLO;*/',
'--',
'SELECT ''Protocolo: ''|| NUMEROPROTOCOLO || '' - '' || to_char(DATACONFIRMADA, ''DD/MM/YYYY'') || ''-'' || HORACONFIRMADA || ''hr - '' || initcap(ESPECIALIDADE) || '' / '' || ',
'       initcap(PRESTADORSEGMENTO)||'' '' || initcap(PRESTADOR) DESP',
'	INTO :P58_DSP_PAGAMENTO',
'   FROM VW_AGENDAMENTOS_PORTAL V',
'  WHERE V.idprotocolo = :P58_ID_PROTOCOLO;',
'--',
'SELECT FNC_MASCARA_MONETARIA(:P58_VALOR) INTO :P58_DSP_VALOR_PRODUTO',
'  FROM DUAL;',
'--',
'SELECT v.NUMEROPROTOCOLO,',
'       initcap(ESPECIALIDADE),',
'       DATACONFIRMADA,',
'       HORACONFIRMADA, ',
'       initcap(PRESTADOR),',
'       initcap(CIDADEPRESTADOR) || ''/'' || upper(ESTADOPRESTADOR) cidade',
'  INTO :P58_PROTOCOLO,',
'       :P58_ESPE,',
'       :P58_DATA,',
'       :P58_HORA,',
'       :P58_PREST,',
'       :P58_CITY',
'   FROM VW_AGENDAMENTOS_PORTAL V',
'  WHERE V.idprotocolo = :P58_ID_PROTOCOLO;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>101417714863993788
);
wwv_flow_imp.component_end;
end;
/
