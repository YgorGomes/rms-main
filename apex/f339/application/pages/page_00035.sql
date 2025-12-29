prompt --application/pages/page_00035
begin
--   Manifest
--     PAGE: 00035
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
 p_id=>35
,p_name=>'RMS-ESQUECEU SENHA'
,p_alias=>'PNB-ESQUECEU-SENHA'
,p_page_mode=>'MODAL'
,p_step_title=>'Esqueceu sua Senha'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>wwv_flow_imp.id(401043125721715713)
,p_page_template_options=>'#DEFAULT#'
,p_dialog_height=>'350'
,p_dialog_width=>'600'
,p_page_component_map=>'17'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(364262697516017465)
,p_plug_name=>'Digite seus Dados'
,p_region_template_options=>'#DEFAULT#:t-Region--noUI:t-Region--scrollBody:margin-left-lg:margin-right-lg'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>30
,p_plug_new_grid_row=>false
,p_plug_grid_column_span=>4
,p_plug_display_column=>3
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(369709228354142523)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(364262697516017465)
,p_button_name=>'BTN_ENVIAR_EMAIL'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--primary:t-Button--iconLeft:t-Button--gapTop'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'Enviar Email'
,p_button_position=>'BELOW_BOX'
,p_button_alignment=>'RIGHT'
,p_icon_css_classes=>'fa-send-o'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(364262745345017466)
,p_name=>'P35_CPF'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(364262697516017465)
,p_use_cache_before_default=>'NO'
,p_prompt=>'CPF'
,p_display_as=>'PLUGIN_APEX MASK PLUGIN'
,p_cSize=>30
,p_cHeight=>1
,p_tag_attributes=>'onBlur="cpfCheck(this,''P35_CPF'')"'
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_template_options=>'#DEFAULT#:margin-right-none'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'attribute_01', '999.999.999-99',
  'attribute_02', 'N',
  'attribute_03', 'N',
  'attribute_04', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(364263126978017469)
,p_name=>'P35_EXISTE_EMAIL'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(364262697516017465)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(369709103054142522)
,p_name=>'P35_CELULAR'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(364262697516017465)
,p_use_cache_before_default=>'NO'
,p_prompt=>'Celular'
,p_display_as=>'PLUGIN_APEX MASK PLUGIN'
,p_cSize=>30
,p_cHeight=>1
,p_tag_attributes=>'onBlur="celularCheck(this.value,''P35_CELULAR'')"'
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_template_options=>'#DEFAULT#:margin-right-none'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'attribute_01', '(00) 00000-0000',
  'attribute_02', 'N',
  'attribute_03', 'N',
  'attribute_04', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(369710022659142531)
,p_name=>'P35_DSP_MENSAGEM'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(364262697516017465)
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_tag_attributes=>'style="border: none;     color: red;     text-align: center;     font-weight: 700;     font-size: 15px;"'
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
 p_id=>wwv_flow_imp.id(364262880503017467)
,p_name=>'AD_VALIDA_EMAIL'
,p_event_sequence=>10
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P35_CPF,P35_CELULAR'
,p_triggering_condition_type=>'JAVASCRIPT_EXPRESSION'
,p_triggering_expression=>'$("#P35_CPF").val() != '''' && $("#P35_CELULAR").val() != '''''
,p_bind_type=>'live'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(364263004501017468)
,p_event_id=>wwv_flow_imp.id(364262880503017467)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_SET_VALUE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P35_EXISTE_EMAIL'
,p_attribute_01=>'SQL_STATEMENT'
,p_attribute_03=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT COUNT(1)',
'  FROM RMS_CLIENTE_BENEFICIARIO',
' WHERE CPF     = REPLACE(REPLACE(:P35_CPF,''.''),''-'')',
'   AND CELULAR = REPLACE(REPLACE(REPLACE(REPLACE(:P35_CELULAR,'' ''),''-''),'')''),''('')',
'   AND EMAIL IS NOT NULL'))
,p_attribute_07=>'P35_CPF,P35_CELULAR'
,p_attribute_08=>'Y'
,p_attribute_09=>'N'
,p_wait_for_result=>'Y'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(364263142419017470)
,p_name=>'AD_VERIFICA_EMAIL_ALERT'
,p_event_sequence=>20
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P35_EXISTE_EMAIL'
,p_condition_element=>'P35_EXISTE_EMAIL'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'0'
,p_bind_type=>'live'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(364263257712017471)
,p_event_id=>wwv_flow_imp.id(364263142419017470)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_ALERT'
,p_attribute_01=>unistr('N\00C3O EXISTE EMAIL')
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(369709409441142525)
,p_event_id=>wwv_flow_imp.id(364263142419017470)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'BUTTON'
,p_affected_button_id=>wwv_flow_imp.id(369709228354142523)
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(369709320177142524)
,p_event_id=>wwv_flow_imp.id(364263142419017470)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'BUTTON'
,p_affected_button_id=>wwv_flow_imp.id(369709228354142523)
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(369710400969142535)
,p_event_id=>wwv_flow_imp.id(364263142419017470)
,p_event_result=>'FALSE'
,p_action_sequence=>20
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P35_DSP_MENSAGEM'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(369710086990142532)
,p_event_id=>wwv_flow_imp.id(364263142419017470)
,p_event_result=>'TRUE'
,p_action_sequence=>30
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_SET_VALUE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P35_DSP_MENSAGEM'
,p_attribute_01=>'STATIC_ASSIGNMENT'
,p_attribute_02=>unistr('CPF/Celular n\00E3o encontrados ou n\00E3o possui Email')
,p_attribute_09=>'N'
,p_wait_for_result=>'Y'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(369710261372142534)
,p_event_id=>wwv_flow_imp.id(364263142419017470)
,p_event_result=>'TRUE'
,p_action_sequence=>40
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P35_DSP_MENSAGEM'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(369709511711142526)
,p_name=>'AD_HIDE_BTN_ENVIAR_EMAIL'
,p_event_sequence=>30
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'ready'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(369709627969142527)
,p_event_id=>wwv_flow_imp.id(369709511711142526)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'BUTTON'
,p_affected_button_id=>wwv_flow_imp.id(369709228354142523)
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(369710154486142533)
,p_event_id=>wwv_flow_imp.id(369709511711142526)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P35_DSP_MENSAGEM'
);
wwv_flow_imp.component_end;
end;
/
