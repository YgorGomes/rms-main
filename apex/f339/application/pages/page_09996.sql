prompt --application/pages/page_09996
begin
--   Manifest
--     PAGE: 09996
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
 p_id=>9996
,p_name=>'LOGIN - DIGITE O CPF'
,p_alias=>'LOGIN-DIGITE-O-CPF'
,p_step_title=>unistr('Autentica\00E7\00E3o - CPF')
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
'@media (min-width: 500px){',
'.t-Login-region {',
'    width: 430px;',
'    max-width: 460px;',
'}',
'',
'}',
''))
,p_step_template=>wwv_flow_imp.id(401028390345715704)
,p_page_template_options=>'#DEFAULT#'
,p_page_is_public_y_n=>'Y'
,p_page_component_map=>'12'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(454349655791767808)
,p_plug_name=>unistr('Portal do Benefici\00E1rio')
,p_icon_css_classes=>'app-icon'
,p_region_template_options=>'#DEFAULT#:t-Login-region--headerIcon'
,p_plug_template=>wwv_flow_imp.id(401074393439715736)
,p_plug_display_sequence=>10
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'TEXT',
  'show_line_breaks', 'Y')).to_clob
,p_plug_comment=>wwv_flow_string.join(wwv_flow_t_varchar2(
'.t-Login-region {',
'    width: 430px;',
'    max-width: 460px;',
'}',
'',
'.apex-item-icon fa fa-user{',
'    color: #333333!important;',
'}',
'',
'.t-PageBody--login {',
'    overflow: hidden;',
'}',
'',
'.t-Alert--page .t-Alert-icon {',
'    padding: 16px 16px 16px;',
'}',
'',
'.t-Login-header {',
'    padding: 17px;',
'    margin-bottom: -5px;',
'    margin-top: -25px;',
'}',
'',
'.t-Login-region {',
'    background-color: rgba(255, 255, 255, 0.65);    ',
'    box-shadow: 0 8px 24px -4px rgba(0, 0, 0, 0.2), 0 0 0 1px rgba(0, 0, 0, 0.1);',
'}',
'',
'',
'body .t-Login-title {',
'    color: #404040;',
'    display: none;',
'}'))
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(287207178696527209)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(454349655791767808)
,p_button_name=>'LOGIN'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--danger:t-Button--iconRight:t-Button--hoverIconPush'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>unistr('Pr\00F3ximo')
,p_button_position=>'NEXT'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(240132741326694133)
,p_button_sequence=>50
,p_button_plug_id=>wwv_flow_imp.id(454349655791767808)
,p_button_name=>'BTN_NAO_CONSEGUI_ACESSAR'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--danger:t-Button--link:t-Button--iconRight'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>unistr('N\00E3o consegui acessar')
,p_button_position=>'NEXT'
,p_button_condition_type=>'NEVER'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(240132909119694134)
,p_branch_name=>'BTN_NAO_CONSEGUI_ACESSAR'
,p_branch_action=>'f?p=&APP_ID.:69:&SESSION.::&DEBUG.:CR,69:P69_PAG:9996&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_when_button_id=>wwv_flow_imp.id(240132741326694133)
,p_branch_sequence=>40
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(163592273092583122)
,p_name=>'P9996_TELEFONE_0800'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(454349655791767808)
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(163592356765583123)
,p_name=>'P9996_TELEFONE_WHATS'
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(454349655791767808)
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(179671411704845559)
,p_name=>'P9996_REMEMBER'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(454349655791767808)
,p_display_as=>'NATIVE_HIDDEN'
,p_display_when_type=>'NEVER'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(179671478082845560)
,p_name=>'P9996_USERNAME'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(454349655791767808)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(278514208262838868)
,p_name=>'P9996_USUARIO'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(454349655791767808)
,p_prompt=>unistr('Usu\00E1rio')
,p_placeholder=>'Digite o CPF'
,p_display_as=>'PLUGIN_APEX MASK PLUGIN'
,p_cSize=>30
,p_cHeight=>1
,p_field_template=>wwv_flow_imp.id(401136378884715778)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'attribute_01', '000.000.000-00',
  'attribute_02', 'N',
  'attribute_03', 'N',
  'attribute_04', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(278514815364838874)
