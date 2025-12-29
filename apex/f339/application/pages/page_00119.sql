prompt --application/pages/page_00119
begin
--   Manifest
--     PAGE: 00119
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
 p_id=>119
,p_name=>'RMS-PORTAL-BENE-ALTERAR-SENHA'
,p_alias=>'RMS-PORTAL-BENE-ALTERAR-SENHA'
,p_step_title=>'Alterar Senha'
,p_autocomplete_on_off=>'OFF'
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'#alterar {',
'    display: flex;',
'    flex-direction: column;',
'    justify-content: center; /* Centraliza verticalmente */',
'    align-items: center; /* Centraliza horizontalmente */',
'    height: 100vh; /* Ocupa toda a altura da tela */',
'    background-color: transparent !important; /* Fundo transparente */',
unistr('    width: 100%; /* Ocupa toda a largura dispon\00EDvel */'),
'}',
'',
'#token, #alterar-senha {',
'    width: 80vw !important; /* Largura baseada na tela */',
'    max-width: 600px !important; /* Define um limite */',
unistr('    min-width: 400px !important; /* Garante que n\00E3o fique pequeno */'),
unistr('    padding: 20px; /* Adiciona espa\00E7o interno */'),
'    background-color: transparent !important; /* Fundo transparente */',
'    border-radius: 8px; /* Bordas arredondadas */',
'    box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1); /* Sombra para destacar */',
unistr('    text-align: center; /* Centraliza o conte\00FAdo interno */'),
'}',
''))
,p_step_template=>wwv_flow_imp.id(238128173333898401)
,p_page_template_options=>'#DEFAULT#'
,p_page_is_public_y_n=>'Y'
,p_browser_cache=>'N'
,p_deep_linking=>'N'
,p_page_component_map=>'16'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(227785645925236125)
,p_plug_name=>'Alterar'
,p_region_name=>'alterar'
,p_region_template_options=>'#DEFAULT#:t-Region--removeHeader:t-Region--noBorder:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>20
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(227786001201236128)
,p_plug_name=>'Token'
,p_region_name=>'token'
,p_parent_plug_id=>wwv_flow_imp.id(227785645925236125)
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>60
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(233828439949132086)
,p_plug_name=>'Alterar Senha'
,p_region_name=>'alterar-senha'
,p_parent_plug_id=>wwv_flow_imp.id(227785645925236125)
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>70
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(233832752073132129)
,p_plug_name=>'Texto'
,p_parent_plug_id=>wwv_flow_imp.id(233828439949132086)
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--removeHeader:t-Region--noBorder:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>10
,p_plug_display_point=>'SUB_REGIONS'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div align="left">',
unistr('  <p><strong>\D83D\DD12 Aten\00E7\00E3o! Sua senha deve conter:</strong></p>'),
'  <ul>',
unistr('    <li>\274C N\00E3o deve conter ponto, tra\00E7o ou espa\00E7o.</li>'),
unistr('    <li>\D83D\DD22 Ao menos um caractere num\00E9rico.</li>'),
unistr('    <li>\D83D\DD21 Ao menos um caractere min\00FAsculo.</li>'),
unistr('    <li>\D83D\DD20 Ao menos um caractere mai\00FAsculo.</li>'),
unistr('    <li>\D83D\DCCF Oito d\00EDgitos ou mais.</li>'),
'  </ul>',
'</div>',
''))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(233832889420132130)
,p_plug_name=>'Campos'
,p_parent_plug_id=>wwv_flow_imp.id(233828439949132086)
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--removeHeader:t-Region--noBorder:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>20
,p_plug_display_point=>'SUB_REGIONS'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(233828250211132084)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(227786001201236128)
,p_button_name=>'BTN_VALIDAR_TOKEN'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--iconLeft:t-Button--hoverIconPush'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'Validar Token'
,p_button_position=>'CREATE'
,p_icon_css_classes=>'fa-send-o'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(233829646045132098)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(233828439949132086)
,p_button_name=>'BTN_SALVAR'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--iconLeft:t-Button--hoverIconPush'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'Salvar'
,p_button_position=>'CREATE'
,p_icon_css_classes=>'fa-save'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(233830680929132108)
,p_branch_name=>'SALVAR'
,p_branch_action=>'f?p=&APP_ID.:9996:&SESSION.::&DEBUG.:::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_when_button_id=>wwv_flow_imp.id(233829646045132098)
,p_branch_sequence=>10
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(227785816516236126)
,p_name=>'P119_HASHCODE'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(227785645925236125)
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(227786294860236131)
,p_name=>'P119_TOKEN'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(227786001201236128)
,p_prompt=>'Token'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(233828544919132087)
,p_name=>'P119_VALIDA_TOKEN'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(227785645925236125)
,p_item_default=>'0'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(233829471644132096)
,p_name=>'P119_SENHA'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(233832889420132130)
,p_prompt=>'Senha'
,p_display_as=>'NATIVE_PASSWORD'
,p_cSize=>30
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'submit_when_enter_pressed', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(233829551167132097)
,p_name=>'P119_CONFIRMA_SENHA'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(233832889420132130)
,p_prompt=>'Confirma Senha'
,p_display_as=>'NATIVE_PASSWORD'
,p_cSize=>30
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'submit_when_enter_pressed', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(233828907927132090)
,p_name=>'AD_EXIBE_ALTERAR_SENHA'
,p_event_sequence=>10
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_imp.id(233828439949132086)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterrefresh'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(233828991781132091)
,p_event_id=>wwv_flow_imp.id(233828907927132090)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(233828439949132086)
,p_client_condition_type=>'EQUALS'
,p_client_condition_element=>'P119_VALIDA_TOKEN'
,p_client_condition_expression=>'1'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(233829986638132101)
,p_event_id=>wwv_flow_imp.id(233828907927132090)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(227786001201236128)
,p_client_condition_type=>'EQUALS'
,p_client_condition_element=>'P119_VALIDA_TOKEN'
,p_client_condition_expression=>'1'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(233829048698132092)
,p_name=>'AD_DESABILITA_ALTERAR_SENHA'
,p_event_sequence=>20
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_imp.id(233828439949132086)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterrefresh'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(233829184782132093)
,p_event_id=>wwv_flow_imp.id(233829048698132092)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(233828439949132086)
,p_client_condition_type=>'EQUALS'
,p_client_condition_element=>'P119_VALIDA_TOKEN'
,p_client_condition_expression=>'0'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(233830039835132102)
,p_event_id=>wwv_flow_imp.id(233829048698132092)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(227786001201236128)
,p_client_condition_type=>'EQUALS'
,p_client_condition_element=>'P119_VALIDA_TOKEN'
,p_client_condition_expression=>'0'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(233830220600132103)
,p_name=>'AD_LIMPA_TOKEN'
,p_event_sequence=>30
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'ready'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(233830311060132104)
,p_event_id=>wwv_flow_imp.id(233830220600132103)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_EXECUTE_PLSQL_CODE'
,p_attribute_01=>':P119_VALIDA_TOKEN := 0;'
,p_attribute_05=>'PLSQL'
,p_wait_for_result=>'Y'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(233828366154132085)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'VALIDAR_TOKEN'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    V_TOKEN NUMBER;',
'    V_DATA_CRIACAO TIMESTAMP;',
'    V_HORA_ATUAL TIMESTAMP;',
'BEGIN',
'',
'    V_HORA_ATUAL := (SYSTIMESTAMP - INTERVAL ''3'' HOUR);',
'',
'    SELECT ',
'        TOKEN,',
'        TO_CHAR(DATA_CRIACAO + INTERVAL ''30'' MINUTE, ''DD/MM/YYYY HH24:MI:SS'')',
'    INTO V_TOKEN, V_DATA_CRIACAO',
'    FROM RMS_TOKEN_SENHA',
'    WHERE ID_CLIENTE_BENEFICIARIO = :P119_HASHCODE',
'    AND UTILIZADO = 0;',
'',
'    IF (V_HORA_ATUAL <= V_DATA_CRIACAO) THEN',
'        ',
'        IF(V_TOKEN = :P119_TOKEN) THEN',
'            :P119_VALIDA_TOKEN := 1;',
'            ',
'            UPDATE RMS_TOKEN_SENHA',
'            SET UTILIZADO = 1',
'            WHERE ID_CLIENTE_BENEFICIARIO = :P119_HASHCODE;',
'            COMMIT;',
'        ',
'        ELSE',
'            ',
'            :P119_VALIDA_TOKEN := 0;',
'            ',
'            apex_error.add_error (',
unistr('            p_message          => ''O Token informado \00E9 invalido, verifique o Token e tente novamente.'','),
'            p_display_location => apex_error.c_inline_in_notification );',
'',
'        END IF;',
'',
'    ELSE',
'',
'        UPDATE RMS_TOKEN_SENHA',
'        SET UTILIZADO = 1',
'        WHERE ID_CLIENTE_BENEFICIARIO = :P119_HASHCODE;',
'        COMMIT;',
'        ',
'        apex_error.add_error (',
unistr('        p_message          => ''O Token informado est\00E1 expirado.'','),
'        p_display_location => apex_error.c_inline_in_notification );',
'',
'    END IF;',
'',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(233828250211132084)
,p_internal_uid=>114695932951089902
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(233830415604132105)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'SALVAR'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'',
'    V_CPF VARCHAR2(15 CHAR);',
'    V_ID_BENEFICIARIO NUMBER;',
'    V_RETORNO NUMBER;',
'    V_MENSAGEM VARCHAR2(500);',
'',
'    V_VALIDA_SENHA BOOLEAN := FNC_PORTAL_VALIDA_SENHA(:P119_SENHA);',
'',
'BEGIN',
'',
'    SELECT ',
'        CPF,',
'        ID_CLIENTE_BENEFICIARIO',
'    INTO V_CPF, V_ID_BENEFICIARIO',
'    FROM RMS_TOKEN_SENHA',
'    WHERE ID_CLIENTE_BENEFICIARIO = :P119_HASHCODE',
'    AND UTILIZADO = 1 AND TOKEN = :P119_TOKEN;',
'',
'    IF(:P119_SENHA != :P119_CONFIRMA_SENHA ) THEN',
'        apex_error.add_error (',
unistr('                p_message          => ''As senhas est\00E3o diferentes, favor verificar.'','),
'                p_display_location => apex_error.c_inline_in_notification );',
'    ELSE',
'',
'        IF V_VALIDA_SENHA THEN',
'            ',
'            PKG_AUTENTICACAO_PORTAL.PRC_ALTERA_SENHA(P_CPF                 => :P9996_USUARIO,',
'                                                 P_NOVA_SENHA          => :P119_SENHA,',
'                                                 P_CONFIRMA_NOVA_SENHA => :P119_CONFIRMA_SENHA,',
'                                                 P_ID_BENEFICIARIO     => V_ID_BENEFICIARIO,',
'                                                 PO_RETORNO            => V_RETORNO,',
'                                                 PO_MENSAGEM           => V_MENSAGEM);',
'            COMMIT;',
'',
'            DELETE RMS_TOKEN_SENHA',
'            WHERE CPF = V_CPF',
'            AND TOKEN = :P119_TOKEN;',
'            ',
'        ELSE',
'            apex_error.add_error (',
unistr('                p_message          => ''A senha informada n\00E3o atende aos requisitos de seguran\00E7a. '' ||'),
unistr('                    ''Certifique-se de incluir letras mai\00FAsculas, min\00FAsculas, n\00FAmeros e ter pelo '' ||'),
unistr('                    '' menos 8 caracteres, sem espa\00E7os, pontos ou tra\00E7os.'','),
'                p_display_location => apex_error.c_inline_in_notification );',
'        END IF;',
'',
'        ',
'        ',
'    END IF;',
'    ',
'    IF(V_RETORNO != 1) THEN',
'        apex_error.add_error (',
'                p_message          => V_RETORNO || '' - '' || V_MENSAGEM,',
'                p_display_location => apex_error.c_inline_in_notification );',
'    END IF;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(233829646045132098)
,p_process_success_message=>'Senha alterada com sucesso.'
,p_internal_uid=>114697982401089922
);
wwv_flow_imp.component_end;
end;
/
