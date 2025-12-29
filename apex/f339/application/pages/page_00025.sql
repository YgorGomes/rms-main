prompt --application/pages/page_00025
begin
--   Manifest
--     PAGE: 00025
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
 p_id=>25
,p_name=>'RMS-PORTAL-BENE-Solicitar agendamento- Passo 2 '
,p_alias=>'SOLICITAR-AGENDAMENTO-PASSO-2'
,p_page_mode=>'MODAL'
,p_step_title=>'&P24_TITULO_PAGINA.'
,p_autocomplete_on_off=>'OFF'
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'.checkbox_group input:checked + label:before, .radio_group input:checked + label:before {',
'    background-color: #ec0000;',
'}'))
,p_step_template=>wwv_flow_imp.id(401043125721715713)
,p_page_template_options=>'#DEFAULT#'
,p_dialog_height=>'400'
,p_page_component_map=>'17'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(389640230261492926)
,p_plug_name=>'Wizard Progress'
,p_region_template_options=>'#DEFAULT#:margin-bottom-md'
,p_component_template_options=>'t-WizardSteps--displayLabels'
,p_plug_template=>wwv_flow_imp.id(401048254937715723)
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_list_id=>wwv_flow_imp.id(389635027779492893)
,p_plug_source_type=>'NATIVE_LIST'
,p_list_template_id=>wwv_flow_imp.id(401135012686715776)
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(389640323294492926)
,p_plug_name=>'Solicitar agendamento- Passo 2 '
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(401048254937715723)
,p_plug_display_sequence=>10
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'TEXT',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(389640470054492926)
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
 p_id=>wwv_flow_imp.id(461849610109460352)
,p_plug_name=>'Agendamento'
,p_region_name=>'SelecionePaciente'
,p_region_template_options=>'#DEFAULT#:t-Region--stacked:t-Region--scrollBody:margin-left-lg:margin-right-lg'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>20
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(389642610270492927)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(389640470054492926)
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
 p_id=>wwv_flow_imp.id(389642558641492927)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(389640470054492926)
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
 p_id=>wwv_flow_imp.id(389644976543492929)
,p_branch_name=>'Go To Page 26'
,p_branch_action=>'f?p=&APP_ID.:26:&SESSION.::&DEBUG.:26:P26_ID_BENEFICIARIO:&P25_ID_BENEFICIARIO.&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_when_button_id=>wwv_flow_imp.id(389642610270492927)
,p_branch_sequence=>20
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(389644280073492928)
,p_branch_name=>'Go To Page 24'
,p_branch_action=>'f?p=&APP_ID.:24:&SESSION.::&DEBUG.::P24_ID_BENEFICIARIO,P24_TIPO_SOLICITACAO:&P25_ID_BENEFICIARIO.,&P25_TIPO_SOLICITACAO.&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'BEFORE_VALIDATION'
,p_branch_type=>'REDIRECT_URL'
,p_branch_when_button_id=>wwv_flow_imp.id(389642558641492927)
,p_branch_sequence=>10
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(220226077966076064)
,p_name=>'P25_TIPO_SOLICITACAO'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(389640323294492926)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(389642008943492927)
,p_name=>'P25_ID_BENEFICIARIO'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(389640323294492926)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(389686306935943492)
,p_name=>'P25_SINTOMAS'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(461849610109460352)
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
 p_id=>wwv_flow_imp.id(389723630809061908)
,p_name=>'P25_OUTROS_SINTOMAS'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(461849610109460352)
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
 p_id=>wwv_flow_imp.id(390652617476290623)
,p_validation_name=>'VLD_SINTOMAS'
,p_validation_sequence=>10
,p_validation=>wwv_flow_string.join(wwv_flow_t_varchar2(
'IF (:P25_SINTOMAS IS NULL OR :P25_SINTOMAS = ''22'') AND :P25_OUTROS_SINTOMAS IS NULL THEN',
' RETURN FALSE;',
'END IF;'))
,p_validation2=>'PLSQL'
,p_validation_type=>'FUNC_BODY_RETURNING_BOOLEAN'
,p_error_message=>unistr('Obrigat\00F3rio selecionar ou informar algum sintoma')
,p_when_button_pressed=>wwv_flow_imp.id(389642610270492927)
,p_associated_item=>wwv_flow_imp.id(389723630809061908)
,p_error_display_location=>'INLINE_WITH_FIELD'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(220225632960076060)
,p_name=>'AD_OUTROS'
,p_event_sequence=>20
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P25_SINTOMAS'
,p_condition_element=>'P25_SINTOMAS'
,p_triggering_condition_type=>'IN_LIST'
,p_triggering_expression=>'22'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(220226006692076063)
,p_event_id=>wwv_flow_imp.id(220225632960076060)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P25_OUTROS_SINTOMAS'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(220225742509076061)
,p_event_id=>wwv_flow_imp.id(220225632960076060)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P25_OUTROS_SINTOMAS'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(229841327559610945)
,p_name=>'AD_SEM_SINTOMAS'
,p_event_sequence=>30
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P25_SINTOMAS'
,p_condition_element=>'P25_SINTOMAS'
,p_triggering_condition_type=>'IN_LIST'
,p_triggering_expression=>'999'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(229841557242610948)
,p_event_id=>wwv_flow_imp.id(229841327559610945)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attribute_01=>wwv_flow_string.join(wwv_flow_t_varchar2(
'$(''#P25_SINTOMAS_0'').prop(''checked'', false);',
'$(''#P25_SINTOMAS_1'').prop(''checked'', false);',
'$(''#P25_SINTOMAS_2'').prop(''checked'', false);',
'$(''#P25_SINTOMAS_3'').prop(''checked'', false);',
'$(''#P25_SINTOMAS_4'').prop(''checked'', false);',
'$(''#P25_SINTOMAS_5'').prop(''checked'', false);',
'$(''#P25_SINTOMAS_6'').prop(''checked'', false);',
'$(''#P25_SINTOMAS_7'').prop(''checked'', false);',
'$(''#P25_SINTOMAS_8'').prop(''checked'', false);',
'$(''#P25_SINTOMAS_9'').prop(''checked'', false);',
'$(''#P25_SINTOMAS_10'').prop(''checked'', false);',
'$(''#P25_SINTOMAS_11'').prop(''checked'', false);',
'$(''#P25_SINTOMAS_12'').prop(''checked'', false);',
'$(''#P25_SINTOMAS_13'').prop(''checked'', false);',
'$(''#P25_OUTROS_SINTOMAS'').hide();',
'$(''#P25_OUTROS_SINTOMAS_LABEL'').hide(); ',
'$('':checkbox:not(:checked)'').prop(''disabled'', true);'))
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(229841696220610949)
,p_event_id=>wwv_flow_imp.id(229841327559610945)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attribute_01=>wwv_flow_string.join(wwv_flow_t_varchar2(
'apex.item("P25_SINTOMAS").enable();',
'$("#P25_OUTROS_SINTOMAS").show();'))
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(229842087395610953)
,p_name=>'AD_SEM_SINTOMAS_COMPLEMENTO'
,p_event_sequence=>40
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexbeforepagesubmit'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(229842198264610954)
,p_event_id=>wwv_flow_imp.id(229842087395610953)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attribute_01=>'apex.item("P25_SINTOMAS").enable();'
);
wwv_flow_imp.component_end;
end;
/