,p_name=>'P9996_RETORNA_PARCEIRO'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(454349655791767808)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(287223158142543787)
,p_name=>'P9996_MSG'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(454349655791767808)
,p_item_default=>'Central de atendimento'
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(278514276763838869)
,p_validation_name=>'VLD_EXISTE_CPF'
,p_validation_sequence=>10
,p_validation=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'',
' V_VALIDA NUMBER;',
'',
'BEGIN',
'',
' SELECT COUNT(1)',
'   INTO V_VALIDA',
'   FROM VW_BENEFICIARIO_PORTAL',
'  WHERE CPF                 = REPLACE(REPLACE(:P9996_USUARIO,''-''),''.'')',
'    AND ID_CLIENTE_CONTRATO IN (SELECT ID_CLIENTE_CONTRATO',
'                                  FROM TABLE(PKG_AUTENTICACAO_PORTAL.FNC_RET_CONTRATOS_ACESSOS(130)));',
'',
'  IF V_VALIDA = 0 THEN',
'   RETURN FALSE;',
'  END IF;',
'',
'END;'))
,p_validation2=>'PLSQL'
,p_validation_type=>'FUNC_BODY_RETURNING_BOOLEAN'
,p_error_message=>unistr('Usu\00E1rio ou senha, inv\00E1lido.')
,p_when_button_pressed=>wwv_flow_imp.id(287207178696527209)
,p_associated_item=>wwv_flow_imp.id(278514208262838868)
,p_error_display_location=>'INLINE_WITH_FIELD'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(216597523586276695)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Set Username Cookie'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'apex_authentication.send_login_username_cookie (',
'    p_username => lower(:P9996_USUARIO),',
'    p_consent  => :P9996_REMEMBER = ''Y'' );'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_type=>'NEVER'
,p_internal_uid=>97465090383234512
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(230743879626032847)
,p_process_sequence=>30
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'PRC_REDIRECT'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
' ',
' V_VALIDA NUMBER;',
'',
'BEGIN',
'',
' SELECT COUNT(DISTINCT ID_CONTRATO_PLANO)',
'   INTO V_VALIDA',
'   FROM VW_BENEFICIARIO_PORTAL',
'  WHERE CPF = REPLACE(REPLACE(:P9996_USUARIO,''-''),''.'')',
'    AND ID_CLIENTE_CONTRATO IN (SELECT ID_CLIENTE_CONTRATO',
'                                  FROM TABLE(PKG_AUTENTICACAO_PORTAL.FNC_RET_CONTRATOS_ACESSOS(130)));',
'',
'  IF V_VALIDA = 1 THEN',
'   APEX_UTIL.REDIRECT_URL( P_URL      =>  (APEX_PAGE.GET_URL(P_APPLICATION => :APP_ID,',
'                                                             P_PAGE        => 9998,',
'                                                             P_ITEMS       => ''P9998_PAGE_RETORNO'',',
'                                                             P_VALUES      => ''9996'')));',
'  ELSIF V_VALIDA > 1 THEN',
'   APEX_UTIL.REDIRECT_URL( P_URL      =>  (APEX_PAGE.GET_URL(P_APPLICATION => :APP_ID,',
'                                                             P_PAGE        => 9997,',
'                                                             P_ITEMS       => ''P9997_PAGE_RETORNO'',',
'                                                             P_VALUES      => ''9996'',',
'                                                             P_CLEAR_CACHE => 9997)));',
'  END IF;',
'',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when=>'BTN_NAO_CONSEGUI_ACESSAR'
,p_process_when_type=>'REQUEST_NOT_EQUAL_CONDITION'
,p_internal_uid=>111611446422990664
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(287212038784527215)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Get Username Cookie'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
':P9996_USUARIO  := apex_authentication.get_login_username_cookie;',
'--raise_application_error(-20001, ''teste : '' || :P9996_USUARIO);',
'',
':P9996_REMEMBER := case when :P9996_USUARIO is not null then ''Y'' end;',
'',
''))
,p_process_clob_language=>'PLSQL'
,p_process_when_type=>'NEVER'
,p_internal_uid=>168079605581485032
);
wwv_flow_imp.component_end;
end;
/
