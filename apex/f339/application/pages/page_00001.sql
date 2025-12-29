prompt --application/pages/page_00001
begin
--   Manifest
--     PAGE: 00001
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
 p_id=>1
,p_name=>'RMS-PORTAL-BENE-DADOS CADASTRAIS'
,p_page_mode=>'MODAL'
,p_step_title=>unistr('Informa\00E7\00F5es cadastrais')
,p_warn_on_unsaved_changes=>'N'
,p_autocomplete_on_off=>'OFF'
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
,p_page_component_map=>'16'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(219637370971972129)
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
 p_id=>wwv_flow_imp.id(455178102280505783)
,p_plug_name=>'Dados cadastrais'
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
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(454441238631960247)
,p_plug_name=>unistr('Endere\00E7o')
,p_region_name=>'RegionEndereco'
,p_parent_plug_id=>wwv_flow_imp.id(455178102280505783)
,p_region_template_options=>'#DEFAULT#:t-Region--textContent:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>10
,p_plug_display_point=>'SUB_REGIONS'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(569925857345490914)
,p_plug_name=>'Meu produto'
,p_region_name=>'RegionDadosPessoais'
,p_parent_plug_id=>wwv_flow_imp.id(455178102280505783)
,p_region_template_options=>'#DEFAULT#:t-Region--textContent:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>20
,p_plug_new_grid_row=>false
,p_plug_new_grid_column=>false
,p_plug_display_point=>'SUB_REGIONS'
,p_plug_query_num_rows=>15
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(405416603859156108)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(219637370971972129)
,p_button_name=>'CANCEL'
,p_button_static_id=>'btnVoltarMenu'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--mobileHideLabel:t-Button--danger:t-Button--simple:t-Button--iconLeft:t-Button--hoverIconPush'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'Voltar'
,p_button_position=>'BELOW_BOX'
,p_button_alignment=>'LEFT'
,p_icon_css_classes=>'fa-arrow-left'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(405417043887156108)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(219637370971972129)
,p_button_name=>'SAVE'
,p_button_action=>'REDIRECT_URL'
,p_button_template_options=>'#DEFAULT#:t-Button--iconLeft:t-Button--hoverIconPush'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>unistr('Salvar Altera\00E7\00F5es')
,p_button_position=>'BELOW_BOX'
,p_button_alignment=>'RIGHT'
,p_button_redirect_url=>'javascript:saveButton(''SAVE'');'
,p_icon_css_classes=>'fa-check'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(162753496704698203)
,p_button_sequence=>80
,p_button_plug_id=>wwv_flow_imp.id(569925857345490914)
,p_button_name=>'condicoes'
,p_button_action=>'REDIRECT_URL'
,p_button_template_options=>'#DEFAULT#:t-Button--large:t-Button--link:t-Button--gapTop'
,p_button_template_id=>wwv_flow_imp.id(401137767114715783)
,p_button_is_hot=>'Y'
,p_button_image_alt=>unistr('Condi\00E7\00F5es Gerais')
,p_button_redirect_url=>'javascript:window.open(''&P1_LINK_CONDICOES_GERAIS.'', ''_blank'');'
,p_button_condition=>'P1_LINK_CONDICOES_GERAIS'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_button_cattributes=>'_blank'
,p_grid_new_row=>'N'
,p_grid_new_column=>'Y'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(164716416049542786)
,p_button_sequence=>110
,p_button_plug_id=>wwv_flow_imp.id(569925857345490914)
,p_button_name=>'CANCELAR_PLANO'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--iconRight'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'Cancelar Plano'
,p_button_position=>'CREATE'
,p_button_redirect_url=>'f?p=&APP_ID.:123:&SESSION.::&DEBUG.:::'
,p_button_condition=>'P1_CLIENTES_CHECKOUT'
,p_button_condition2=>'1'
,p_button_condition_type=>'VAL_OF_ITEM_IN_COND_EQ_COND2'
,p_icon_css_classes=>'fa-remove'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(405426517942156117)
,p_branch_name=>'BTN_SALVAR'
,p_branch_action=>'f?p=&APP_ID.:1:&SESSION.::&DEBUG.:RP,1::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>40
,p_branch_condition_type=>'REQUEST_IN_CONDITION'
,p_branch_condition=>'SAVE'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(405427262359156117)
,p_branch_name=>'BTN_VOLTAR'
,p_branch_action=>'f?p=&APP_ID.:6:&SESSION.::&DEBUG.:RP::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_when_button_id=>wwv_flow_imp.id(405416603859156108)
,p_branch_sequence=>50
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(162753390465698202)
,p_name=>'P1_LINK_CONDICOES_GERAIS'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(569925857345490914)
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(164716452729542787)
,p_name=>'P1_CLIENTES_CHECKOUT'
,p_item_sequence=>110
,p_item_plug_id=>wwv_flow_imp.id(569925857345490914)
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(199919730099915892)
,p_name=>'P1_NOME_SOCIAL'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(455178102280505783)
,p_prompt=>'Nome Social'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_colspan=>3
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
 p_id=>wwv_flow_imp.id(209496318165535024)
