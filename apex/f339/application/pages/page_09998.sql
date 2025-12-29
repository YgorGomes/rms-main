prompt --application/pages/page_09998
begin
--   Manifest
--     PAGE: 09998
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
 p_id=>9998
,p_name=>'LOGIN - DIGITE A SENHA'
,p_alias=>'LOGIN-DIGITE-A-SENHA'
,p_step_title=>unistr('Autentica\00E7\00E3o - Senha')
,p_warn_on_unsaved_changes=>'N'
,p_first_item=>'AUTO_FIRST_ITEM'
,p_autocomplete_on_off=>'OFF'
,p_javascript_code=>wwv_flow_string.join(wwv_flow_t_varchar2(
'/*function viewPassword()',
'{',
'  var passwordInput = document.getElementById(''P9998_SENHA'');',
'  var passStatus = document.getElementById(''pass-status'');',
'',
'  if (passwordInput.type == ''password''){',
'    passwordInput.type=''text'';',
'    passStatus.className=''fa fa-eye-slash field-icon'';',
'    ',
'  }',
'  else{',
'    passwordInput.type=''password'';',
'    passStatus.className=''fa fa-eye field-icon'';',
'  }',
'}',
'',
'*/'))
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'.app-icon {',
'    background-color: transparent;',
'}',
'',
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
'/*BODY - tamanho do radio group*/',
'@media (min-width: 400px){',
'.t-Login-region {',
'    width: 430px;',
'    max-width: 460px;',
'}',
'}',
'.field-icon {',
'    right : 30px;',
'    margin-left: -25px;',
'    margin-top: 14px;',
'    position: sticky;',
'    z-index: 2;',
'    color: #dc0000;',
'}'))
,p_step_template=>wwv_flow_imp.id(401028390345715704)
,p_page_template_options=>'#DEFAULT#'
,p_page_is_public_y_n=>'Y'
,p_page_comment=>wwv_flow_string.join(wwv_flow_t_varchar2(
'.t-Form-fieldContainer--radioButtonGroup .apex-item-group--rc input + label, .apex-button-group input + label, .t-Button:not(.t-Button--simple), .ui-button, .a-Button, .a-Button.a-Button--popupLOV, .a-IG-button.a-IG-button--controls {',
'    color: #f0f0f0;',
'    background-color: #dc0000;',
'    box-shadow: 0 0 0 0px rgba(0, 0, 0, 0.125) inset;',
'}',
'',
'.t-Button:focus:before, .a-Button:focus:before, .ui-button:focus:before, .t-Button.is-active:focus:before, .a-Button.is-active:focus:before, .ui-button.is-active:focus:before {',
'    box-shadow: 0 0 0 0px #ffffff inset !important;',
'    opacity: 1;',
'}',
'',
'.t-Button:not(.t-Button--link):not(.t-Button--header):active, .t-Button:not(.t-Button--link):not(.t-Button--header).is-active {',
'    box-shadow: 0 0 0 0px rgba(0, 0, 0, 0.15) inset, 0 0px 0px rgba(0, 0, 0, 0.15) inset !important;',
'}',
'',
'.t-Form-fieldContainer--radioButtonGroup .apex-item-group--rc input + label:hover, .apex-button-group input + label:hover, .t-Button:not(.t-Button--simple):hover, .ui-button:hover, .a-Button:hover, .a-Button.a-Button--popupLOV:hover, .a-IG-button.a-I'
||'G-button--controls:hover {',
'    box-shadow: 0 0 0 0px rgba(0, 0, 0, 0.15) inset;',
'}',
'',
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
'}',
'',
'.col-12 {',
'    width: 100%;',
'}'))
,p_page_component_map=>'16'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(480953082810797746)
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
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(278515133730838877)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(480953082810797746)
,p_button_name=>'VOLTAR'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--large:t-Button--danger:t-Button--noUI:t-Button--iconLeft:t-Button--hoverIconPush:t-Button--stretch:t-Button--gapBottom'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'Voltar'
,p_button_redirect_url=>'f?p=&APP_ID.:&P9998_PAGE_RETORNO.:&SESSION.::&DEBUG.:&P9998_PAGE_RETORNO.:P9997_PAGE_RETORNO:&P9998_PAGE_RETORNO.'
,p_icon_css_classes=>'fa-arrow-left'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(287214100729529386)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(480953082810797746)
,p_button_name=>'LOGIN'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--danger'
,p_button_template_id=>wwv_flow_imp.id(401137767114715783)
,p_button_image_alt=>'Entrar'
,p_button_position=>'NEXT'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(144470924903426085)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(480953082810797746)
,p_button_name=>'BTN_NAO_CONSEGUI_ACESSAR'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--danger:t-Button--link:t-Button--iconRight'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>unistr('N\00E3o consegui acessar')
,p_button_position=>'NEXT'
,p_button_condition_type=>'NEVER'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(227784096414236109)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(480953082810797746)
,p_button_name=>'BTN_ESQUECI_SENHA'
,p_button_action=>'REDIRECT_URL'
,p_button_template_options=>'#DEFAULT#:t-Button--danger:t-Button--link:t-Button--iconRight'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'Esqueci minha senha'
,p_button_position=>'NEXT'
,p_button_redirect_url=>'&P9998_URL_RESET.'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(278514467182838871)
,p_branch_name=>'BTN_ACESSAR'
,p_branch_action=>'f?p=&APP_ID.:6:&SESSION.::&DEBUG.:6::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>20
,p_branch_condition_type=>'ITEM_IS_NULL'
,p_branch_condition=>'P9998_ERRO'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(143041032933713592)
,p_branch_name=>'BTN_NAO_CONSEGUI_ACESSAR'
,p_branch_action=>'f?p=&APP_ID.:69:&SESSION.::&DEBUG.:CR,69:P69_TELEFONE_0800:&P9998_TELEFONE_0800.&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'BEFORE_COMPUTATION'
,p_branch_type=>'REDIRECT_URL'
,p_branch_when_button_id=>wwv_flow_imp.id(144470924903426085)
,p_branch_sequence=>10
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(227784157381236110)
,p_branch_name=>'BTN_ESQUECI_SENHA'
,p_branch_action=>'f?p=&APP_ID.:118:&SESSION.::&DEBUG.:CR,118::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'BEFORE_COMPUTATION'
,p_branch_type=>'REDIRECT_URL'
,p_branch_when_button_id=>wwv_flow_imp.id(227784096414236109)
,p_branch_sequence=>20
,p_branch_condition_type=>'NEVER'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(163591572296583115)
,p_name=>'P9998_TELEFONE_0800'
,p_item_sequence=>140
,p_item_plug_id=>wwv_flow_imp.id(480953082810797746)
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(163591673932583116)
,p_name=>'P9998_TELEFONE_WHATS'
,p_item_sequence=>150
,p_item_plug_id=>wwv_flow_imp.id(480953082810797746)
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(164719187311542814)
,p_name=>'P9998_ID_CLIENTE_BENEFICIARIO'
,p_item_sequence=>180
,p_item_plug_id=>wwv_flow_imp.id(480953082810797746)
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(165483992505980210)
,p_name=>'P9998_MSG'
,p_item_sequence=>120
,p_item_plug_id=>wwv_flow_imp.id(480953082810797746)
,p_item_default=>wwv_flow_string.join(wwv_flow_t_varchar2(
'Central de atendimento',
'&P9998_TELEFONE_0800.'))
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_tag_attributes=>'style="    background-color: transparent;     border: none;     text-align: -webkit-center;     font-size: 20px;     line-height: normal;     color: #202020;     font-weight: 700;     margin-bottom: 10px;"'
,p_display_when_type=>'NEVER'
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(179239027540512784)
,p_name=>'P9998_URL_RESET'
,p_item_sequence=>170
,p_item_plug_id=>wwv_flow_imp.id(480953082810797746)
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'APEX_PAGE.GET_URL(',
'    p_application => 334,',
'    p_page        => 1,',
'    p_items       => ''P1_CPF,P1_APP_ID,P1_TELEFONE,P1_WHATSAP_CLIENTE,P1_ID_BENEFICIARIO,P1_ID_CONTRATO_PLANO,P1_COLOR'',',
'    p_values      => :P9996_USUARIO ',
'                    ||'',''|| :APP_ID ',
'                    ||'',''|| :P9998_TELEFONE_0800 ',
'                    ||'',''|| :P9998_TELEFONE_WHATS',
'                    ||'',''|| NVL(:P9997_ID_CLIENTE_BENEFICIARIO, :P9998_ID_CLIENTE_BENEFICIARIO)',
'                    ||'',''|| :P9997_ID_CONTRATO_PLANO',
'                    ||'',''|| ''ce1d1d''',
')'))
,p_source_type=>'EXPRESSION'
,p_source_language=>'PLSQL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(179671746906845563)
,p_name=>'P9998_REMEMBER'
,p_item_sequence=>100
,p_item_plug_id=>wwv_flow_imp.id(480953082810797746)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(179671856222845564)
,p_name=>'P9998_USERNAME'
,p_item_sequence=>110
,p_item_plug_id=>wwv_flow_imp.id(480953082810797746)
,p_prompt=>'New'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_display_when_type=>'NEVER'
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_template_options=>'#DEFAULT#'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(218181845281490008)
,p_name=>'P9998_ERRO'
,p_item_sequence=>160
,p_item_plug_id=>wwv_flow_imp.id(480953082810797746)
,p_use_cache_before_default=>'NO'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(232696513926501366)
,p_name=>'P9998_DSP_NOME'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(480953082810797746)
,p_use_cache_before_default=>'NO'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
unistr('SELECT ''Ol\00E1, ''|| SUBSTR(NOME,1, INSTR(NOME,'' '')-1)'),
'  FROM VW_BENEFICIARIO_PORTAL',
' WHERE CPF        = REPLACE(REPLACE(:P9996_USUARIO,''.''),''-'')',
'   ',
'   AND ((:P9997_ID_CLIENTE IS NOT NULL',
'     AND ID_CLIENTE = :P9997_ID_CLIENTE)',
'      OR (:P9997_ID_CLIENTE IS NULL))'))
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
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(278514410467838870)
,p_name=>'P9998_SENHA'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(480953082810797746)
,p_prompt=>'New'
,p_placeholder=>'Digite sua senha'
,p_post_element_text=>'<i id="pass-status" class="fa fa-eye field-icon" aria-hidden="true" onClick="viewPassword()"></i>'
,p_display_as=>'NATIVE_PASSWORD'
,p_cSize=>30
,p_field_template=>wwv_flow_imp.id(401136378884715778)
,p_item_icon_css_classes=>'fa-key'
,p_item_template_options=>'#DEFAULT#'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'submit_when_enter_pressed', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(278514651209838873)
,p_name=>'P9998_PAGE_RETORNO'
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_imp.id(480953082810797746)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(278515218314838878)
,p_name=>'P9998_DSP_CPF'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(480953082810797746)
,p_use_cache_before_default=>'NO'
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
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(278515446316838880)
,p_name=>'P9998_DSP_PARCEIRO'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(480953082810797746)
,p_use_cache_before_default=>'NO'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ''Bem-Vindo a ''||NVL(NOME_FANTASIA,RAZAO_SOCIAL)',
'  FROM RMS_CLIENTE',
' WHERE ID = :P9997_ID_CLIENTE;'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_tag_attributes=>'style="    color: #202020;     background-color: transparent;     border-style: dashed;     font-size: 17px;     font-weight: 600;     border: none; text-align: center;     margin-top: -15px;"'
,p_display_when=>'P9997_ID_CLIENTE'
,p_display_when_type=>'ITEM_IS_NOT_NULL'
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
 p_id=>wwv_flow_imp.id(287216586152529388)
