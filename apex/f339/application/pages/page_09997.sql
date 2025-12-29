prompt --application/pages/page_09997
begin
--   Manifest
--     PAGE: 09997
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
 p_id=>9997
,p_name=>'LOGIN - ESCOLHA O PARCEIRO'
,p_alias=>'LOGIN-ESCOLHA-O-PARCEIRO'
,p_step_title=>unistr('Autentica\00E7\00E3o - Parceiro')
,p_warn_on_unsaved_changes=>'N'
,p_first_item=>'AUTO_FIRST_ITEM'
,p_autocomplete_on_off=>'OFF'
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'span.t-Login-logo{',
'    background-image: url(#APP_IMAGES#rmsLogoSmall.png);',
'    background-size: contain;',
'    width: 240px;',
'    height: 95px;',
'}',
'',
'.t-Login-container {',
' background: url(#APP_IMAGES#banner-portal-rms.jpg);	',
' background-size: cover;',
'}',
'',
'.app-icon {',
'    background-color: transparent;',
'}',
'',
'/*BODY - tamanho do radio group*/',
'@media (max-width: 640px){',
'.apex-item-group--rc .apex-item-option:first-child:nth-last-child(2), .apex-item-group--rc .apex-item-option:first-child:nth-last-child(2)~.apex-item-option {',
'    width: 100%;',
'}',
'}',
'',
'/*BODY - tamanho do radio group*/',
'@media (min-width: 500px){',
'.t-Login-region {',
'    width: 430px;',
'    max-width: 460px;',
'}',
'}',
'}'))
,p_step_template=>wwv_flow_imp.id(401028390345715704)
,p_page_template_options=>'#DEFAULT#'
,p_page_is_public_y_n=>'Y'
,p_page_component_map=>'10'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(427753140871740047)
,p_plug_name=>'Portal Rede Mais'
,p_icon_css_classes=>'app-icon'
,p_region_template_options=>'#DEFAULT#:t-Login-region--headerIcon'
,p_plug_template=>wwv_flow_imp.id(401074393439715736)
,p_plug_display_sequence=>10
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'TEXT',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(427757864355740068)
,p_plug_name=>'Language Selector'
,p_parent_plug_id=>wwv_flow_imp.id(427753140871740047)
,p_region_template_options=>'#DEFAULT#'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(401048254937715723)
,p_plug_display_sequence=>20
,p_plug_display_point=>'SUB_REGIONS'
,p_plug_source=>'apex_lang.emit_language_selector_list;'
,p_plug_source_type=>'NATIVE_PLSQL'
,p_plug_query_num_rows=>15
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(287705008183636432)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(427753140871740047)
,p_button_name=>'VOLTAR'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--large:t-Button--danger:t-Button--noUI:t-Button--iconLeft:t-Button--hoverIconPush:t-Button--stretch:t-Button--gapBottom'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'Voltar'
,p_button_alignment=>'RIGHT'
,p_button_redirect_url=>'f?p=&APP_ID.:9996:&SESSION.::&DEBUG.:9996::'
,p_icon_css_classes=>'fa-arrow-left'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(287199082598523649)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(427753140871740047)
,p_button_name=>'LOGIN'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--danger:t-Button--iconRight:t-Button--hoverIconPush'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>unistr('Pr\00F3ximo')
,p_button_position=>'NEXT'
,p_button_alignment=>'RIGHT'
,p_icon_css_classes=>'fa-arrow-right'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(278514138456838867)
,p_branch_name=>'BTN_SENHA'
,p_branch_action=>'f?p=&APP_ID.:9998:&SESSION.::&DEBUG.:9998:P9998_PAGE_RETORNO:9997&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_when_button_id=>wwv_flow_imp.id(287199082598523649)
,p_branch_sequence=>10
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(179671625739845561)
,p_name=>'P9997_REMEMBER'
,p_item_sequence=>90
,p_item_plug_id=>wwv_flow_imp.id(427753140871740047)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(179671722271845562)
,p_name=>'P9997_USERNAME'
,p_item_sequence=>100
,p_item_plug_id=>wwv_flow_imp.id(427753140871740047)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(216610540843498290)
,p_name=>'P9997_ID_CLIENTE_BENEFICIARIO'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(427753140871740047)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(256186487255705148)
,p_name=>'P9997_ID_CONTRATO_PLANO'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(427753140871740047)
,p_prompt=>'Selecione o Plano'
,p_display_as=>'NATIVE_RADIOGROUP'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ID||'' - ''||NOME_PLANO,',
'       ID -- ID_CONTRATO_PLANO',
'  FROM VW_BENEFICIARIO_PORTAL',
' WHERE CPF = REPLACE(REPLACE(:P9996_USUARIO,''.''),''-'')',
'   AND ID_CLIENTE_CONTRATO IN (SELECT ID_CLIENTE_CONTRATO',
'                                 FROM TABLE(PKG_AUTENTICACAO_PORTAL.FNC_RET_CONTRATOS_ACESSOS(:APP_ID)))'))
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_template_options=>'#DEFAULT#:t-Form-fieldContainer--xlarge'
,p_lov_display_extra=>'NO'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_of_columns', '1',
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(287199920237523657)
,p_name=>'P9997_ID_CLIENTE'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(427753140871740047)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(287201937384523668)
,p_name=>'P9997_NEW'
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(427753140871740047)
,p_item_default=>wwv_flow_string.join(wwv_flow_t_varchar2(
'Central de atendimento',
'0800 776 6013'))
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_tag_attributes=>'style="    background-color: transparent;     border: none;     text-align: -webkit-center;     font-size: 20px;     line-height: normal;     color:#202020;     font-weight: 700;     margin-bottom: 10px;"'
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
 p_id=>wwv_flow_imp.id(287528951100533044)
