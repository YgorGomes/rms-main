prompt --application/pages/page_09999
begin
--   Manifest
--     PAGE: 09999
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
 p_id=>9999
,p_name=>'Login Page'
,p_alias=>'LOGIN'
,p_step_title=>'Portal RMS '
,p_warn_on_unsaved_changes=>'N'
,p_first_item=>'AUTO_FIRST_ITEM'
,p_autocomplete_on_off=>'OFF'
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'.apex-item-icon fa fa-user{',
'    color: #333333!important;',
'}',
'',
'.t-PageBody--login {',
'    overflow: hidden;',
'}',
'',
'.app-icon {',
'    background-color: transparent;',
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
'}',
'',
'span.t-Login-logo{',
'    background-image: url(#APP_IMAGES#rmsLogoSmall.png);',
'    background-size: contain;',
'    width: 271px;',
'    height: 121px;',
'}',
'',
'.t-Login-container {',
' background: url(#APP_IMAGES#banner-portal-rms.jpg);	',
' background-size: 100%;',
'}',
'',
'.col-12 {',
'    width: 100%;',
'}'))
,p_step_template=>wwv_flow_imp.id(401028390345715704)
,p_page_template_options=>'#DEFAULT#'
,p_page_is_public_y_n=>'Y'
,p_page_component_map=>'10'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(401164296684715923)
,p_plug_name=>'Portal Pernambucanas'
,p_icon_css_classes=>'app-icon'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(401074393439715736)
,p_plug_display_sequence=>10
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'TEXT',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(401169020168715944)
,p_plug_name=>'Language Selector'
,p_parent_plug_id=>wwv_flow_imp.id(401164296684715923)
,p_region_template_options=>'#DEFAULT#'
,p_component_template_options=>'#DEFAULT#'
,p_escape_on_http_output=>'Y'
,p_plug_template=>wwv_flow_imp.id(401048254937715723)
,p_plug_display_sequence=>20
,p_plug_display_point=>'SUB_REGIONS'
,p_plug_source=>'apex_lang.emit_language_selector_list;'
,p_plug_source_type=>'NATIVE_PLSQL'
,p_plug_query_num_rows=>15
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(401167144654715939)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(401164296684715923)
,p_button_name=>'LOGIN'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_imp.id(401137767114715783)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Acessar'
,p_button_position=>'NEXT'
,p_button_alignment=>'RIGHT'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(369709711968142528)
,p_button_sequence=>50
,p_button_plug_id=>wwv_flow_imp.id(401164296684715923)
,p_button_name=>'ESQUECEU_SENHA'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--noUI'
,p_button_template_id=>wwv_flow_imp.id(401137767114715783)
,p_button_image_alt=>'Esqueci minha Senha'
,p_button_position=>'NEXT'
,p_button_alignment=>'RIGHT'
,p_button_redirect_url=>'f?p=&APP_ID.:35:&SESSION.::&DEBUG.:::'
,p_button_condition_type=>'NEVER'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(271478924804748375)
,p_name=>'P9999_ID_CLIENTE'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(401164296684715923)
,p_prompt=>'Selecione o Parceiro'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select NOME_FANTASIA D,',
'       ID R',
'  from rms_cliente',
' where id in (10059,549) '))
,p_lov_display_null=>'YES'
,p_lov_null_text=>'- Selecione o Parceiro -'
,p_cHeight=>1
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(401164663549715928)
,p_name=>'P9999_USERNAME'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(401164296684715923)
,p_prompt=>'Username'
,p_placeholder=>unistr('Usu\00E1rio')
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>40
,p_cMaxlength=>100
,p_field_template=>wwv_flow_imp.id(401136378884715778)
,p_item_icon_css_classes=>'fa-user'
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(401165080832715930)
,p_name=>'P9999_PASSWORD'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(401164296684715923)
,p_prompt=>'Password'
,p_placeholder=>'Senha'
,p_display_as=>'NATIVE_PASSWORD'
,p_cSize=>40
,p_cMaxlength=>100
,p_field_template=>wwv_flow_imp.id(401136378884715778)
,p_item_icon_css_classes=>'fa-key'
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'submit_when_enter_pressed', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(401166246522715935)
,p_name=>'P9999_REMEMBER'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(401164296684715923)
,p_prompt=>unistr('Relembrar Usu\00E1rio?')
,p_display_as=>'NATIVE_CHECKBOX'
,p_named_lov=>'LOGIN_REMEMBER_USERNAME'
,p_lov=>'.'||wwv_flow_imp.id(401165409332715931)||'.'
,p_display_when_type=>'NEVER'
,p_field_template=>wwv_flow_imp.id(401136378884715778)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'YES'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>',
'If you select this checkbox, the application will save your username in a persistent browser cookie named "LOGIN_USERNAME_COOKIE".',
'When you go to the login page the next time,',
'the username field will be automatically populated with this value.',
'</p>',
'<p>',
'If you deselect this checkbox and your username is already saved in the cookie,',
'the application will overwrite it with an empty value.',
'You can also use your browser''s developer tools to completely remove the cookie.',
'</p>'))
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_of_columns', '1')).to_clob
,p_multi_value_type=>'SEPARATED'
,p_multi_value_separator=>':'
,p_item_comment=>'apex_authentication.persistent_cookies_enabled'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(409787684108240347)
,p_name=>'P9999_NEW'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(401164296684715923)
,p_item_default=>wwv_flow_string.join(wwv_flow_t_varchar2(
'Central de Atendimento',
'0800 776 6013'))
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_tag_attributes=>'style="    background-color: transparent;     border: none;     text-align: -webkit-center;     font-size: 20px;     line-height: normal;     color: #1b3c85;     font-weight: 700;     margin-bottom: 10px;"'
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
 p_id=>wwv_flow_imp.id(271479054544748377)
