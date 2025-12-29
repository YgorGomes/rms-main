prompt --application/pages/page_00111
begin
--   Manifest
--     PAGE: 00111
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
 p_id=>111
,p_name=>unistr('Agendamento M\00E9dico (RMS) - BRTELE')
,p_alias=>unistr('AGENDAMENTO-M\00C9DICO-RMS-BRTELE')
,p_step_title=>unistr('Agendamento M\00E9dico (RMS)')
,p_autocomplete_on_off=>'OFF'
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'.t-Header-navBar {',
unistr('    margin-left: auto; /* Isso empurrar\00E1 o elemento para a direita */'),
'}',
'',
'// --- legenda --- ',
'.legenda {',
'    display: flex;',
'    flex-direction: column;',
'    gap: 10px;',
'}',
'',
'.item {',
'    display: flex;',
'    align-items: center;',
'    gap: 10px;',
'    color: #000000;',
'    font-weight: bold;',
'}',
'',
'.quadrado {',
'    width: 20px;',
'    height: 20px;',
'}',
'',
'.disponivel {',
'    background-color: #2578cf;',
'}',
'',
'.indisponivel {',
'    background-color: #f6f8fa;',
'    border: 1px solid #ccc;',
'}'))
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'08'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(428577951008897837)
,p_plug_name=>'GRID'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(401048254937715723)
,p_plug_display_sequence=>20
,p_plug_grid_column_span=>10
,p_plug_display_column=>2
,p_location=>null
,p_ai_enabled=>false
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(1061604778435193315)
,p_plug_name=>'AGENDA'
,p_region_template_options=>'#DEFAULT#:t-Region--removeHeader js-removeLandmark:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(1059091006629954879)
,p_plug_display_sequence=>30
,p_include_in_reg_disp_sel_yn=>'Y'
,p_location=>null
,p_ai_enabled=>false
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(158514555659174509)
,p_plug_name=>'Legenda'
,p_parent_plug_id=>wwv_flow_imp.id(1061604778435193315)
,p_plug_display_sequence=>20
,p_plug_display_point=>'SUB_REGIONS'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="legenda">',
'    <br>',
'    <div class="item">',
'        <div class="quadrado disponivel"></div>',
unistr('        <span>Hor\00E1rios dispon\00EDveis para o agendamento.</span>'),
'    </div>',
'    <br>',
'    <div class="item">',
'        <div class="quadrado indisponivel"></div>',
unistr('        <span>Hor\00E1rios indispon\00EDveis para o agendamento.</span>'),
'    </div>',
'    <br>',
'</div>'))
,p_plug_display_condition_type=>'ITEM_IS_NOT_NULL'
,p_plug_display_when_condition=>'P111_AREA_PROFISSIONAL'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(1061604829834193316)
,p_plug_name=>'CALENDARIO'
,p_parent_plug_id=>wwv_flow_imp.id(1061604778435193315)
,p_region_template_options=>'#DEFAULT#:t-Region--removeHeader js-removeLandmark:t-Region--scrollBody'
,p_escape_on_http_output=>'Y'
,p_plug_template=>wwv_flow_imp.id(1059091006629954879)
,p_plug_display_sequence=>10
,p_plug_display_point=>'SUB_REGIONS'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
' SELECT AGENDA.ID_AGENDAMENTO',
'     ,  AGENDA.UID_PROFISSIONAL UID_PROFISSIONAL',
'     ,  AGENDA.ID_PROFISSIONAL ID_PROFISSIONAL',
unistr('     ,  ''Hor\00E1rio dispon\00EDvel: '' || SUBSTR(AGENDA.DATA_HORA,12, 5) TITULO'),
'     ,  AGENDA.NOME_PROFISSIONAL PROFISSIONAL',
'     ,  AGENDA.ESPECIALIDADE',
'     ,  TO_DATE(TO_CHAR(TO_DATE(AGENDA.DATA_HORA, ''YYYY-MM-DD HH24:MI:SS''), ''DD/MM/YYYY HH24:MI:SS''), ''DD/MM/YYYY HH24:MI:SS'') DATA_INICIO',
'     ,  TO_DATE(TO_CHAR(TO_DATE(AGENDA.DATA_HORA, ''YYYY-MM-DD HH24:MI:SS''), ''DD/MM/YYYY HH24:MI:SS''), ''DD/MM/YYYY HH24:MI:SS'')+(SELECT COUNT(1)',
'                                                                                                                                  FROM TABLE(PKG_INTEGRACOES_BRTELE.FNC_AGENDA(P_ESPECIALIDADE => :P111_ESPECIALIDADE))',
'                                                                                                                                 WHERE UID_PROFISSIONAL = AGENDA.UID_PROFISSIONAL)/1440 DATA_FIM',
'     ,  ''agenda-cell-disponivel'' CSS_CLASS',
'     ,  TO_CHAR(TO_DATE(AGENDA.DATA_HORA, ''YYYY-MM-DD HH24:MI:SS''), ''DDMMYYYY'') DATA_CONSULTA',
'     ,  REPLACE(SUBSTR(AGENDA.DATA_HORA,12, 5), '':'') HORA_CONSULTA',
'   FROM TABLE(PKG_INTEGRACOES_BRTELE.FNC_AGENDA(P_ESPECIALIDADE => :P111_ESPECIALIDADE, P_ID_PROJETO => :GLOBAL_ID_PROJETO)) AGENDA--:P111_ESPECIALIDADE))',
'  WHERE TO_DATE(TO_CHAR(TO_DATE(DATA_HORA, ''YYYY-MM-DD HH24:MI:SS''), ''DD/MM/YYYY HH24:MI:SS''), ''DD/MM/YYYY HH24:MI:SS'') >= SYSDATE-3/24;                                              '))
,p_lazy_loading=>false
,p_plug_source_type=>'NATIVE_CSS_CALENDAR'
,p_plug_display_condition_type=>'ITEM_IS_NOT_NULL'
,p_plug_display_when_condition=>'P111_AREA_PROFISSIONAL'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'additional_calendar_views', 'list:navigation',
  'display_column', 'TITULO',
  'end_date_column', 'DATA_FIM',
  'event_sorting', 'AUTOMATIC',
  'maximum_events_day', '10',
  'multiple_line_event', 'Y',
  'show_time', 'N',
  'show_tooltip', 'Y',
  'show_weekend', 'Y',
  'start_date_column', 'DATA_INICIO',
  'supplemental_information', wwv_flow_string.join(wwv_flow_t_varchar2(
    unistr('M\00E9dico:'),
    '&PROFISSIONAL.',
    '')),
  'view_edit_link', 'f?p=&APP_ID.:112:&SESSION.::&DEBUG.::P112_DATA_CONSULTA,P112_HORA_CONSULTA,P112_ESPECIALIDADE,P112_UID_PROFISSIONAL,P112_NOME_PROFISSIONAL,P112_ID_BENEFICIARIO,P112_ID_AGENDAMENTO,P112_ID_PACIENTE_RMS,P112_ID_PROFISSIONAL:&DATA_CONSULTA.,&HORA_CONSUL'
