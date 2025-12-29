prompt --application/pages/page_00113
begin
--   Manifest
--     PAGE: 00113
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
 p_id=>113
,p_name=>unistr('Agendamento M\00E9dico (RMS)')
,p_alias=>unistr('AGENDAMENTO-M\00C9DICO-RMS1')
,p_step_title=>unistr('Agendamento M\00E9dico (RMS)')
,p_autocomplete_on_off=>'OFF'
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'.t-Header-navBar {',
unistr('    margin-left: auto; /* Isso empurrar\00E1 o elemento para a direita */'),
'}',
''))
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'08'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(388055314438657377)
,p_plug_name=>'GRID'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(401048254937715723)
,p_plug_display_sequence=>20
,p_plug_grid_column_span=>10
,p_plug_display_column=>2
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(1021082141864952855)
,p_plug_name=>'AGENDA'
,p_region_template_options=>'#DEFAULT#:t-Region--removeHeader js-removeLandmark:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(1059091006629954879)
,p_plug_display_sequence=>30
,p_include_in_reg_disp_sel_yn=>'Y'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(1021082193263952856)
,p_plug_name=>'CALENDARIO'
,p_parent_plug_id=>wwv_flow_imp.id(1021082141864952855)
,p_region_template_options=>'#DEFAULT#:t-Region--removeHeader js-removeLandmark:t-Region--scrollBody'
,p_escape_on_http_output=>'Y'
,p_plug_template=>wwv_flow_imp.id(1059091006629954879)
,p_plug_display_sequence=>10
,p_plug_display_point=>'SUB_REGIONS'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
' SELECT ID_PROFISSIONAL',
unistr('     ,  ''Hor\00E1rio dispon\00EDvel: '' || SUBSTR(HORARIO,0,5) TITULO'),
'     ,  PROFISSIONAL',
'     ,  ID_ESPECIALIDADE',
'     ,  TO_DATE(TO_CHAR(DATA, ''DD/MM/YYYY'') || HORARIO, ''DD/MM/YYYY HH24:MI:SS'') DATA_INICIO',
'     ,  TO_DATE(TO_CHAR(DATA, ''DD/MM/YYYY'') || HORARIO, ''DD/MM/YYYY HH24:MI:SS'')+TAMANHO/1440 DATA_FIM',
'     ,  ''agenda-cell-disponivel'' CSS_CLASS',
'     ,  TO_CHAR(DATA, ''DDMMYYYY'') DATA_CONSULTA',
'     ,  REPLACE(SUBSTR(HORARIO, 0, 5), '':'') HORA_CONSULTA',
'   FROM TABLE(PKG_INTEGRACOES_DOC24.FNC_TURNOS(P_ID_PACIENTE      => :P113_PACIENTE_RMS',
'                                              ,P_ID_ESPECIALIDADE => :P113_ESPECIALIDADE',
'                                              ,P_ID_PROJETO       => 40)) -- REDE MAIS',
'  WHERE TO_DATE(TO_CHAR(DATA, ''DD/MM/YYYY'') || HORARIO, ''DD/MM/YYYY HH24:MI:SS'') >= SYSDATE-3/24;                                              '))
,p_lazy_loading=>false
,p_plug_source_type=>'NATIVE_CSS_CALENDAR'
,p_plug_display_condition_type=>'ITEM_IS_NOT_NULL'
,p_plug_display_when_condition=>'P113_ESPECIALIDADE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'calendar_views_and_navigation', 'month:week:day:list:navigation',
  'display_column', 'TITULO',
  'end_date_column', 'DATA_FIM',
  'event_sorting', 'AUTOMATIC',
  'first_hour', '8',
  'maximum_events_day', '10',
  'multiple_line_event', 'Y',
  'show_time', 'Y',
  'show_tooltip', 'Y',
  'show_weekend', 'Y',
  'start_date_column', 'DATA_INICIO',
  'supplemental_information', wwv_flow_string.join(wwv_flow_t_varchar2(
    '&DATA_DISPONIVEL.',
    '&PROFISSIONAL.',
    '')),
  'time_format', '24',
  'view_edit_link', 'f?p=&APP_ID.:114:&SESSION.::&DEBUG.::P114_DATA_CONSULTA,P114_HORA_CONSULTA,P114_ID_ESPECIALIDADE,P114_ID_PROFISSIONAL,P114_NOME_PROFISSIONAL,P114_ID_BENEFICIARIO,P114_ID_BENEFICIARIO:&DATA_CONSULTA.,&HORA_CONSULTA.,&P113_ESPECIALIDADE.,&ID_PROFISSION'
