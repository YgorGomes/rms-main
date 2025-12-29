prompt --application/pages/page_00022
begin
--   Manifest
--     PAGE: 00022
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
 p_id=>22
,p_name=>'RMS-PORTAL-BENE-Telemedicina-Passo 2'
,p_alias=>'RMS-PORTAL-BENE-TELEMEDICINA-PASSO-2'
,p_page_mode=>'MODAL'
,p_step_title=>unistr('Consult\00F3rio Digital')
,p_autocomplete_on_off=>'OFF'
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'.checkbox_group input:checked + label:before, .radio_group input:checked + label:before {',
'    background-color: #ec0000;',
'}',
'',
'.margin-top-lg {',
'     margin-top: 0px!important;',
'}'))
,p_step_template=>wwv_flow_imp.id(401043125721715713)
,p_page_template_options=>'#DEFAULT#'
,p_dialog_height=>'400'
,p_page_component_map=>'17'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(586154692083012581)
,p_plug_name=>'Wizard Progress'
,p_region_template_options=>'#DEFAULT#:margin-bottom-md'
,p_component_template_options=>'t-WizardSteps--displayLabels'
,p_plug_template=>wwv_flow_imp.id(401048254937715723)
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_list_id=>wwv_flow_imp.id(389522727202409954)
,p_plug_source_type=>'NATIVE_LIST'
,p_list_template_id=>wwv_flow_imp.id(401135012686715776)
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(586154798114012581)
,p_plug_name=>'Passo 3'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(401048254937715723)
,p_plug_display_sequence=>10
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'TEXT',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(586154882054012581)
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
 p_id=>wwv_flow_imp.id(624219783802410682)