,p_name=>'P9998_NEW'
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(480953082810797746)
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
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(218181983691490009)
,p_name=>'show alert'
,p_event_sequence=>20
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P9998_ERRO'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(218182062827490010)
,p_event_id=>wwv_flow_imp.id(218181983691490009)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attribute_01=>wwv_flow_string.join(wwv_flow_t_varchar2(
'Swal.fire({',
'  icon: "error",',
'  title: "Oops...",',
unistr('  text: "Usu\00E1rio ou senha inv\00E1lido!",'),
'  footer: ''<a href="#">Why do I have this issue?</a>''',
'});'))
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(287218081053529389)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Login'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
' v_code  NUMBER;',
' v_errm  VARCHAR2(64);',
'',
'BEGIN',
'',
'apex_authentication.login(',
'    p_username => :P9996_USUARIO,',
'    p_password => :P9998_SENHA);',
'',
'EXCEPTION WHEN OTHERS THEN',
'    v_code := SQLCODE;',
'    v_errm := SUBSTR(SQLERRM, 1, 64);',
'    apex_debug.info(''#LOGINERROR: %s'', v_errm);',
'',
'  apex_error.add_error (',
unistr('    p_message          => ''Usu\00E1rio ou senha inv\00E1lidos'','),
'    p_display_location => apex_error.c_inline_in_notification );',
'',
'   :P9998_ERRO := 1;',
'',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when=>'BTN_ESQUECI_SENHA'
,p_process_when_type=>'REQUEST_NOT_EQUAL_CONDITION'
,p_internal_uid=>168085647850487206
,p_process_comment=>unistr('Usu\00E1rio ou senha inv\00E1lidos!')
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(287219259597529390)
,p_process_sequence=>40
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_SESSION_STATE'
,p_process_name=>'Clear Page(s) Cache'
,p_attribute_01=>'CLEAR_CACHE_CURRENT_PAGE'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when=>'BTN_ESQUECI_SENHA'
,p_process_when_type=>'REQUEST_NOT_EQUAL_CONDITION'
,p_internal_uid=>168086826394487207
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(177830406654292790)
,p_process_sequence=>50
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'TIME ZONE'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    APEX_UTIL.SET_SESSION_TIME_ZONE( P_TIME_ZONE => ''-03:00'');',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>58697973451250607
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(216597859614276699)
,p_process_sequence=>60
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'SET COOKIES SENHA'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'-- apex_authentication.send_login_username_cookie (',
'--     p_username => lower(:P9998_SENHA));',
'',
'',
'apex_authentication.send_login_username_cookie (',
'    p_username => lower(:P9998_SENHA),',
'    p_consent  => :P9996_REMEMBER = ''Y'' );'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_type=>'NEVER'
,p_internal_uid=>97465426411234516
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(287218873302529389)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Get Username Cookie'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
':P9998_SENHA := apex_authentication.get_login_username_cookie;',
'',
':P9998_REMEMBER := :P9996_REMEMBER;  ',
'',
'',
'-- :P9998_USERNAME := apex_authentication.get_login_username_cookie;',
'-- :P9998_REMEMBER := case when :P9998_USERNAME is not null then ''Y'' end;'))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>168086440099487206
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(167374991221378689)
,p_process_sequence=>20
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'PRC_BUSCA_0800'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'  SELECT NVL(CLCO.TELEFONE_CENTRAL,''0800 776 6013''),',
'         NVL(CLCO.TELEFONE_WHATSAPP,''5511983500126'')         ',
'	INTO :P9998_TELEFONE_0800,',
'         :P9998_TELEFONE_WHATS',
'    FROM RMS_CLIENTE_CONTRATO CLCO',
'   WHERE ID = NVL(:P9997_ID_CONTRATO_PLANO, (SELECT ID_CLIENTE_CONTRATO',
'                                               FROM VW_BENEFICIARIO_PORTAL',
'                                              WHERE CPF = REPLACE(REPLACE(:P9996_USUARIO,''-''),''.'')',
'                                                AND ID_CLIENTE_CONTRATO IN (SELECT ID_CLIENTE_CONTRATO',
'                                                                              FROM TABLE(PKG_AUTENTICACAO_PORTAL.FNC_RET_CONTRATOS_ACESSOS(:APP_ID)))));',
'   ',
'  SELECT ID',
'    INTO :P9998_ID_CLIENTE_BENEFICIARIO',
'                 FROM VW_BENEFICIARIO_PORTAL',
'                WHERE CPF = REPLACE(REPLACE(:P9996_USUARIO,''.'',''''),''-'','''') ',
'                  AND ID_CLIENTE_CONTRATO IN (SELECT ID_CLIENTE_CONTRATO',
'                                               FROM TABLE(PKG_AUTENTICACAO_PORTAL.FNC_RET_CONTRATOS_ACESSOS(:APP_ID)));',
'',
'EXCEPTION ',
'    WHEN OTHERS THEN',
'        :P9998_TELEFONE_0800  := ''0800 776 6013'';',
'        :P9998_TELEFONE_WHATS := ''5511983500126'';',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>48242558018336506
);
wwv_flow_imp.component_end;
end;
/
