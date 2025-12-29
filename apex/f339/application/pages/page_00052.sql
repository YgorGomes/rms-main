prompt --application/pages/page_00052
begin
--   Manifest
--     PAGE: 00052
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
 p_id=>52
,p_name=>'RMS-PORTAL-BENE-INFO-PRESTADOR'
,p_alias=>'RMS-INFO-PRESTADOR'
,p_page_mode=>'MODAL'
,p_step_title=>unistr('Informa\00E7\00F5es Gerais')
,p_autocomplete_on_off=>'OFF'
,p_javascript_code=>wwv_flow_string.join(wwv_flow_t_varchar2(
'function abrirLink() {',
'    window.open(apex.item("P52_COMO").getValue(), ''_blank'');',
'}',
'function callUber(){',
'   window.open(apex.item("P52_UBER_LINK").getValue(), ''_blank''); ',
'}'))
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'.apex-item-checkbox .apex-item-option input+label {',
'    pointer-events: none;',
'}   ',
'#P52_VALOR_DISPLAY {',
'    font-weight: 600;',
'    color: #9E9E9E;',
'    font-size: 35px;',
'    text-decoration: line-through;',
'}',
'#P52_VALOR_RMS_DISPLAY {',
'    font-weight: 600;',
'    color: #CE1D1D;',
'    font-size: 35px;',
'',
'}',
'',
'#P52_VALOR_RMS_CONSULTAS_DISPLAY {',
'    font-weight: 600;',
'    color: #CE1D1D;',
'    font-size: 35px;',
'',
'}',
'',
'#btnUber {',
'    background-color:#242424;',
'}',
'',
'.t-Form-fieldContainer--floatingLabel .t-Form-inputContainer .apex-item-display-only {',
'    border-radius: 10px;',
'}'))
,p_step_template=>wwv_flow_imp.id(251255879017003865)
,p_page_template_options=>'#DEFAULT#'
,p_dialog_height=>'800'
,p_dialog_width=>'1200'
,p_page_component_map=>'17'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(219686503880732667)
,p_plug_name=>'&P52_PRESTADOR.'
,p_region_template_options=>'#DEFAULT#:t-Region--stacked:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>20
,p_include_in_reg_disp_sel_yn=>'Y'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(219687101785732673)
,p_plug_name=>'Campos'
,p_parent_plug_id=>wwv_flow_imp.id(219686503880732667)
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--removeHeader:t-Region--noBorder:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>10
,p_plug_display_point=>'SUB_REGIONS'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(220678058859384657)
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
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(220222934132076033)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(220678058859384657)
,p_button_name=>'BTN_AGENDAR'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--iconLeft:t-Button--gapLeft'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'Agendar'
,p_button_position=>'BELOW_BOX'
,p_button_alignment=>'RIGHT'
,p_button_redirect_url=>'f?p=&APP_ID.:4:&SESSION.::&DEBUG.::P4_ID_PRESTADOR,P4_ID_PRESTADOR_ESPECIALIDADE:&P52_ID_PRESTADOR.,&P52_ID_PRESTADOR_ESPECIALIDADE.'
,p_icon_css_classes=>'fa-send-o'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(220678187944384658)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(220678058859384657)
,p_button_name=>'VOLTAR'
,p_button_action=>'DEFINED_BY_DA'
,p_button_template_options=>'#DEFAULT#:t-Button--danger:t-Button--simple:t-Button--iconLeft:t-Button--hoverIconPush'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'Voltar'
,p_button_position=>'BELOW_BOX'
,p_button_alignment=>'LEFT'
,p_warn_on_unsaved_changes=>null
,p_icon_css_classes=>'fa-arrow-left'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(220546358767035933)
,p_button_sequence=>80
,p_button_plug_id=>wwv_flow_imp.id(219687101785732673)
,p_button_name=>'BTN_COMO_CHEGAR'
,p_button_action=>'REDIRECT_URL'
,p_button_template_options=>'#DEFAULT#:t-Button--large:t-Button--danger:t-Button--link:t-Button--iconLeft:t-Button--gapTop:t-Button--padBottom'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'Como chegar?'
,p_button_redirect_url=>'javascript:abrirLink()'
,p_button_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'',
' V_VALIDA NUMBER;',
'',
'BEGIN',
'',
'  SELECT COUNT(1)',
'    INTO V_VALIDA',
'    FROM RMS_PRESTADOR',
'   WHERE LATITUDE IS NOT NULL',
'     AND LONGITUDE IS NOT NULL',
'     AND ID = :P52_ID_PRESTADOR;',
'',
'     IF V_VALIDA > 0 THEN',
'      RETURN TRUE;',
'     ELSE',
'      RETURN FALSE;',
'     END IF;',
'',
'END;'))
,p_button_condition2=>'PLSQL'
,p_button_condition_type=>'FUNCTION_BODY'
,p_icon_css_classes=>'fa-map-marker'
,p_grid_new_row=>'N'
,p_grid_new_column=>'Y'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(220550348705035973)
,p_button_sequence=>90
,p_button_plug_id=>wwv_flow_imp.id(219687101785732673)
,p_button_name=>'uber'
,p_button_static_id=>'btnUber'
,p_button_action=>'REDIRECT_URL'
,p_button_template_options=>'#DEFAULT#:t-Button--danger:t-Button--gapLeft:t-Button--gapRight:t-Button--gapTop:t-Button--padBottom'
,p_button_template_id=>wwv_flow_imp.id(401137767114715783)
,p_button_image_alt=>'Chamar Uber'
,p_button_redirect_url=>'javascript:callUber()'
,p_button_condition_type=>'NEVER'
,p_grid_new_row=>'N'
,p_grid_new_column=>'Y'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(135713457966407400)
,p_name=>'P52_LABEL_VALOR'
,p_item_sequence=>160
,p_item_plug_id=>wwv_flow_imp.id(219687101785732673)
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'v_retorno varchar2(100);',
'',
'BEGIN',
'    IF :P50_TIPO = 1 AND :P50_TIPO_CATEGORIA = 25 THEN',
'',
'        v_retorno := ''Valor RMS a partir de'';',
'',
'    ELSIF :P50_TIPO = 1  THEN',
'',
'       v_retorno := ''Valor RMS'';',
'',
'    ELSE ',
'        v_retorno := ''Valor RMS a partir de'';',
'',
'    END IF;',
'',
'    RETURN V_RETORNO;',
'        ',
'END;'))
,p_source_type=>'FUNCTION_BODY'
,p_source_language=>'PLSQL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(135713620647407401)
,p_name=>'P52_VALOR_SUJEITO_ALTERACAO'
,p_item_sequence=>170
,p_item_plug_id=>wwv_flow_imp.id(219687101785732673)
,p_prompt=>unistr('<h3>(*Sujeito a altera\00E7\00E3o)</h3>')
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_colspan=>5
,p_grid_column=>6
,p_display_when=>'P50_TIPO'
,p_display_when2=>'1'
,p_display_when_type=>'VAL_OF_ITEM_IN_COND_EQ_COND2'
,p_field_template=>wwv_flow_imp.id(401136623207715780)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(161823584385205589)
,p_name=>'P52_VALOR_EXAME'
,p_item_sequence=>150
,p_item_plug_id=>wwv_flow_imp.id(219687101785732673)
,p_prompt=>'&NBSP.'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_colspan=>7
,p_grid_column=>2
,p_display_when=>'P50_TIPO'
,p_display_when2=>'2'
,p_display_when_type=>'VAL_OF_ITEM_IN_COND_EQ_COND2'
,p_field_template=>wwv_flow_imp.id(401136623207715780)
,p_item_template_options=>'#DEFAULT#'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'format', 'HTML',
  'send_on_page_submit', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(204340537507001132)