||'TA.,&P111_ESPECIALIDADE.,&UID_PROFISSIONAL.,&PROFISSIONAL.,&P111_ID_BENEFICIARIO.,&ID_AGENDAMENTO.,&P111_PACIENTE_RMS.,&ID_PROFISSIONAL.')).to_clob
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(159656066408282631)
,p_button_sequence=>50
,p_button_plug_id=>wwv_flow_imp.id(428577951008897837)
,p_button_name=>'PESQUISAR'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--large:t-Button--danger:t-Button--iconRight:t-Button--stretch:t-Button--gapTop:t-Button--gapBottom'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'Pesquisar'
,p_show_processing=>'Y'
,p_icon_css_classes=>'fa-search'
,p_grid_new_row=>'N'
,p_grid_new_column=>'Y'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(159655659594282633)
,p_button_sequence=>60
,p_button_plug_id=>wwv_flow_imp.id(428577951008897837)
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
 p_id=>wwv_flow_imp.id(158514053226174504)
,p_name=>'P111_ESPECIALIDADE'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(428577951008897837)
,p_prompt=>'Selecione a especialidade'
,p_display_as=>'NATIVE_POPUP_LOV'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT NOME DISPLAY_VALUE, NOME RETURN_VALUE',
'  FROM TABLE(PKG_INTEGRACOES_BRTELE.FNC_ESPECIALIDADES_AREA(P_ID_AREA => :P111_AREA_PROFISSIONAL, P_ID_PROJETO => :GLOBAL_ID_PROJETO));'))
,p_cSize=>30
,p_begin_on_new_line=>'N'
,p_colspan=>4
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
 p_id=>wwv_flow_imp.id(158515542832174519)