,p_validation_name=>'VLD-ID-CLIENTE'
,p_validation_sequence=>10
,p_validation=>'P9999_ID_CLIENTE'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>unistr('\00C9 obrigat\00F3rio selecionar o Parceiro!')
,p_always_execute=>'Y'
,p_associated_item=>wwv_flow_imp.id(271478924804748375)
,p_error_display_location=>'INLINE_WITH_FIELD'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(401167908766715941)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Set Username Cookie'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'apex_authentication.send_login_username_cookie (',
'    p_username => lower(:P9999_USERNAME),',
'    p_consent  => :P9999_REMEMBER = ''Y'' );'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>282035475563673758
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(401167516998715941)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Login'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'apex_authentication.login(',
'    p_username => :P9999_USERNAME,',
'    p_password => :P9999_PASSWORD );'))
,p_process_clob_language=>'PLSQL'
,p_process_error_message=>unistr('Usu\00E1rio ou senha inv\00E1lidos!')
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>282035083795673758
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(271479305605748379)
,p_process_sequence=>30
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'PRC_CARREGA_DADOS'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'  SELECT INITCAP(NOME),',
'         CPF,',
'         :P9999_ID_CLIENTE,',
'         :P9999_ID_CLIENTE',
'    INTO :GLOBAL_NOME_USUARIO,',
'         :GLOBAL_APP_USER,',
'         :GLOBAL_ID_CLIENTE,',
'         :GLOBAL_ID_CLIENTE',
'    FROM RMS_CLIENTE_BENEFICIARIO  ',
'   WHERE CPF        = REPLACE(REPLACE(:P9999_USERNAME,''-''),''.'')',
'     AND ID_CLIENTE = :P9999_ID_CLIENTE;',
'EXCEPTION',
'  WHEN OTHERS THEN',
'    :NOME_USUARIO := ''ERRO'';',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(401167144654715939)
,p_internal_uid=>152346872402706196
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(401168743916715942)
,p_process_sequence=>40
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_SESSION_STATE'
,p_process_name=>'Clear Page(s) Cache'
,p_attribute_01=>'CLEAR_CACHE_CURRENT_PAGE'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>282036310713673759
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(401168347698715942)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Get Username Cookie'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
':P9999_USERNAME := apex_authentication.get_login_username_cookie;',
':P9999_REMEMBER := case when :P9999_USERNAME is not null then ''Y'' end;'))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>282035914495673759
);
wwv_flow_imp.component_end;
end;
/