,p_name=>'P52_VALOR_RMS_CONSULTAS'
,p_item_sequence=>130
,p_item_plug_id=>wwv_flow_imp.id(219687101785732673)
,p_display_as=>'NATIVE_HIDDEN'
,p_display_when=>'P50_TIPO'
,p_display_when2=>'1'
,p_display_when_type=>'VAL_OF_ITEM_IN_COND_EQ_COND2'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(219686573433732668)
,p_name=>'P52_PRESTADOR'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(219686503880732667)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(219686702524732669)
,p_name=>'P52_ID_ESPECIALIDADE'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(219686503880732667)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(219686792487732670)
,p_name=>'P52_ID_PRESTADOR'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(219686503880732667)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(219686846816732671)
,p_name=>'P52_ID_PRESTADOR_ESPECIALIDADE'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(219686503880732667)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(220222170185076025)
,p_name=>'P52_ESPECIALIDADE'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(219687101785732673)
,p_prompt=>'Especialidade:'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_template_options=>'#DEFAULT#'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(220222279891076026)
,p_name=>'P52_ENDERECO'
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(219687101785732673)
,p_prompt=>unistr('Endere\00E7o:')
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_colspan=>8
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_template_options=>'#DEFAULT#'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(220222369335076027)
,p_name=>'P52_FORMAS'
,p_item_sequence=>100
,p_item_plug_id=>wwv_flow_imp.id(219687101785732673)
,p_prompt=>'Formas de Pgto. do Prestador:'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_display_when=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'V_COUNT NUMBER;',
'',
'BEGIN',
'',
'SELECT count(*)',
'INTO V_COUNT',
'FROM VW_PRESTADOR_ESPECIALIDADE_PORTAL',
'WHERE ID_PRESTADOR = :P52_ID_PRESTADOR',
'AND ID_FORMA_PAGAMENTO IS NOT NULL;',
'',
'IF V_COUNT > 0 THEN',
'    RETURN TRUE;',
'ELSE',
'    RETURN FALSE;',
'END IF;',
'',
'END;'))
,p_display_when2=>'PLSQL'
,p_display_when_type=>'FUNCTION_BODY'
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_template_options=>'#DEFAULT#'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(220222506100076028)
,p_name=>'P52_ACESSIBILIDADE'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(219687101785732673)
,p_prompt=>'Acessibilidade:'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_template_options=>'#DEFAULT#'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(220222600360076029)
,p_name=>'P52_ESTACIONAMENTO'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(219687101785732673)
,p_prompt=>'Estacionamento:'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_template_options=>'#DEFAULT#'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(220222651893076030)
,p_name=>'P52_EXAME'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(219687101785732673)
,p_prompt=>'Realiza exames no local:'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_template_options=>'#DEFAULT#'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(220222764174076031)
,p_name=>'P52_VALOR'
,p_item_sequence=>110
,p_item_plug_id=>wwv_flow_imp.id(219687101785732673)
,p_prompt=>'Valor Particular:'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_colspan=>4
,p_grid_column=>4
,p_field_template=>wwv_flow_imp.id(401136623207715780)
,p_item_template_options=>'#DEFAULT#'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(220222897950076032)
,p_name=>'P52_VALOR_RMS'
,p_item_sequence=>120
,p_item_plug_id=>wwv_flow_imp.id(219687101785732673)
,p_prompt=>'&P52_LABEL_VALOR.'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_colspan=>3
,p_field_template=>wwv_flow_imp.id(401136623207715780)
,p_item_template_options=>'#DEFAULT#'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(220546273032035932)
,p_name=>'P52_COMO'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(219686503880732667)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(220550450215035974)
,p_name=>'P52_UBER_LINK'
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(219686503880732667)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(220678316051384659)
,p_name=>'BTN_VOLTAR'
,p_event_sequence=>10
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_imp.id(220678187944384658)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'click'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(220678343062384660)
,p_event_id=>wwv_flow_imp.id(220678316051384659)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_DIALOG_CANCEL'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(220223031418076034)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'PRC_CARREGADADOS_AGEN'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT VLR_PARTICULAR_MASCARA',
'    ,  VLR_RMS_MASCARA',
'   -- ,  VLR_RMS_MASCARA ',
'    ,  PRESTADORCOMPLETO',
'    ,  NOME_ESPECIALIDADE',
'    ,  ENDERECO_COMPLETO ',
'    ,  ACESSIBILIDADE',
'    ,  ESTACIONAMENTO',
'    ,  REALIZA_EXAME',
'    ,  DESCRICAO_FORMA_PAGAMENTO',
unistr('    ,  ''<span style="color:#CE1D1D;"></br>Para verificar os valores exatos, anexe o pedido m\00E9dico e envie sua solicita\00E7\00E3o. Em at\00E9 48 horas \00FAteis voc\00EA receber\00E1 o valor final no seu Whatsapp</span>'' AS VALOR_EXAME  '),
'    ,(select ''https://www.google.com/maps/dir/'' || nvl(replace(:P_LATITUDE_BUSCA,'','',''.'') || '','' ||replace(:P_LONGITUDE_BUSCA,'','',''.''), :P_ENDERECO ) || ''/'' ||',
'               nvl (replace(V.latitude,'','',''.'') || '','' || replace(V.longitude,'','',''.'') , lower(replace((V.LOGRADOURO || '','' || V.NUMERO || '','' ||V.CIDADE || '','' || UF),'' '',''+'' )))',
'                        from dual) link',
' --Into query',
'    INTO :P52_VALOR',
'       , :P52_VALOR_RMS',
'       --, :P52_VALOR_RMS_CONSULTAS',
'       , :P52_PRESTADOR',
'       , :P52_ESPECIALIDADE',
'       , :P52_ENDERECO',
'       , :P52_ACESSIBILIDADE',
'       , :P52_ESTACIONAMENTO',
'       , :P52_EXAME  ',
'       , :P52_FORMAS',
'       , :P52_VALOR_EXAME',
'       , :P52_COMO',
'  FROM VW_PRESTADOR_ESPECIALIDADE_PORTAL V',
' WHERE ID_ESPECIALIDADE           = :P52_ID_ESPECIALIDADE',
'   AND ID_PRESTADOR               = :P52_ID_PRESTADOR',
'   AND ID_PRESTADOR_ESPECIALIDADE = :P52_ID_PRESTADOR_ESPECIALIDADE;',
'--',
' :P52_UBER_LINK := PKG_GEOLOCALIZACAO.FNC_GERA_LINK_UBER (''S'', :P52_ID_PRESTADOR);'))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>101090598215033851
);
wwv_flow_imp.component_end;
end;
/
