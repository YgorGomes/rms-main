prompt --application/pages/page_09994
begin
--   Manifest
--     PAGE: 09994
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
 p_id=>9994
,p_name=>'LOGIN - DIGITE O CPF'
,p_alias=>'LOGIN-DIGITE-O-CPF1'
,p_step_title=>'LOGIN - DIGITE O CPF'
,p_warn_on_unsaved_changes=>'N'
,p_first_item=>'AUTO_FIRST_ITEM'
,p_autocomplete_on_off=>'OFF'
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'span.t-Login-logo{',
'    //background-image: url(https://imagens-portais.s3.amazonaws.com/portal-neon/logo-neon-cardif.png);',
'    background-image: url(#APP_FILES#logo-neon-cardif.png);',
'    background-size: contain;',
'    max-width: 100%;',
'    width: 350px;',
'    height: 90px;',
'}',
'',
'',
'@media (min-width: 1301px){',
'.t-Login-container {',
' //background: url(https://imagens-portais.s3.amazonaws.com/portal-neon/banner-v2-portal-neon.png);',
' background: url(#APP_FILES#banner-v2-portal-neon.png);	',
' background-size: cover;',
'    }',
'}',
'',
'.app-icon {',
'    background-color: transparent;',
'}',
'',
'.t-Login-region {',
'    //background: rgba(25, 186, 255, 0.5);',
'    background: #fff;',
'}',
'',
'/*BODY - tamanho do radio group*/',
'@media (min-width: 500px){',
'.t-Login-region {',
'    width: 430px;',
'    max-width: 460px;',
'}',
'',
'}',
'',
'@media (max-width: 1300px){',
'.t-Login-container {',
'    background: #F6F8FA;',
'}',
'}',
'',
'.t-Button--primary:not(.t-Button--simple):not(.t-Button--hot) {',
'    background-color: #000 !important;',
'    color: #ffc800 !important;',
'}',
'',
'.t-Button--link.t-Button--danger {',
'    color: #000 !important;',
'}',
'',
'.t-Form-error {',
'    color: #FFFFFF !important;',
'}',
'',
'@media (min-width: 1301px){',
'.col { ',
'  float: left;',
'  padding-right: 800px;',
'}',
'}',
'/* centralizar placeholder*/',
'::placeholder {',
'   text-align: center; ',
'}',
'',
'/* or, for legacy browsers */',
'',
'::-webkit-input-placeholder {',
'   text-align: center;',
'}',
'',
':-moz-placeholder { /* Firefox 18- */',
'   text-align: center;  ',
'}',
'',
'::-moz-placeholder {  /* Firefox 19+ */',
'   text-align: center;  ',
'}',
'',
':-ms-input-placeholder {  ',
'   text-align: center; ',
'}',
'',
'.t-Form-error {',
'    color: #e60f0f !important;',
'}'))
,p_step_template=>wwv_flow_imp.id(401028390345715704)
,p_page_template_options=>'#DEFAULT#'
,p_page_is_public_y_n=>'Y'
,p_page_component_map=>'16'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(338920072064529810)
,p_plug_name=>'GRID'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(401048254937715723)
,p_plug_display_sequence=>10
,p_location=>null
,p_ai_enabled=>false
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(166881443982278233)
,p_name=>'P9994_ID_LOGIN'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(338920072064529810)
,p_source=>'9994'
,p_source_type=>'STATIC'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(257435864395418009)
,p_name=>'P9994_ID_CLIENTE_BENEFICIARIO'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(338920072064529810)
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_ai_enabled=>false
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(338921471559529819)
,p_name=>'P9994_TOKEN'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(338920072064529810)
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_ai_enabled=>false
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(338921532806529820)
,p_name=>'P9994_CPF'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(338920072064529810)
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_ai_enabled=>false
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(209689629132181968)
,p_name=>'AD_LOGIN'
,p_event_sequence=>10
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'ready'
,p_display_when_type=>'ITEM_IS_NULL'
,p_display_when_cond=>'GLOBAL_FALHA_LOGIN'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(209690086669181969)
,p_event_id=>wwv_flow_imp.id(209689629132181968)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_SUBMIT_PAGE'
,p_attribute_02=>'Y'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(209688726940181967)
,p_name=>'SetGlobal'
,p_event_sequence=>20
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P9994_ID_CLIENTE_BENEFICIARIO'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(209689154508181968)
,p_event_id=>wwv_flow_imp.id(209688726940181967)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_SET_VALUE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'GLOBAL_ID_CLIENTE_BENEFICIARIO'
,p_attribute_01=>'STATIC_ASSIGNMENT'
,p_attribute_09=>'N'
,p_wait_for_result=>'Y'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(209688305920181966)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'LOGIN'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'APEX_AUTHENTICATION.LOGIN(',
'    P_USERNAME => :P9994_CPF,',
'    P_PASSWORD => :P9994_TOKEN);'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>90555872717139783
);
wwv_flow_imp.component_end;
end;
/
