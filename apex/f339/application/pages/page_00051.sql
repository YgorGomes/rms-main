prompt --application/pages/page_00051
begin
--   Manifest
--     PAGE: 00051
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
 p_id=>51
,p_name=>'RMS-PORTAL-BENE-FORMULARIO PLANO'
,p_alias=>'PNB-PORTAL-BENE-FORMULARIO-PLANO'
,p_page_mode=>'MODAL'
,p_step_title=>unistr('Informa\00E7\00F5es do Produto')
,p_warn_on_unsaved_changes=>'N'
,p_autocomplete_on_off=>'OFF'
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'.t-Form-fieldContainer--floatingLabel .apex-item-select, .t-Form-fieldContainer--floatingLabel .apex-item-text, .t-Form-fieldContainer--floatingLabel .apex-item-textarea {',
'    min-height: 4.8rem;',
'    padding: 2.2rem .8rem .6rem;',
'    line-height: 1.8rem;',
'    flex-grow: 1;',
'    color: #202020;',
'    background-color: #ffffff;',
'    border-color: #dfdfdf;',
'    border-style: dashed;',
'}'))
,p_step_template=>wwv_flow_imp.id(251255879017003865)
,p_page_template_options=>'#DEFAULT#'
,p_dialog_height=>'800'
,p_dialog_width=>'1200'
,p_page_comment=>wwv_flow_string.join(wwv_flow_t_varchar2(
'#btnVoltarMenu{',
'    width: 160px;',
'}',
'',
'.t-Form-fieldContainer--floatingLabel.apex-item-wrapper--baseline .t-Form-label, .t-Form-fieldContainer--floatingLabel.apex-item-wrapper--checkbox .t-Form-label, .t-Form-fieldContainer--floatingLabel.apex-item-wrapper--color-picker .t-Form-label, .t-'
||'Form-fieldContainer--floatingLabel.apex-item-wrapper--display-only .t-Form-label, .t-Form-fieldContainer--floatingLabel.apex-item-wrapper--file .t-Form-label, .t-Form-fieldContainer--floatingLabel.apex-item-wrapper--markdown-editor .t-Form-label, .t-'
||'Form-fieldContainer--floatingLabel.apex-item-wrapper--mdeditor .t-Form-label, .t-Form-fieldContainer--floatingLabel.apex-item-wrapper--pct-graph .t-Form-label, .t-Form-fieldContainer--floatingLabel.apex-item-wrapper--radiogroup .t-Form-label, .t-Form'
||'-fieldContainer--floatingLabel.apex-item-wrapper--rich-text-editor .t-Form-label, .t-Form-fieldContainer--floatingLabel.apex-item-wrapper--shuttle .t-Form-label, .t-Form-fieldContainer--floatingLabel.apex-item-wrapper--star-rating .t-Form-label, .t-F'
||'orm-fieldContainer--floatingLabel.apex-item-wrapper--yes-no .t-Form-label, .t-Form-fieldContainer--floatingLabel.is-active .t-Form-label, .t-Form-fieldContainer--floatingLabel.js-show-label .t-Form-label {',
'    line-height: 2rem;',
'    font-size: 15px;',
'    padding-top: .4rem;',
'    font-weight: 600;',
'}',
'',
'.t-Form-fieldContainer--floatingLabel .t-Form-label {',
'    color: #3f3f40;',
'}',
'',
'.t-Form-fieldContainer--floatingLabel .t-Form-inputContainer .apex-item-display-only {',
'    color: #3f3f40;',
'    border: none;',
'}',
'',
''))
,p_page_component_map=>'17'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(271884554969785998)
,p_plug_name=>'Buttons'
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
 p_id=>wwv_flow_imp.id(507425286278319652)