,p_name=>'P9997_PAGE_RETORNO'
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_imp.id(427753140871740047)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(287704616827635298)
,p_name=>'P9997_DSP_CPF'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(427753140871740047)
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ''CPF: ''||FNC_MASK_CNPJ_CPF(:P9996_USUARIO)',
'  FROM DUAL;'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_tag_attributes=>'style="    color: #202020;     background-color: transparent;     border-style: dashed;     font-size: 17px;     font-weight: 600;     border: none; text-align: center;     margin-top: -15px;"'
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_template_options=>'#DEFAULT#'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(287202693640523702)
,p_validation_name=>'VLD-ID-CONTRATO_PLANO'
,p_validation_sequence=>10
,p_validation=>'P9997_ID_CONTRATO_PLANO'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>'Favor escolher o Plano'
,p_always_execute=>'Y'
,p_associated_item=>wwv_flow_imp.id(256186487255705148)
,p_error_display_location=>'INLINE_WITH_FIELD'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(216610652337498291)
,p_name=>'New'
,p_event_sequence=>10
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P9997_ID_CONTRATO_PLANO'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(216610801432498292)
,p_event_id=>wwv_flow_imp.id(216610652337498291)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_SET_VALUE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P9997_ID_CLIENTE_BENEFICIARIO'
,p_attribute_01=>'SQL_STATEMENT'
,p_attribute_03=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ID',
'  FROM VW_BENEFICIARIO_PORTAL',
' WHERE ID = :P9997_ID_CONTRATO_PLANO'))
,p_attribute_07=>'P9997_ID_CONTRATO_PLANO'
,p_attribute_08=>'Y'
,p_attribute_09=>'N'
,p_wait_for_result=>'Y'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(216597598360276696)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'set plano cookie'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'APEX_AUTHENTICATION.SEND_LOGIN_USERNAME_COOKIE (',
'    p_username => lower(:P9996_USUARIO),',
'    p_consent  => :P9997_REMEMBER = ''Y'');',
'',
'    --raise_application_error(-20001, ''Id Plano: '' || :P9997_ID_CONTRATO_PLANO );'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_type=>'NEVER'
,p_internal_uid=>97465165157234513
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(287204207124523704)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Get Username Cookie'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
':P9997_REMEMBER := :P9996_REMEMBER;  ',
'--raise_application_error(-20001, ''O que vem = '' || :P9997_REMEMBER);',
'',
'-- apex_authentication.get_login_username_cookie;',
'--:P9997_REMEMBER := case when :P9997_ID_CONTRATO_PLANO is not null then ''Y'' end;'))
,p_process_clob_language=>'PLSQL'
,p_process_when_type=>'NEVER'
,p_internal_uid=>168071773921481521
);
wwv_flow_imp.component_end;
end;
/