,p_plug_name=>unistr('Informa\00E7\00F5es complementares')
,p_region_template_options=>'#DEFAULT#:t-Region--stacked:t-Region--scrollBody:margin-left-lg:margin-right-lg'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>20
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(200169147569735623)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(586154882054012581)
,p_button_name=>'PREVIOUS'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--danger:t-Button--simple:t-Button--iconLeft:t-Button--hoverIconPush'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'Voltar'
,p_button_position=>'BOTTOM'
,p_button_alignment=>'LEFT'
,p_button_execute_validations=>'N'
,p_icon_css_classes=>'fa-arrow-left'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(200169616400735623)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(586154882054012581)
,p_button_name=>'NEXT'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--danger:t-Button--iconRight:t-Button--hoverIconPush'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>unistr('Pr\00F3ximo')
,p_button_position=>'BOTTOM'
,p_button_alignment=>'RIGHT'
,p_icon_css_classes=>'fa-arrow-right'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(200177958235735632)
,p_branch_name=>'Go To Page 23'
,p_branch_action=>'f?p=&APP_ID.:23:&SESSION.::&DEBUG.:23:P23_ID_BENEFICIARIO,P23_TIPO_SERVICO:&P22_ID_BENEFICIARIO.,&P22_TIPO_SERVICO.&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_when_button_id=>wwv_flow_imp.id(200169616400735623)
,p_branch_sequence=>20
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(200177558493735631)
,p_branch_name=>'Go To Page 20'
,p_branch_action=>'f?p=&APP_ID.:20:&SESSION.::&DEBUG.::P20_ID_BENEFICIARIO,P20_TIPO_SERVICO:&P22_ID_BENEFICIARIO.,&P22_TIPO_SERVICO.&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'BEFORE_VALIDATION'
,p_branch_type=>'REDIRECT_URL'
,p_branch_when_button_id=>wwv_flow_imp.id(200169147569735623)
,p_branch_sequence=>10
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(231767815407476892)
,p_name=>'P22_TIPO_SERVICO'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(586154798114012581)
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(586158210043012585)
,p_name=>'P22_ID_BENEFICIARIO'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(586154798114012581)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(586217415133374562)
,p_name=>'P22_TIPO_AGENDAMENTO'
,p_item_sequence=>220
,p_item_plug_id=>wwv_flow_imp.id(624219783802410682)
,p_use_cache_before_default=>'NO'
,p_item_default=>'EN'
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(586221839630374565)
,p_name=>'P22_ID_SINTOMA'
,p_item_sequence=>140
,p_item_plug_id=>wwv_flow_imp.id(624219783802410682)
,p_prompt=>'Quais seus sintomas?'
,p_display_as=>'NATIVE_CHECKBOX'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT INITCAP(NOME),',
'       ID',
'  FROM BNF_SINTOMA',
' WHERE STATUS = ''A''',
'ORDER BY ID'))
,p_field_template=>wwv_flow_imp.id(401136930686715780)
,p_item_template_options=>'#DEFAULT#:t-Form-fieldContainer--stretchInputs:margin-top-lg'
,p_lov_display_extra=>'NO'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_of_columns', '6')).to_clob
,p_multi_value_type=>'SEPARATED'
,p_multi_value_separator=>':'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(586222253855374565)
,p_name=>'P22_OUTROS_SINTOMAS'
,p_item_sequence=>150
,p_item_plug_id=>wwv_flow_imp.id(624219783802410682)
,p_prompt=>'Outros Sintomas?'
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>115
,p_cMaxlength=>4000
,p_cHeight=>4
,p_field_template=>wwv_flow_imp.id(401136623207715780)
,p_item_template_options=>'#DEFAULT#:t-Form-fieldContainer--stretchInputs:margin-top-md'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(586223382485374566)
,p_name=>'P22_DATA_CRIACAO'
,p_item_sequence=>180
,p_item_plug_id=>wwv_flow_imp.id(624219783802410682)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(586223836092374566)
,p_name=>'P22_USUARIO_CRIACAO'
,p_item_sequence=>190
,p_item_plug_id=>wwv_flow_imp.id(624219783802410682)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(586224224265374566)
,p_name=>'P22_ID_AGENDAMENTO_VIDEO'
,p_item_sequence=>200
,p_item_plug_id=>wwv_flow_imp.id(624219783802410682)
,p_use_cache_before_default=>'NO'
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(200173556120735627)
,p_validation_name=>'VLD-P22_ID_SINTOMA'
,p_validation_sequence=>10
,p_validation=>wwv_flow_string.join(wwv_flow_t_varchar2(
'IF :P22_ID_SINTOMA IS NULL AND :P22_OUTROS_SINTOMAS IS NULL THEN',
' RETURN FALSE;',
'END IF;'))
,p_validation2=>'PLSQL'
,p_validation_type=>'FUNC_BODY_RETURNING_BOOLEAN'
,p_error_message=>unistr('Obrigat\00F3rio selecionar ou informar algum sintoma')
,p_always_execute=>'Y'
,p_when_button_pressed=>wwv_flow_imp.id(200169616400735623)
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(200173924476735628)
,p_name=>'AD_OUTROS'
,p_event_sequence=>10
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P22_ID_SINTOMA'
,p_condition_element=>'P22_ID_SINTOMA'
,p_triggering_condition_type=>'IN_LIST'
,p_triggering_expression=>'22'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(200174341794735628)
,p_event_id=>wwv_flow_imp.id(200173924476735628)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P22_OUTROS_SINTOMAS'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(200174856170735629)
,p_event_id=>wwv_flow_imp.id(200173924476735628)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P22_OUTROS_SINTOMAS'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(200175163094735629)
,p_name=>'AD_SEM_SINTOMAS'
,p_event_sequence=>20
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P22_ID_SINTOMA'
,p_condition_element=>'P22_ID_SINTOMA'
,p_triggering_condition_type=>'IN_LIST'
,p_triggering_expression=>'999'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(200175710578735629)
,p_event_id=>wwv_flow_imp.id(200175163094735629)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attribute_01=>wwv_flow_string.join(wwv_flow_t_varchar2(
'$(''#P22_ID_SINTOMA_0'').prop(''checked'', false);',
'$(''#P22_ID_SINTOMA_1'').prop(''checked'', false);',
'$(''#P22_ID_SINTOMA_2'').prop(''checked'', false);',
'$(''#P22_ID_SINTOMA_3'').prop(''checked'', false);',
'$(''#P22_ID_SINTOMA_4'').prop(''checked'', false);',
'$(''#P22_ID_SINTOMA_5'').prop(''checked'', false);',
'$(''#P22_ID_SINTOMA_6'').prop(''checked'', false);',
'$(''#P22_ID_SINTOMA_7'').prop(''checked'', false);',
'$(''#P22_ID_SINTOMA_8'').prop(''checked'', false);',
'$(''#P22_ID_SINTOMA_9'').prop(''checked'', false);',
'$(''#P22_ID_SINTOMA_10'').prop(''checked'', false);',
'$(''#P22_ID_SINTOMA_11'').prop(''checked'', false);',
'$(''#P22_ID_SINTOMA_12'').prop(''checked'', false);',
'$(''#P22_ID_SINTOMA_13'').prop(''checked'', false);',
'',
'$('':checkbox:not(:checked)'').prop(''disabled'', true);'))
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(200176227257735630)
,p_event_id=>wwv_flow_imp.id(200175163094735629)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attribute_01=>'apex.item("P22_ID_SINTOMA").enable();'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(200176607681735631)
,p_name=>'AD_SEM_SINTOMAS_COMPLEMENTO'
,p_event_sequence=>30
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexbeforepagesubmit'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(200177132903735631)
,p_event_id=>wwv_flow_imp.id(200176607681735631)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attribute_01=>'apex.item("P22_ID_SINTOMA").enable();'
);
wwv_flow_imp.component_end;
end;
/