,p_name=>'P1_WHATSAPP'
,p_item_sequence=>110
,p_item_plug_id=>wwv_flow_imp.id(455178102280505783)
,p_prompt=>'Whatsapp (DDD)'
,p_placeholder=>'Exemplo: (99) 99999-9999'
,p_display_as=>'PLUGIN_APEX MASK PLUGIN'
,p_cSize=>30
,p_cHeight=>1
,p_tag_attributes=>'onBlur="whatsappCheck(this.value,''P1_WHATSAPP'')"'
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'attribute_01', '(99) 99999-9999',
  'attribute_02', 'N',
  'attribute_03', 'N',
  'attribute_04', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(229958075441424710)
,p_name=>'P1_CLIENTE'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(569925857345490914)
,p_prompt=>'Contrato'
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
 p_id=>wwv_flow_imp.id(229958435190424714)
,p_name=>'P1_NOME_PLANO'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(569925857345490914)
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
 p_id=>wwv_flow_imp.id(229958919919424715)
,p_name=>'P1_TIPO_BENEFICIARIO'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(569925857345490914)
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
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(229959318730424715)
,p_name=>'P1_DATA_ADESAO'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(569925857345490914)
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
 p_id=>wwv_flow_imp.id(229959679495424716)
,p_name=>'P1_DESCRICAO_PLANO'
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(569925857345490914)
,p_prompt=>unistr('Descri\00E7\00E3o')
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_tag_attributes=>'readonly'
,p_colspan=>10
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_template_options=>'#DEFAULT#'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_item_comment=>'onkeypress="validacaoEmail(f1.email)"'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(240132541020694131)
,p_name=>'P1_NUM_SORTE'
,p_item_sequence=>90
,p_item_plug_id=>wwv_flow_imp.id(569925857345490914)
,p_prompt=>unistr('N\00BA da Sorte')
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_display_when=>'P1_NUM_SORTE'
,p_display_when_type=>'ITEM_IS_NOT_NULL'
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
 p_id=>wwv_flow_imp.id(240132674573694132)
,p_name=>'P1_NUM_SERIE'
,p_item_sequence=>100
,p_item_plug_id=>wwv_flow_imp.id(569925857345490914)
,p_prompt=>unistr('N\00BA de S\00E9rie')
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_display_when=>'P1_NUM_SERIE'
,p_display_when_type=>'ITEM_IS_NOT_NULL'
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
 p_id=>wwv_flow_imp.id(405417438282156109)
,p_name=>'P1_CEP'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(454441238631960247)
,p_prompt=>'CEP'
,p_display_as=>'PLUGIN_APEX MASK PLUGIN'
,p_cSize=>30
,p_cHeight=>1
,p_tag_attributes=>'onBlur="buscarcep(''P1_CEP'',''P1_ENDERECO'',''P1_BAIRRO'',''P1_CIDADE'',''P1_UF'',''P1_IBGE_UF'')";'
,p_colspan=>2
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'attribute_01', '99999-999',
  'attribute_02', 'N',
  'attribute_03', 'N',
  'attribute_04', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(405417808810156110)
,p_name=>'P1_ENDERECO'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(454441238631960247)
,p_prompt=>unistr('Endere\00E7o')
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_tag_attributes=>'readonly'
,p_begin_on_new_line=>'N'
,p_colspan=>7
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_template_options=>'#DEFAULT#'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(405418194716156110)
,p_name=>'P1_NUMERO'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(454441238631960247)
,p_prompt=>unistr('N\00FAmero')
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_template_options=>'#DEFAULT#'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(405418596415156110)
,p_name=>'P1_COMPLEMENTO'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(454441238631960247)
,p_prompt=>'Complemento'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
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
 p_id=>wwv_flow_imp.id(405419008186156110)
