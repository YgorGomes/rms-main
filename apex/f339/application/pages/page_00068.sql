prompt --application/pages/page_00068
begin
--   Manifest
--     PAGE: 00068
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
 p_id=>68
,p_name=>unistr('Informa\00E7\00F5es')
,p_alias=>'BMG-INFO-REDE-FARMACIA'
,p_page_mode=>'MODAL'
,p_step_title=>unistr('Informa\00E7\00F5es')
,p_autocomplete_on_off=>'OFF'
,p_javascript_code=>wwv_flow_string.join(wwv_flow_t_varchar2(
'function abrirLink() {',
'    window.open(apex.item("P68_COMO").getValue(), ''_blank'');',
'};',
'function callUber(){',
'   window.open(apex.item("P68_UBER").getValue(), ''_blank''); ',
'}'))
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'#btnUber {',
'    background-color:#242424;',
'}'))
,p_step_template=>wwv_flow_imp.id(251255879017003865)
,p_page_template_options=>'#DEFAULT#'
,p_page_component_map=>'17'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(179782360193957140)
,p_plug_name=>unistr('Informa\00E7\00F5es da loja')
,p_region_template_options=>'#DEFAULT#:t-Region--textContent:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>20
,p_include_in_reg_disp_sel_yn=>'Y'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(240133929256694145)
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
 p_id=>wwv_flow_imp.id(240134085983694146)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(240133929256694145)
,p_button_name=>'CANCEL'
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
 p_id=>wwv_flow_imp.id(179988325213483850)
,p_button_sequence=>70
,p_button_plug_id=>wwv_flow_imp.id(179782360193957140)
,p_button_name=>'BTN_COMO_CHEGAR'
,p_button_action=>'REDIRECT_URL'
,p_button_template_options=>'#DEFAULT#:t-Button--large:t-Button--danger:t-Button--link:t-Button--iconLeft:t-Button--gapTop:t-Button--padBottom'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'Como chegar?'
,p_button_alignment=>'RIGHT'
,p_button_redirect_url=>'javascript:abrirLink()'
,p_button_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'IF :P68_LATITUDE IS NOT NULL AND :P68_LONGITUDE IS NOT NULL THEN',
' RETURN TRUE;',
'END IF;'))
,p_button_condition2=>'PLSQL'
,p_button_condition_type=>'FUNCTION_BODY'
,p_icon_css_classes=>'fa-map-marker'
,p_grid_new_row=>'N'
,p_grid_new_column=>'Y'
,p_grid_column_span=>3
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(180962768186041326)
,p_button_sequence=>80
,p_button_plug_id=>wwv_flow_imp.id(179782360193957140)
,p_button_name=>'uber'
,p_button_static_id=>'btnUber'
,p_button_action=>'REDIRECT_URL'
,p_button_template_options=>'#DEFAULT#:t-Button--large:t-Button--danger:t-Button--gapTop'
,p_button_template_id=>wwv_flow_imp.id(401137767114715783)
,p_button_image_alt=>'Chamar Uber'
,p_button_redirect_url=>'javascript:callUber()'
,p_button_condition_type=>'NEVER'
,p_grid_new_row=>'N'
,p_grid_new_column=>'Y'
,p_grid_column_span=>2
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(179782441022957141)
,p_name=>'P68_REDE'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(179782360193957140)
,p_prompt=>'Rede'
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
 p_id=>wwv_flow_imp.id(179782618722957142)
,p_name=>'P68_NOME'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(179782360193957140)
,p_prompt=>unistr('Farm\00E1cia')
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
 p_id=>wwv_flow_imp.id(179782661475957143)
,p_name=>'P68_CNPJ'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(179782360193957140)
,p_prompt=>'CNPJ'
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
 p_id=>wwv_flow_imp.id(179782797329957144)
,p_name=>'P68_ENDERECO'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(179782360193957140)
,p_prompt=>unistr('Endere\00E7o')
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_colspan=>6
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
 p_id=>wwv_flow_imp.id(179782926752957145)
,p_name=>'P68_CIDADE'
,p_item_sequence=>100
,p_item_plug_id=>wwv_flow_imp.id(179782360193957140)
,p_prompt=>'Cidade'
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
 p_id=>wwv_flow_imp.id(179783007042957146)
,p_name=>'P68_TELEFONE'
,p_item_sequence=>110
,p_item_plug_id=>wwv_flow_imp.id(179782360193957140)
,p_prompt=>'Telefone'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_display_when_type=>'NEVER'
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
 p_id=>wwv_flow_imp.id(179783156128957148)
,p_name=>'P68_BAIRRO'
,p_item_sequence=>90
,p_item_plug_id=>wwv_flow_imp.id(179782360193957140)
,p_prompt=>'Bairro'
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
 p_id=>wwv_flow_imp.id(179784722681957163)
,p_name=>'P68_LATITUDE'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(179782360193957140)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(179784807081957164)
,p_name=>'P68_LONGITUDE'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(179782360193957140)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(179784933866957166)
,p_name=>'P68_COMO'
,p_item_sequence=>120
,p_item_plug_id=>wwv_flow_imp.id(179782360193957140)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(180768661380689636)
,p_name=>'P68_UBER'
,p_item_sequence=>130
,p_item_plug_id=>wwv_flow_imp.id(179782360193957140)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(240134228571694147)
,p_name=>'AD_BTN_CANCEL'
,p_event_sequence=>10
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_imp.id(240134085983694146)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'click'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(240134285549694148)
,p_event_id=>wwv_flow_imp.id(240134228571694147)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_DIALOG_CANCEL'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(179783088882957147)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'PRC_CARREGA_DADOS'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
':P68_ENDERECO := REPLACE(:P68_ENDERECO, ''*'', '','');',
':P68_CNPJ     := FNC_MASK_CNPJ_CPF(:P68_CNPJ);',
'-- ',
'  SELECT ''https://www.google.com/maps/dir/'' || NVL(REPLACE(:P_LATITUDE_BUSCA,'','',''.'') || '','' || REPLACE(:P_LONGITUDE_BUSCA,'','',''.''), :P_ENDERECO) || ''/'' ||',
'         NVL(REPLACE(:P68_LATITUDE,'','',''.'') || '','' || REPLACE(:P68_LONGITUDE,'','',''.''), REPLACE(:P68_ENDERECO || '','' || :P68_CIDADE, '' '', ''+'' ))',
'    INTO :P68_COMO',
'    FROM DUAL;',
'--',
' SELECT PKG_GEOLOCALIZACAO.FNC_GERA_LINK_UBER (P_PARAMETRO  => ''S''',
'                                              ,P_ENDERECO_1 => :P68_ENDERECO',
'                                              ,P_ENDERECO_2 => :P68_BAIRRO || '', '' || :P68_CIDADE',
'                                              ,P_LATITUDE   => :P68_LATITUDE',
'                                              ,P_LONGITUDE  => :P68_LONGITUDE) ',
'   INTO :P68_UBER',
'   FROM DUAL;',
'--       '))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>60650655679914964
);
wwv_flow_imp.component_end;
end;
/
