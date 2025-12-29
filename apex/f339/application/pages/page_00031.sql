prompt --application/pages/page_00031
begin
--   Manifest
--     PAGE: 00031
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
 p_id=>31
,p_name=>'RMS-PORTAL-PNB-ALTERAR SENHA'
,p_alias=>'RMS-PNB-ALTERAR-SENHA'
,p_page_mode=>'MODAL'
,p_step_title=>'Alterar Senha'
,p_autocomplete_on_off=>'OFF'
,p_javascript_code=>wwv_flow_string.join(wwv_flow_t_varchar2(
'function saveButton() {',
'    ',
'                            Swal.fire({',
unistr('                                        title:              ''Ao alterar a senha voc\00EA ser\00E1 direcionado para a p\00E1gina de login, confirma a altera\00E7\00E3o?'','),
'                                        icon:               ''question'',',
'                                        confirmButtonColor: ''#42be31'',',
'                                        confirmButtonText:  ''Sim'',',
'                                        showCancelButton:   true,',
'                                        cancelButtonColor:  ''#0065B7''}).then((result) => { if (result.value) {             ',
'                                                                                                           apex.submit(''SAVE'');',
'                                                                                                         }',
'                                                                                     }',
'                                                                             );',
'                     }',
'function viewPassword() {',
'  var passwordInput = document.getElementById(''P31_NOVA_SENHA'');',
'  var confirmPasswordInput = document.getElementById(''P31_CONFIRMA_NOVA_SENHA'');',
'  var passStatus = document.getElementById(''pass-status'');',
'  var confirmPassStatus = document.getElementById(''confirm-pass-status'');',
'',
'  if (passwordInput.type == ''password'' && confirmPasswordInput.type == ''password'') {',
'    passwordInput.type = ''text'';',
'    confirmPasswordInput.type = ''text'';',
'    passStatus.className = ''fa fa-eye-slash field-icon'';',
'    confirmPassStatus.className = ''fa fa-eye-slash field-icon'';',
'  } else {',
'    passwordInput.type = ''password'';',
'    confirmPasswordInput.type = ''password'';',
'    passStatus.className = ''fa fa-eye field-icon'';',
'    confirmPassStatus.className = ''fa fa-eye field-icon'';',
'  }',
'}',
''))
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'.swal2-popup {',
'    width: 45em!important;',
'}',
'.field-icon {',
'    right : 30px;',
'    margin-left: -25px;',
'    margin-top: 14px;',
'    position: sticky;',
'    z-index: 2;',
'    color: #dc0000;',
'}'))
,p_step_template=>wwv_flow_imp.id(401043125721715713)
,p_page_template_options=>'#DEFAULT#'
,p_dialog_height=>'450'
,p_dialog_width=>'700'
,p_page_component_map=>'16'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(369710605352142537)
,p_plug_name=>'New'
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
 p_id=>wwv_flow_imp.id(394747565499885323)