||'AL.,&PROFISSIONAL.,&P113_ID_BENEFICIARIO.,&P113_ID_BENEFICIARIO.')).to_clob
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(260672589444397299)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(388055314438657377)
,p_button_name=>'PESQUISAR'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--large:t-Button--danger:t-Button--iconRight:t-Button--stretch:t-Button--gapTop:t-Button--gapBottom'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'Pesquisar'
,p_icon_css_classes=>'fa-search'
,p_grid_new_row=>'N'
,p_grid_new_column=>'Y'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(260672159951397293)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(388055314438657377)
,p_button_name=>'VOLTAR'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--large:t-Button--danger:t-Button--iconRight:t-Button--stretch:t-Button--gapTop:t-Button--gapBottom'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'Voltar'
,p_button_redirect_url=>'f?p=&APP_ID.:6:&SESSION.::&DEBUG.:::'
,p_icon_css_classes=>'fa-home'
,p_grid_new_row=>'N'
,p_grid_new_column=>'Y'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(388058651979657418)
,p_name=>'P113_ESPECIALIDADE'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(388055314438657377)
,p_prompt=>'Selecione a especialidade'
,p_display_as=>'NATIVE_POPUP_LOV'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ESPECIALIDADE',
'    ,  ID_ESPECIALIDADE',
'  FROM TABLE(PKG_INTEGRACOES_DOC24.FNC_ESPECIALIDADES(P_ID_PROJETO => 40) ) -- REDE MAIS'))
,p_cSize=>30
,p_colspan=>8
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'case_sensitive', 'N',
  'display_as', 'POPUP',
  'fetch_on_search', 'N',
  'initial_fetch', 'FIRST_ROWSET',
  'manual_entry', 'N',
  'match_type', 'CONTAINS',
  'min_chars', '0')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(978078785081840246)
,p_name=>'P113_ALERT'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(388055314438657377)
,p_use_cache_before_default=>'NO'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(1021087549352952992)
,p_name=>'P113_ID_BENEFICIARIO'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(388055314438657377)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(1021087667018952993)
,p_name=>'P113_PACIENTE_RMS'
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(388055314438657377)
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(260675587846397305)
,p_name=>'Dialog99Close'
,p_event_sequence=>10
,p_condition_element=>'P113_ALERT'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'1'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'ready'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(260676040180397307)
,p_event_id=>wwv_flow_imp.id(260675587846397305)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_ALERT'
,p_attribute_01=>wwv_flow_string.join(wwv_flow_t_varchar2(
unistr('O agendamento foi realizado, verifique \201CMeus agendamentos\201D no menu principal.'),
''))
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(260675195819397304)
,p_process_sequence=>20
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'PRC_CARREGAR_DADOS'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'--',
' SELECT PKG_RMS_UTIL.FNC_ATRIBUTO_CPF (P_CPF => CLBE.CPF, P_ATRIBUTO => ''ID_BENEFICIARIO_DOC24'') ID_BENEFICIARIO',
'   INTO :P113_PACIENTE_RMS',
'   FROM RMS_CLIENTE_BENEFICIARIO CLBE',
'  WHERE CLBE.ID = :P113_ID_BENEFICIARIO;',
'--',
'IF :P113_PACIENTE_RMS IS NULL',
' THEN',
'   --',
'    PKG_INTEGRACOES_DOC24.PRC_ADESAO_BENEFICIARIO (P_ID_BENEFICIARIO => :P113_ID_BENEFICIARIO, P_ID_PROJETO => 40); -- REDE MAIS',
'   --',
'    SELECT PKG_RMS_UTIL.FNC_ATRIBUTO_CPF (P_CPF => CLBE.CPF, P_ATRIBUTO => ''ID_BENEFICIARIO_DOC24'') ID_BENEFICIARIO',
'      INTO :P113_PACIENTE_RMS',
'      FROM RMS_CLIENTE_BENEFICIARIO CLBE',
'     WHERE CLBE.ID = :P113_ID_BENEFICIARIO;',
'   --',
'END IF;',
'--'))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>141542762616355121
);
wwv_flow_imp.component_end;
end;
/