,p_name=>'P111_CLASSE_ASSOCIACAO'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(428577951008897837)
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(428582719626897866)
,p_name=>'P111_AREA_PROFISSIONAL'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(428577951008897837)
,p_prompt=>unistr('Selecione a \00E1rea profissional')
,p_display_as=>'NATIVE_POPUP_LOV'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT AREA_PROFISSIONAL DISPLAY_VALUE, ID_AREA RETURN_VALUE -- PARA DEPOIS BUSCAR O CLASSE_ASSOCIACAO ATRAVES DO ID_AREA',
'    FROM TABLE(PKG_INTEGRACOES_BRTELE.FNC_AREA_PROFISSIONAIS(P_ID_PROJETO => :GLOBAL_ID_PROJETO));'))
,p_cSize=>30
,p_colspan=>4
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
 p_id=>wwv_flow_imp.id(1018602852729080694)
,p_name=>'P111_ALERT'
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(428577951008897837)
,p_use_cache_before_default=>'NO'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(1061611617000193440)
,p_name=>'P111_ID_BENEFICIARIO'
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_imp.id(428577951008897837)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(1061611734666193441)
,p_name=>'P111_PACIENTE_RMS'
,p_item_sequence=>90
,p_item_plug_id=>wwv_flow_imp.id(428577951008897837)
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(159658981110282596)
,p_name=>'Dialog99Close'
,p_event_sequence=>10
,p_condition_element=>'P111_ALERT'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'1'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'ready'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(159659494850282595)
,p_event_id=>wwv_flow_imp.id(159658981110282596)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_ALERT'
,p_attribute_01=>wwv_flow_string.join(wwv_flow_t_varchar2(
unistr('O agendamento foi realizado, verifique \201CMeus agendamentos\201D no menu principal.'),
''))
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(158515689826174520)
,p_name=>'New'
,p_event_sequence=>40
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P111_AREA_PROFISSIONAL'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(158515826492174521)
,p_event_id=>wwv_flow_imp.id(158515689826174520)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_EXECUTE_PLSQL_CODE'
,p_attribute_01=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'',
'    SELECT CLASSE_ASSOCIACAO',
'    INTO :P111_CLASSE_ASSOCIACAO',
'    FROM TABLE(PKG_INTEGRACOES_BRTELE.FNC_AREA_PROFISSIONAIS)',
'    WHERE ID_AREA = :P111_AREA_PROFISSIONAL;',
'',
'END;'))
,p_attribute_02=>'P111_AREA_PROFISSIONAL'
,p_attribute_03=>'P111_CLASSE_ASSOCIACAO'
,p_attribute_04=>'N'
,p_attribute_05=>'PLSQL'
,p_wait_for_result=>'Y'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(158515860233174522)
,p_event_id=>wwv_flow_imp.id(158515689826174520)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(428577951008897837)
,p_attribute_01=>'N'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(158515986885174523)
,p_event_id=>wwv_flow_imp.id(158515689826174520)
,p_event_result=>'TRUE'
,p_action_sequence=>30
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_ENABLE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P111_ESPECIALIDADE'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(158516093571174524)
,p_name=>'AD-DISABLE-ESPECIALIDADE'
,p_event_sequence=>50
,p_condition_element=>'P111_AREA_PROFISSIONAL'
,p_triggering_condition_type=>'NULL'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'ready'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(158516222743174525)
,p_event_id=>wwv_flow_imp.id(158516093571174524)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_DISABLE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P111_ESPECIALIDADE'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(159658701311282598)
,p_process_sequence=>20
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'PRC_CARREGAR_DADOS'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    V_STATUS      NUMBER;',
'    V_MENSAGEM    VARCHAR2(1000);',
'',
'BEGIN',
'    --',
'     SELECT PKG_INTEGRACOES_BRTELE.FNC_ATRIBUTO_BRTELE_CPF (P_ID_BENEFICIARIO => :P111_ID_BENEFICIARIO, P_ATRIBUTO => ''ID_BENEFICIARIO_BRTELE'')',
'       INTO :P111_PACIENTE_RMS',
'       FROM DUAL; ',
'    --',
'    IF :P111_PACIENTE_RMS IS NULL',
'     THEN',
'       --',
'        PKG_INTEGRACOES_BRTELE.PRC_ADESAO_BENEFICIARIO (P_ID_BENEFICIARIO => :P111_ID_BENEFICIARIO, P_ID_PROJETO => :GLOBAL_ID_PROJETO, PO_SUCESSO => V_STATUS, PO_MENSAGEM => V_MENSAGEM);',
'       --',
'        SELECT PKG_INTEGRACOES_BRTELE.FNC_ATRIBUTO_BRTELE_CPF (P_ID_BENEFICIARIO => :P111_ID_BENEFICIARIO, P_ATRIBUTO => ''ID_BENEFICIARIO_BRTELE'')',
'          INTO :P111_PACIENTE_RMS',
'          FROM DUAL;',
'       --',
'    END IF;',
'    --',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>40526268108240415
);
wwv_flow_imp.component_end;
end;
/