,p_name=>'P1_BAIRRO'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(454441238631960247)
,p_prompt=>'Bairro'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_tag_attributes=>'readonly'
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_template_options=>'#DEFAULT#'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(405419356564156110)
,p_name=>'P1_CIDADE'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(454441238631960247)
,p_prompt=>'Cidade'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_tag_attributes=>'readonly'
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_template_options=>'#DEFAULT#'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(405419811432156111)
,p_name=>'P1_UF'
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(454441238631960247)
,p_prompt=>'Estado'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_tag_attributes=>'readonly'
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_template_options=>'#DEFAULT#'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(405420219788156111)
,p_name=>'P1_IBGE_UF'
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_imp.id(454441238631960247)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(405421552606156113)
,p_name=>'P1_RETORNO'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(455178102280505783)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(405421924696156113)
,p_name=>'P1_MENSAGEM'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(455178102280505783)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(405422347719156113)
,p_name=>'P1_NOME'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(455178102280505783)
,p_prompt=>'Nome'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_colspan=>3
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
 p_id=>wwv_flow_imp.id(405422675831156113)
,p_name=>'P1_DATA_NASCIMENTO'
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(455178102280505783)
,p_prompt=>'Data de Nascimento '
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
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(405423093214156114)
,p_name=>'P1_CPF'
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_imp.id(455178102280505783)
,p_prompt=>'CPF'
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
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(405423491918156114)
,p_name=>'P1_RG'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(455178102280505783)
,p_use_cache_before_default=>'NO'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT RG',
'  FROM RMS_CLIENTE_BENEFICIARIO',
' WHERE ID = :GLOBAL_ID_CLIENTE_BENEFICIARIO'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(405423873531156114)
,p_name=>'P1_CELULAR'
,p_item_sequence=>100
,p_item_plug_id=>wwv_flow_imp.id(455178102280505783)
,p_prompt=>'Celular (DDD)'
,p_placeholder=>'Exemplo: (99) 99999-9999'
,p_display_as=>'PLUGIN_APEX MASK PLUGIN'
,p_cSize=>30
,p_cHeight=>1
,p_tag_attributes=>'onBlur="celularCheck(this.value,''P1_CELULAR'')"'
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'attribute_01', '(99) 99999-9999',
  'attribute_02', 'N',
  'attribute_03', 'N',
  'attribute_04', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(405424303423156114)
,p_name=>'P1_TELEFONE_FIXO'
,p_item_sequence=>120
,p_item_plug_id=>wwv_flow_imp.id(455178102280505783)
,p_prompt=>'Tel. Fixo (DDD)'
,p_placeholder=>'Exemplo: (99) 9999-9999'
,p_display_as=>'PLUGIN_APEX MASK PLUGIN'
,p_cSize=>30
,p_cHeight=>1
,p_tag_attributes=>'onBlur="telefoneCheck(this.value,''P1_TELEFONE_FIXO'')"'
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'attribute_01', '(99) 9999-9999',
  'attribute_02', 'N',
  'attribute_03', 'N',
  'attribute_04', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(405424675335156115)
