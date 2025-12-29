prompt --application/pages/page_00100
begin
--   Manifest
--     PAGE: 00100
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
 p_id=>100
,p_name=>unistr('RMS-PORTAL-BENE-Solicitar or\00E7amento- Passo 2')
,p_alias=>unistr('RMS-PORTAL-BENE-SOLICITAR-OR\00C7AMENTO-PASSO-2')
,p_page_mode=>'MODAL'
,p_step_title=>unistr('Solicitar Or\00E7amento')
,p_autocomplete_on_off=>'OFF'
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'.checkbox_group input:checked + label:before, .radio_group input:checked + label:before {',
'    background-color: #ec0000;',
'}'))
,p_step_template=>wwv_flow_imp.id(401043125721715713)
,p_page_template_options=>'#DEFAULT#'
,p_dialog_height=>'400'
,p_page_component_map=>'16'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(431487694808794582)
,p_plug_name=>'Wizard Progress'
,p_region_template_options=>'#DEFAULT#:margin-bottom-md'
,p_component_template_options=>'t-WizardSteps--displayLabels'
,p_plug_template=>wwv_flow_imp.id(401048254937715723)
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_location=>null
,p_list_id=>wwv_flow_imp.id(161049718751454017)
,p_plug_source_type=>'NATIVE_LIST'
,p_list_template_id=>wwv_flow_imp.id(401135012686715776)
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(431487787841794582)
,p_plug_name=>unistr('Solicitar Or\00E7amento - Passo 2 ')
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(401048254937715723)
,p_plug_display_sequence=>10
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'TEXT',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(431487934601794582)
,p_plug_name=>'Buttons'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(401049327609715723)
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_03'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'TEXT',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(503697074656762008)
,p_plug_name=>unistr('Or\00E7amento')
,p_region_name=>'SelecionePaciente'
,p_region_template_options=>'#DEFAULT#:t-Region--stacked:t-Region--scrollBody:margin-left-lg:margin-right-lg'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>20
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(160982840266343843)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(431487934601794582)
,p_button_name=>'NEXT'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--danger:t-Button--iconRight:t-Button--hoverIconPush'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>unistr('Pr\00F3ximo')
,p_button_position=>'NEXT'
,p_button_alignment=>'RIGHT'
,p_icon_css_classes=>'fa-arrow-right'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(160982470511343843)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(431487934601794582)
,p_button_name=>'PREVIOUS'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--danger:t-Button--simple:t-Button--iconLeft:t-Button--hoverIconPush'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'Voltar'
,p_button_position=>'PREVIOUS'
,p_button_alignment=>'RIGHT'
,p_button_execute_validations=>'N'
,p_icon_css_classes=>'fa-arrow-left'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(160988471459343850)
,p_branch_name=>'Go To Page 101'
,p_branch_action=>'f?p=&APP_ID.:101:&SESSION.::&DEBUG.:101:P101_ID_BENEFICIARIO:&P100_ID_BENEFICIARIO.&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_when_button_id=>wwv_flow_imp.id(160982840266343843)
,p_branch_sequence=>20
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(160988056324343849)
,p_branch_name=>'Go To Page 99'
,p_branch_action=>'f?p=&APP_ID.:99:&SESSION.::&DEBUG.::P99_ID_BENEFICIARIO,P99_TIPO_SOLICITACAO:&P100_ID_BENEFICIARIO.,&P100_TIPO_SOLICITACAO.&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'BEFORE_VALIDATION'
,p_branch_type=>'REDIRECT_URL'
,p_branch_when_button_id=>wwv_flow_imp.id(160982470511343843)
,p_branch_sequence=>10
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(262074122133377722)
,p_name=>'P100_TIPO_SOLICITACAO'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(431487787841794582)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(431490053110794585)
,p_name=>'P100_ID_BENEFICIARIO'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(431487787841794582)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(431535327005245151)
,p_name=>'P100_SINTOMAS'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(503697074656762008)
,p_prompt=>unistr('Quais s\00E3o seus sintomas?')
,p_display_as=>'NATIVE_CHECKBOX'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT INITCAP(NOME),',
'       ID',
'  FROM BNF_SINTOMA',
' WHERE STATUS = ''A''',
'ORDER BY id;'))
,p_field_template=>wwv_flow_imp.id(401136930686715780)
,p_item_template_options=>'#DEFAULT#:t-Form-fieldContainer--stretchInputs'
,p_lov_display_extra=>'YES'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_of_columns', '6')).to_clob
,p_multi_value_type=>'SEPARATED'
,p_multi_value_separator=>':'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(431572650878363567)
,p_name=>'P100_OUTROS_SINTOMAS'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(503697074656762008)
,p_prompt=>unistr('Possui algum sintoma que n\00E3o foi citado? Caso tenha, preencha abaixo')
,p_placeholder=>'Preencha aqui.'
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>30
,p_cHeight=>3
,p_field_template=>wwv_flow_imp.id(401136623207715780)
,p_item_template_options=>'#DEFAULT#:t-Form-fieldContainer--stretchInputs'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(160983945170343845)
,p_validation_name=>'VLD_SINTOMAS'
,p_validation_sequence=>10
,p_validation=>wwv_flow_string.join(wwv_flow_t_varchar2(
'IF (:P100_SINTOMAS IS NULL OR :P100_SINTOMAS = ''22'') AND :P100_OUTROS_SINTOMAS IS NULL THEN',
' RETURN FALSE;',
'END IF;'))
,p_validation2=>'PLSQL'
,p_validation_type=>'FUNC_BODY_RETURNING_BOOLEAN'
,p_error_message=>unistr('Obrigat\00F3rio selecionar ou informar algum sintoma')
,p_when_button_pressed=>wwv_flow_imp.id(160982840266343843)
,p_associated_item=>wwv_flow_imp.id(431572650878363567)
,p_error_display_location=>'INLINE_WITH_FIELD'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(160986632629343847)
,p_name=>'AD_OUTROS'
,p_event_sequence=>20
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P100_SINTOMAS'
,p_condition_element=>'P100_SINTOMAS'
,p_triggering_condition_type=>'IN_LIST'
,p_triggering_expression=>'22'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(160987549276343849)
,p_event_id=>wwv_flow_imp.id(160986632629343847)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P100_OUTROS_SINTOMAS'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(160987112104343847)
,p_event_id=>wwv_flow_imp.id(160986632629343847)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P100_OUTROS_SINTOMAS'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(160985172915343846)
,p_name=>'AD_SEM_SINTOMAS'
,p_event_sequence=>30
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P100_SINTOMAS'
,p_condition_element=>'P100_SINTOMAS'
,p_triggering_condition_type=>'IN_LIST'
,p_triggering_expression=>'999'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(160985718963343846)
,p_event_id=>wwv_flow_imp.id(160985172915343846)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attribute_01=>wwv_flow_string.join(wwv_flow_t_varchar2(
'apex.item("P100_SINTOMAS").enable();',
'$("#P100_OUTROS_SINTOMAS").show();'))
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(160986147878343846)
,p_event_id=>wwv_flow_imp.id(160985172915343846)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attribute_01=>wwv_flow_string.join(wwv_flow_t_varchar2(
'$(''#P100_SINTOMAS_0'').prop(''checked'', false);',
'$(''#P100_SINTOMAS_1'').prop(''checked'', false);',
'$(''#P100_SINTOMAS_2'').prop(''checked'', false);',
'$(''#P100_SINTOMAS_3'').prop(''checked'', false);',
'$(''#P100_SINTOMAS_4'').prop(''checked'', false);',
'$(''#P100_SINTOMAS_5'').prop(''checked'', false);',
'$(''#P100_SINTOMAS_6'').prop(''checked'', false);',
'$(''#P100_SINTOMAS_7'').prop(''checked'', false);',
'$(''#P100_SINTOMAS_8'').prop(''checked'', false);',
'$(''#P100_SINTOMAS_9'').prop(''checked'', false);',
'$(''#P100_SINTOMAS_10'').prop(''checked'', false);',
'$(''#P100_SINTOMAS_11'').prop(''checked'', false);',
'$(''#P100_SINTOMAS_12'').prop(''checked'', false);',
'$(''#P100_SINTOMAS_13'').prop(''checked'', false);',
'$(''#P100_OUTROS_SINTOMAS'').hide();',
'$(''#P100_OUTROS_SINTOMAS_LABEL'').hide(); ',
'$('':checkbox:not(:checked)'').prop(''disabled'', true);'))
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(160984271129343845)
,p_name=>'AD_SEM_SINTOMAS_COMPLEMENTO'
,p_event_sequence=>40
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexbeforepagesubmit'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(160984809726343845)
,p_event_id=>wwv_flow_imp.id(160984271129343845)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attribute_01=>'apex.item("P100_SINTOMAS").enable();'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(218183705615490026)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'SALVA_SINTOMAS'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'insert into CRM_AGENDAMENTO_TELECONSULTA',
'      (id_sintoma, outros_sintomas,id_cliente_beneficiario, data_criacao, usuario_criacao)',
'values(:P100_SINTOMAS,:P100_OUTROS_SINTOMAS, :P100_ID_BENEFICIARIO, sysdate, :GLOBAL_APP_USER);'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(160982840266343843)
,p_internal_uid=>99051272412447843
);
wwv_flow_imp.component_end;
end;
/