,p_plug_name=>'Meu Produto'
,p_region_name=>'RegionDadosPessoais'
,p_region_template_options=>'#DEFAULT#:t-Region--stacked:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>20
,p_plug_query_num_rows=>15
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(219705028506067387)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(271884554969785998)
,p_button_name=>'CANCEL'
,p_button_static_id=>'btnVoltarMenu'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--danger:t-Button--simple:t-Button--iconLeft:t-Button--hoverIconPush'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>' Voltar'
,p_button_position=>'BELOW_BOX'
,p_button_alignment=>'LEFT'
,p_icon_css_classes=>'fa-arrow-left'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(219720604047067419)
,p_branch_name=>'BTN_VOLTAR'
,p_branch_action=>'f?p=&APP_ID.:6:&SESSION.::&DEBUG.:RP::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_when_button_id=>wwv_flow_imp.id(219705028506067387)
,p_branch_sequence=>50
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(219637547089972131)
,p_name=>'P51_CLIENTE'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(507425286278319652)
,p_prompt=>'Cliente'
,p_source=>'GLOBAL_NOME_CLIENTE'
,p_source_type=>'ITEM'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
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
 p_id=>wwv_flow_imp.id(219637715201972132)
,p_name=>'P51_DESCRICAO_PLANO'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(507425286278319652)
,p_prompt=>unistr('Descri\00E7\00E3o')
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>30
,p_cHeight=>5
,p_tag_attributes=>'readonly'
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_template_options=>'#DEFAULT#'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'N',
  'trim_spaces', 'BOTH')).to_clob
,p_item_comment=>'onkeypress="validacaoEmail(f1.email)"'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(219709555885067397)
,p_name=>'P51_NOME_PLANO'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(507425286278319652)
,p_prompt=>'Nome Plano'
,p_source=>'GLOBAL_NOME_PLANO'
,p_source_type=>'ITEM'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_colspan=>6
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_template_options=>'#DEFAULT#'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
,p_item_comment=>'onkeypress="validacaoEmail(f1.email)"'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(219709939631067398)
,p_name=>'P51_DATA_ADESAO'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(507425286278319652)
,p_prompt=>unistr('Data de Ades\00E3o')
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_template_options=>'#DEFAULT#'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
,p_item_comment=>'onkeypress="validacaoEmail(f1.email)"'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(219710416181067398)
,p_name=>'P51_TIPO_BENEFICIARIO'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(507425286278319652)
,p_prompt=>unistr('Tipo do Benefici\00E1rio')
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_template_options=>'#DEFAULT#'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
,p_item_comment=>'onkeypress="validacaoEmail(f1.email)"'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(219718321351067416)
,p_name=>'AD_ALTERA_CEP'
,p_event_sequence=>10
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P51_CEP'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(219718823876067417)
,p_event_id=>wwv_flow_imp.id(219718321351067416)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_CLEAR'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P51_COMPLEMENTO,P51_NUMERO'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(219719264353067417)
,p_event_id=>wwv_flow_imp.id(219718321351067416)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_SET_VALUE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P51_ENDERECO,P51_NUMERO,P51_COMPLEMENTO,P51_BAIRRO,P51_CIDADE,P51_IBGE_UF,P51_ESTADO'
,p_attribute_01=>'STATIC_ASSIGNMENT'
,p_attribute_09=>'N'
,p_wait_for_result=>'Y'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(220678769759384664)
,p_process_sequence=>10
,p_process_point=>'AFTER_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'PRC_CARREGA_DADOS'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
' SELECT BENEFICIARIO_TIPO,',
'        DATA_ADESAO,',
'        DESCRICAO_PLANO',
'   INTO :P51_TIPO_BENEFICIARIO,',
'        :P51_DATA_ADESAO,',
'        :P51_DESCRICAO_PLANO',
'   FROM VW_BENEFICIARIO_PORTAL',
'  WHERE ID = :GLOBAL_ID_CLIENTE_BENEFICIARIO;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>101546336556342481
);
wwv_flow_imp.component_end;
end;
/