,p_name=>'P1_EMAIL'
,p_item_sequence=>90
,p_item_plug_id=>wwv_flow_imp.id(455178102280505783)
,p_prompt=>'Email'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_tag_attributes=>'onBlur="validacaoEmail(''P1_EMAIL'')";'
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_template_options=>'#DEFAULT#'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_item_comment=>'onkeypress="validacaoEmail(f1.email)"'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(405448399799589221)
,p_validation_name=>'VLD_CELULAR'
,p_validation_sequence=>10
,p_validation=>'P1_CELULAR'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>'Favor preencher o Celular'
,p_validation_condition=>'SAVE'
,p_validation_condition_type=>'REQUEST_IN_CONDITION'
,p_associated_item=>wwv_flow_imp.id(405423873531156114)
,p_error_display_location=>'INLINE_WITH_FIELD'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(405448491636589222)
,p_validation_name=>'VLD_EMAIL'
,p_validation_sequence=>20
,p_validation=>'P1_EMAIL'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>'Favor preencher o Email'
,p_validation_condition=>'SAVE'
,p_validation_condition_type=>'REQUEST_IN_CONDITION'
,p_associated_item=>wwv_flow_imp.id(405424675335156115)
,p_error_display_location=>'INLINE_WITH_FIELD'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(405448662355589224)
,p_validation_name=>'VLD_CEP'
,p_validation_sequence=>30
,p_validation=>'P1_CEP'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>'Favor preencher o CEP'
,p_validation_condition=>'SAVE'
,p_validation_condition_type=>'REQUEST_IN_CONDITION'
,p_associated_item=>wwv_flow_imp.id(405417438282156109)
,p_error_display_location=>'INLINE_WITH_FIELD'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(405448848359589225)
,p_validation_name=>'VLD_ENDERECO'
,p_validation_sequence=>40
,p_validation=>'P1_ENDERECO'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>unistr('Favor preencher o Endere\00E7o')
,p_validation_condition=>'SAVE'
,p_validation_condition_type=>'REQUEST_IN_CONDITION'
,p_associated_item=>wwv_flow_imp.id(405417808810156110)
,p_error_display_location=>'INLINE_WITH_FIELD'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(405448888615589226)
,p_validation_name=>'VLD_NUMERO'
,p_validation_sequence=>50
,p_validation=>'P1_NUMERO'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>unistr('Favor preencher o N\00FAmero')
,p_validation_condition=>'SAVE'
,p_validation_condition_type=>'REQUEST_IN_CONDITION'
,p_associated_item=>wwv_flow_imp.id(405418194716156110)
,p_error_display_location=>'INLINE_WITH_FIELD'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(405448995535589227)
,p_validation_name=>'VLD_BAIRRO'
,p_validation_sequence=>60
,p_validation=>'P1_BAIRRO'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>'Favor preencher o Bairro'
,p_validation_condition=>'SAVE'
,p_validation_condition_type=>'REQUEST_IN_CONDITION'
,p_associated_item=>wwv_flow_imp.id(405419008186156110)
,p_error_display_location=>'INLINE_WITH_FIELD'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(405449081671589228)
,p_validation_name=>'VLD_CIDADE'
,p_validation_sequence=>70
,p_validation=>'P1_CIDADE'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>'Favor preencher a Cidade'
,p_validation_condition=>'SAVE'
,p_validation_condition_type=>'REQUEST_IN_CONDITION'
,p_associated_item=>wwv_flow_imp.id(405419356564156110)
,p_error_display_location=>'INLINE_WITH_FIELD'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(405449225530589229)
,p_validation_name=>'VLD_ESTADO'
,p_validation_sequence=>80
,p_validation=>'P1_UF'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>'Favor preencher o Estado'
,p_validation_condition=>'SAVE'
,p_validation_condition_type=>'REQUEST_IN_CONDITION'
,p_associated_item=>wwv_flow_imp.id(405419811432156111)
,p_error_display_location=>'INLINE_WITH_FIELD'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(405425501847156116)
,p_name=>'AD_ALTERA_CEP'
,p_event_sequence=>10
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P1_CEP'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
,p_display_when_type=>'NEVER'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(405426052422156117)
,p_event_id=>wwv_flow_imp.id(405425501847156116)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_CLEAR'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P1_COMPLEMENTO,P1_NUMERO'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(405449305804589230)
,p_event_id=>wwv_flow_imp.id(405425501847156116)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_SET_VALUE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P1_ENDERECO,P1_NUMERO,P1_COMPLEMENTO,P1_BAIRRO,P1_CIDADE,P1_IBGE_UF,P1_UF'
,p_attribute_01=>'STATIC_ASSIGNMENT'
,p_attribute_09=>'N'
,p_wait_for_result=>'Y'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(220678456554384661)
,p_process_sequence=>10
,p_process_point=>'AFTER_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'PRC_CARREGA_DADOS'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
' SELECT NOME,',
'        NOME_SOCIAL,',
'        DATA_NASCIMENTO,',
'        CPF_MASCARA,',
'        EMAIL,',
'        CELULAR,',
'        TELEFONE_FIXO,',
'        CEP,',
'        LOGRADOURO,',
'        NUMERO,',
'        COMPLEMENTO,',
'        BAIRRO,',
'        CIDADE,',
'        UF,',
'        BENEFICIARIO_TIPO,',
'        DATA_ADESAO,',
'        DESCRICAO_PLANO,',
'        (select NUMERO_SORTE from RMS_CAPTALIZACAO_RANGE_TMP where id_beneficiario = :GLOBAL_ID_CLIENTE_BENEFICIARIO),',
'        (select SEQUENCIAL from RMS_CAPTALIZACAO_RANGE_TMP where id_beneficiario = :GLOBAL_ID_CLIENTE_BENEFICIARIO),',
'        WHATSAPP,',
'        PKG_RMS_UTIL.FNC_RETORNA_URL_CONDICOES_GERAIS (ID_CONTRATO_PLANO),',
'        DESCRICAO_CONTRATO',
'   INTO :P1_NOME,',
'        :P1_NOME_SOCIAL,',
'        :P1_DATA_NASCIMENTO,',
'        :P1_CPF,',
'        :P1_EMAIL,',
'        :P1_CELULAR,',
'        :P1_TELEFONE_FIXO,',
'        :P1_CEP,',
'        :P1_ENDERECO,',
'        :P1_NUMERO,',
'        :P1_COMPLEMENTO,',
'        :P1_BAIRRO,',
'        :P1_CIDADE,',
'        :P1_UF,',
'        :P1_TIPO_BENEFICIARIO,',
'        :P1_DATA_ADESAO,',
'        :P1_DESCRICAO_PLANO,',
'        :P1_NUM_SORTE,',
'        :P1_NUM_SERIE,',
'        :P1_WHATSAPP,',
'        :P1_LINK_CONDICOES_GERAIS,',
'        :P1_CLIENTE',
'   FROM VW_BENEFICIARIO_PORTAL',
'  WHERE ID = :GLOBAL_ID_CLIENTE_BENEFICIARIO;',
'',
'    IF :GLOBAL_ID_CLIENTE IN (549, 10229, 10192, 10178) THEN',
'        :P1_CLIENTES_CHECKOUT := 1;',
'    ELSE ',
'      :P1_CLIENTES_CHECKOUT := 0;',
'    END IF;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>101546023351342478
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(405425110811156115)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'PRC_PKG_RMS_CLIENTE.PRC_RMS_CLI_BENEFICIARIO_ALTERACAO'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'',
' PKG_RMS_CLIENTE.PRC_RMS_CLI_BENEFICIARIO_ALTERACAO(P_ID                                  => :GLOBAL_ID_CLIENTE_BENEFICIARIO,',
'                                                    P_ID_CONTRATO_PLANO                   => :GLOBAL_ID_CONTRATO_PLANO,',
'												    P_ID_BENEFICIARIO_TIPO                => 1,',
'												    P_ID_CLIENTE                          => :GLOBAL_ID_CLIENTE,',
'												    P_NOME                                => :P1_NOME,',
'												    P_EMAIL  					          => :P1_EMAIL,',
'												    P_CPF 						          => :P1_CPF,',
'												    P_CPF_TITULAR 				          => NULL,',
'												    P_RG 						          => NULL,',
'												    P_COD_EXTERNO 			              => NULL,',
'												    P_CELULAR 					          => :P1_CELULAR,',
'												    P_TELEFONE_FIXO 			          => :P1_TELEFONE_FIXO,',
'												    P_TELEFONE_COMERCIAL 	              => NULL,',
'												    P_DATA_NASCIMENTO 		              => :P1_DATA_NASCIMENTO,',
'												    P_SEXO 						          => NULL,',
'												    P_ESTADO_CIVIL 				          => NULL,',
'												    P_NOME_MAE 					          => NULL,',
'												    P_CEP 						          => :P1_CEP,',
'												    P_LOGRADOURO 				          => :P1_ENDERECO,',
'												    P_COMPLEMENTO 				          => :P1_COMPLEMENTO,',
'												    P_NUMERO 					          => :P1_NUMERO,',
'												    P_BAIRRO 					          => :P1_BAIRRO,',
'												    P_CIDADE 					          => :P1_CIDADE,',
'												    P_IBGE_CIDADE 				          => NULL,',
'												    P_UF 						          => :P1_UF,',
'												    P_IBGE_UF 					          => :P1_IBGE_UF,',
'												    P_TIPO_PLANO 				          => 1,',
'												    P_STATUS 					          => 1,',
'												    P_ID_CLIENTE_CONTRATO                 => :GLOBAL_ID_CLIENTE_CONTRATO,',
'                                                    P_WHATSAPP                            => :P1_CELULAR,',
'												    P_DATA_ALTERACAO 				      => SYSDATE,',
'												    P_USUARIO_ALTERACAO			          => :GLOBAL_APP_USER,',
'												    P0_MENSAGEM                           => :P1_MENSAGEM);',
'',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when=>'SAVE'
,p_process_when_type=>'REQUEST_EQUALS_CONDITION'
,p_process_success_message=>'Salvo com Sucesso'
,p_internal_uid=>286292677608113932
);
wwv_flow_imp.component_end;
end;
/