,p_plug_name=>'Alterar Senha'
,p_region_template_options=>'#DEFAULT#:t-Region--removeHeader:t-Region--textContent:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>10
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_item_display_point=>'BELOW'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div style="padding: 10px;">',
'  <i class="fa fa-exclamation-triangle" style="color: #dc0000; margin-right: 10px;"></i>',
unistr('  <strong>Aten\00E7\00E3o, sua senha deve conter:</strong>'),
'  <ul style="margin-top: 10px;">',
unistr('    <li>N\00E3o deve conter ponto, tra\00E7o ou espa\00E7o.</li>'),
unistr('    <li>Ao menos um caractere Num\00E9rico.</li>'),
unistr('    <li>Ao menos um caractere Min\00FAsculo.</li>'),
unistr('    <li>Ao menos um caractere Mai\00FAsculo.</li>'),
unistr('    <li>Oito d\00EDgitos ou mais.</li>'),
'  </ul>',
'</div>',
''))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(501332954765762257)
,p_plug_name=>'dialogSucess'
,p_region_template_options=>'#DEFAULT#:t-Region--removeHeader:t-Region--noUI:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>20
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<script>',
'Swal.fire({',
'  icon: ''success'',',
'  title: ''Senha alterada com sucesso.'',',
'  showConfirmButton: false,',
'  timer: 5000',
'})',
'</script>'))
,p_plug_display_condition_type=>'VAL_OF_ITEM_IN_COND_EQ_COND2'
,p_plug_display_when_condition=>'P31_NOVA_SENHA_RETORNO'
,p_plug_display_when_cond2=>'1'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(504933863945337677)
,p_plug_name=>'dialogErro'
,p_region_template_options=>'#DEFAULT#:t-Region--removeHeader:t-Region--noUI:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>30
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<script>',
'    Swal.fire({',
'                  icon: ''error'',',
'                  title: ''Oops...'',',
'                  text: ''&P31_MSG_RETORNO.''',
'              })',
'</script>'))
,p_plug_display_condition_type=>'FUNCTION_BODY'
,p_plug_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
' IF :P31_RETORNO != ''1'' THEN',
'  RETURN TRUE;',
' END IF;',
'END;'))
,p_plug_display_when_cond2=>'PLSQL'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(367750076878032234)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(369710605352142537)
,p_button_name=>'SAVE'
,p_button_action=>'REDIRECT_URL'
,p_button_template_options=>'#DEFAULT#:t-Button--iconLeft:t-Button--hoverIconPush'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'Salvar Senha'
,p_button_position=>'BOTTOM'
,p_button_alignment=>'RIGHT'
,p_button_redirect_url=>unistr('javascript:saveButtonMessage(''SAVE'',''Ao alterar a senha voc\00EA ser\00E1 direcionado para a p\00E1gina de login, para a autentica\00E7\00E3o com a senha nova, confirma a altera\00E7\00E3o?'');')
,p_icon_css_classes=>'fa-save'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(367749685135032233)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(369710605352142537)
,p_button_name=>'voltar'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--danger:t-Button--simple:t-Button--iconLeft:t-Button--hoverIconPush'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'Voltar'
,p_button_position=>'BOTTOM'
,p_button_alignment=>'LEFT'
,p_button_redirect_url=>'f?p=&APP_ID.:6:&SESSION.::&DEBUG.:RP,6::'
,p_icon_css_classes=>'fa-arrow-left'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(367753620097032261)
,p_branch_name=>'BTN_SALVAR_SENHA'
,p_branch_action=>'f?p=&APP_ID.:9996:&SESSION.::&DEBUG.:RP,9996::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>10
,p_branch_condition_type=>'VAL_OF_ITEM_IN_COND_EQ_COND2'
,p_branch_condition=>'P31_RETORNO'
,p_branch_condition_text=>'1'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(367750514362032238)
,p_name=>'P31_NOVA_SENHA_RETORNO'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(394747565499885323)
,p_use_cache_before_default=>'NO'
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(367750845580032240)
,p_name=>'P31_MENSAGEM'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(394747565499885323)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(367751300452032240)
,p_name=>'P31_MSG_RETORNO'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(394747565499885323)
,p_use_cache_before_default=>'NO'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
unistr('SELECT CASE :P31_RETORNO WHEN ''2'' THEN ''A confirma\00E7\00E3o da senha est\00E1 diferente'''),
'                         WHEN ''3'' THEN ''Favor preencher a nova senha''',
unistr('                         WHEN ''4'' THEN ''Favor preencher a confirma\00E7\00E3o nova senha'''),
'       END',
'  FROM DUAL'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(367751649104032241)
,p_name=>'P31_NOVA_SENHA'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(394747565499885323)
,p_placeholder=>'Digite a nova senha'
,p_post_element_text=>'<i id="pass-status" class="fa fa-eye field-icon" onclick="viewPassword()"></i>'
,p_display_as=>'NATIVE_PASSWORD'
,p_cSize=>30
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_template_options=>'#DEFAULT#'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'submit_when_enter_pressed', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(367752086933032241)
,p_name=>'P31_CONFIRMA_NOVA_SENHA'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(394747565499885323)
,p_prompt=>'Confirme a nova senha'
,p_post_element_text=>'<i id="confirm-pass-status" class="fa fa-eye field-icon" onclick="viewPassword()"></i>'
,p_display_as=>'NATIVE_PASSWORD'
,p_cSize=>30
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_template_options=>'#DEFAULT#'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'submit_when_enter_pressed', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(369711102145142542)
,p_name=>'P31_RETORNO'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(394747565499885323)
,p_use_cache_before_default=>'NO'
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(369710694087142538)
,p_validation_name=>'VLD_NOVA_SENHA_RETORNO'
,p_validation_sequence=>10
,p_validation=>wwv_flow_string.join(wwv_flow_t_varchar2(
'IF :P31_NOVA_SENHA_RETORNO != 4 THEN',
' RETURN FALSE;',
'END IF;'))
,p_validation2=>'PLSQL'
,p_validation_type=>'FUNC_BODY_RETURNING_BOOLEAN'
,p_error_message=>wwv_flow_string.join(wwv_flow_t_varchar2(
'Politica de Senha deve contar ao menos: <br>',
unistr('- 1 car\00E1cter mai\00FAsculo. <br>'),
unistr('- 1 car\00E1cter min\00FAsculo. <br>'),
unistr('- 1 n\00FAmero <br>'),
unistr('- 8 d\00EDgitos')))
,p_validation_condition=>'SAVE'
,p_validation_condition_type=>'REQUEST_IN_CONDITION'
,p_associated_item=>wwv_flow_imp.id(367751649104032241)
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(369710777920142539)
,p_validation_name=>'VLD_COMPARACAO_SENHAS'
,p_validation_sequence=>20
,p_validation=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
' ',
' IF :P31_NOVA_SENHA != :P31_CONFIRMA_NOVA_SENHA THEN',
'  RETURN FALSE;',
' END IF;',
'',
'END;'))
,p_validation2=>'PLSQL'
,p_validation_type=>'FUNC_BODY_RETURNING_BOOLEAN'
,p_error_message=>unistr('As senhas n\00E3o conferem.')
,p_validation_condition=>'SAVE'
,p_validation_condition_type=>'REQUEST_IN_CONDITION'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(369710926507142540)
,p_validation_name=>'VLD_NOVA_SENHA'
,p_validation_sequence=>30
,p_validation=>'P31_NOVA_SENHA'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>'Favor preencher a Nova Senha.'
,p_validation_condition=>'SAVE'
,p_validation_condition_type=>'REQUEST_IN_CONDITION'
,p_associated_item=>wwv_flow_imp.id(367751649104032241)
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(369710989733142541)
,p_validation_name=>'VLD_CONFIRMA_NOVA_SENHA'
,p_validation_sequence=>40
,p_validation=>'P31_CONFIRMA_NOVA_SENHA'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>unistr('Favor preencher a Confirma\00E7\00E3o Nova Senha.')
,p_validation_condition=>'SAVE'
,p_validation_condition_type=>'REQUEST_IN_CONDITION'
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(368018986854892582)
,p_name=>'AD-PLUGIN-SENHA'
,p_event_sequence=>10
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'ready'
,p_display_when_type=>'NEVER'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(368019382681892584)
,p_event_id=>wwv_flow_imp.id(368018986854892582)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'PLUGIN_COM.BLOGSPOT.NHASKO.PASSWORDSTRENGTH'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P31_NOVA_SENHA'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(367753060786032259)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'PRC_ALTERA_SENHA'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'',
'    V_VALIDA_SENHA BOOLEAN := FNC_PORTAL_VALIDA_SENHA(:P31_NOVA_SENHA);',
'',
'BEGIN',
'',
'    IF V_VALIDA_SENHA THEN',
'        PKG_AUTENTICACAO_PORTAL.PRC_ALTERA_SENHA_ID(',
'            P_ID_CLIENTE_BENEFICIARIO => :GLOBAL_ID_CLIENTE_BENEFICIARIO,',
'    		P_NOVA_SENHA              => :P31_NOVA_SENHA,',
'    		P_CONFIRMA_NOVA_SENHA     => :P31_CONFIRMA_NOVA_SENHA,',
'    		PO_RETORNO                => :P31_RETORNO,',
'    		PO_MENSAGEM               => :P31_MENSAGEM);',
'    ELSE',
'            apex_error.add_error (',
unistr('                p_message          => ''A senha informada n\00E3o atende aos requisitos de seguran\00E7a. '' ||'),
unistr('                    ''Certifique-se de incluir letras mai\00FAsculas, min\00FAsculas, n\00FAmeros e ter pelo '' ||'),
unistr('                    '' menos 8 caracteres, sem espa\00E7os, pontos ou tra\00E7os.'','),
'                p_display_location => apex_error.c_inline_in_notification );',
'    END IF;',
'',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_process_error_message=>'Erro ao alterar senha!'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(367750076878032234)
,p_internal_uid=>248620627582990076
);
wwv_flow_imp.component_end;
end;
/
