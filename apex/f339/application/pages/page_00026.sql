prompt --application/pages/page_00026
begin
--   Manifest
--     PAGE: 00026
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
 p_id=>26
,p_name=>'RMS-PORTAL-BENE-Solicitar agendamento- Passo 3'
,p_alias=>'SOLICITAR-AGENDAMENTO-PASSO-3'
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
,p_page_component_map=>'16'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(389645655697492929)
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
 p_id=>wwv_flow_imp.id(389645736154492929)
,p_plug_name=>'Solicitar agendamento- Passo 3'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(401048254937715723)
,p_plug_display_sequence=>10
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'TEXT',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(389645807410492929)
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
 p_id=>wwv_flow_imp.id(489294558973192941)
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
 p_id=>wwv_flow_imp.id(165503834816074191)
,p_button_sequence=>130
,p_button_plug_id=>wwv_flow_imp.id(489294558973192941)
,p_button_name=>'SAVE'
,p_button_action=>'REDIRECT_URL'
,p_button_template_options=>'#DEFAULT#:t-Button--iconLeft:t-Button--hoverIconPush'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>unistr('Salvar Altera\00E7\00E3o')
,p_button_alignment=>'RIGHT'
,p_button_redirect_url=>'javascript:saveButton(''SAVE'');'
,p_icon_css_classes=>'fa-plus-circle'
,p_button_cattributes=>'style="float:right;"'
,p_grid_new_row=>'Y'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(389648087197492930)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(389645807410492929)
,p_button_name=>'NEXT'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--danger:t-Button--iconRight'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>unistr('Pr\00F3ximo')
,p_button_position=>'NEXT'
,p_button_alignment=>'RIGHT'
,p_icon_css_classes=>'fa-arrow-right'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(389647914659492930)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(389645807410492929)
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
 p_id=>wwv_flow_imp.id(389650374152492931)
,p_branch_name=>'Go To Page 28'
,p_branch_action=>'f?p=&APP_ID.:28:&SESSION.::&DEBUG.:28:P28_ID_BENEFICIARIO:&P26_ID_BENEFICIARIO.&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_when_button_id=>wwv_flow_imp.id(389648087197492930)
,p_branch_sequence=>20
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(389649666423492931)
,p_branch_name=>'Go To Page 25'
,p_branch_action=>'f?p=&APP_ID.:25:&SESSION.::&DEBUG.::P25_ID_BENEFICIARIO:&P26_ID_BENEFICIARIO.&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'BEFORE_VALIDATION'
,p_branch_type=>'REDIRECT_URL'
,p_branch_when_button_id=>wwv_flow_imp.id(389647914659492930)
,p_branch_sequence=>10
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(209492977819534991)
,p_name=>'P26_DSP_WHATSAPP'
,p_item_sequence=>90
,p_item_plug_id=>wwv_flow_imp.id(489294558973192941)
,p_prompt=>'Whatsapp'
,p_placeholder=>'Digite Aqui'
,p_display_as=>'PLUGIN_APEX MASK PLUGIN'
,p_cSize=>30
,p_cHeight=>1
,p_tag_attributes=>'onBlur="whatsappCheck(this.value,''P26_DSP_WHATSAPP'')"'
,p_begin_on_new_line=>'N'
,p_begin_on_new_field=>'N'
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'attribute_01', '(99) 99999-9999',
  'attribute_02', 'N',
  'attribute_03', 'N',
  'attribute_04', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(230741927885032827)
,p_name=>'P26_DSP_CELULAR_BENEFICIARIO'
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_imp.id(489294558973192941)
,p_prompt=>'Celular'
,p_placeholder=>'Digite aqui'
,p_display_as=>'PLUGIN_APEX MASK PLUGIN'
,p_cSize=>30
,p_cHeight=>1
,p_tag_attributes=>'onBlur="celularCheck(this.value,''P26_DSP_CELULAR_BENEFICIARIO'')"'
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
 p_id=>wwv_flow_imp.id(230742229550032831)
,p_name=>'P26_DSP_TELEFONE_BENEFICIARIO'
,p_item_sequence=>100
,p_item_plug_id=>wwv_flow_imp.id(489294558973192941)
,p_prompt=>'Telefone'
,p_display_as=>'PLUGIN_APEX MASK PLUGIN'
,p_cSize=>30
,p_cHeight=>1
,p_tag_attributes=>'onBlur="telefoneCheck(this.value,''P26_DSP_TELEFONE_BENEFICIARIO'')"'
,p_begin_on_new_line=>'N'
,p_begin_on_new_field=>'N'
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'attribute_01', '(99) 9999-9999',
  'attribute_02', 'N',
  'attribute_03', 'N',
  'attribute_04', 'N')).to_clob
,p_item_comment=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT NVL(',
'(SELECT TELEFONE_FIXO',
'  FROM RMS_CLIENTE_BENEFICIARIO',
' WHERE ID = :P26_ID_BENEFICIARIO), ''SEM TELEFONE'') ',
'FROM DUAL'))
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(230742412083032832)
,p_name=>'P26_DSP_EMAIL_BENEFICIARIO'
,p_item_sequence=>110
,p_item_plug_id=>wwv_flow_imp.id(489294558973192941)
,p_prompt=>'Email'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_tag_attributes=>'onBlur="validacaoEmail(''P26_DSP_EMAIL_BENEFICIARIO'')";'
,p_begin_on_new_line=>'N'
,p_begin_on_new_field=>'N'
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
 p_id=>wwv_flow_imp.id(368450364442786387)
,p_name=>'P26_PERIODO'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(489294558973192941)
,p_prompt=>unistr('Per\00EDodo da consulta/exame')
,p_display_as=>'NATIVE_CHECKBOX'
,p_lov=>unistr('STATIC2:Manh\00E3 - 8:00 as 11:59;Manh\00E3,Tarde - 12:00 as 17:59;Tarde,Noite - 18:00 as 19:59;Noite,Todos os Per\00EDodos;Todos os Per\00EDodos')
,p_grid_column=>1
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_template_options=>'#DEFAULT#:t-Form-fieldContainer--stretchInputs'
,p_lov_display_extra=>'NO'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_of_columns', '4')).to_clob
,p_multi_value_type=>'SEPARATED'
,p_multi_value_separator=>':'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(368450818058786390)
,p_name=>'P26_DIA_SEMANA'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(489294558973192941)
,p_prompt=>'Melhor dia para atendimento'
,p_display_as=>'NATIVE_CHECKBOX'
,p_lov=>unistr('STATIC2:Segunda-Feira;2,Ter\00E7a-Feira;3,Quarta-Feira;4,Quinta-Feira;5,Sexta-Feira;6,S\00E1bado;7,Todos os Dias;8')
,p_grid_column=>1
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_template_options=>'#DEFAULT#:t-Form-fieldContainer--stretchInputs'
,p_lov_display_extra=>'NO'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_of_columns', '7')).to_clob
,p_multi_value_type=>'SEPARATED'
,p_multi_value_separator=>':'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(368451204016786390)
,p_name=>'P26_PROFISSIONAL_SEXO_SOLICITADO'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(489294558973192941)
,p_prompt=>unistr('Prefer\00EAncia de g\00EAnero para atendimento')
,p_display_as=>'NATIVE_SELECT_LIST'
,p_named_lov=>'LOV_SEXO_PROFISSIONAL'
,p_lov=>'.'||wwv_flow_imp.id(405041734985258674)||'.'
,p_lov_display_null=>'YES'
,p_lov_null_text=>'- Selecione -'
,p_cHeight=>1
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(368451613229786392)
,p_name=>'P26_ID_CANAL_CONTATO'
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(489294558973192941)
,p_prompt=>unistr('Qual a melhor maneira de darmos o retorno da sua solicita\00E7\00E3o?')
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT NOME_CANAL_CONTATO NOME_CANAL_CONTATO, ',
'       ID_CANAL_CONTATO',
'  FROM CRM_CANAL_CONTATO',
' WHERE STATUS = 1',
'   AND TIPO_CANAL_CONTATO = ''RETORNO'''))
,p_lov_display_null=>'YES'
,p_lov_null_text=>'- Selecione -'
,p_cHeight=>1
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(368451951565786393)
,p_name=>'P26_OUTRO_TELEFONE'
,p_item_sequence=>120
,p_item_plug_id=>wwv_flow_imp.id(489294558973192941)
,p_prompt=>unistr('Outro N\00FAmero de Telefone para Contato')
,p_placeholder=>unistr('Caso tenha outro n\00FAmero de Contato, digite aqui')
,p_display_as=>'PLUGIN_APEX MASK PLUGIN'
,p_cSize=>50
,p_cMaxlength=>12
,p_cHeight=>1
,p_begin_on_new_line=>'N'
,p_begin_on_new_field=>'N'
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'attribute_01', '99-999999999',
  'attribute_02', 'N',
  'attribute_03', 'N',
  'attribute_04', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(389647469667492930)
,p_name=>'P26_ID_BENEFICIARIO'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(389645736154492929)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(368453025067793912)
,p_validation_name=>'VLD-P26_PROFISSIONAL_SEXO_SOLICITADO'
,p_validation_sequence=>10
,p_validation=>'P26_PROFISSIONAL_SEXO_SOLICITADO'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>unistr('Obrigat\00F3rio selecionar o Atendimento')
,p_always_execute=>'Y'
,p_when_button_pressed=>wwv_flow_imp.id(389648087197492930)
,p_associated_item=>wwv_flow_imp.id(368451204016786390)
,p_error_display_location=>'INLINE_WITH_FIELD'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(368453274875795324)
,p_validation_name=>'VLD-P26_DIA_SEMANA'
,p_validation_sequence=>20
,p_validation=>'P26_DIA_SEMANA'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>unistr('Obrigat\00F3rio selecionar o dia para Atendimento')
,p_always_execute=>'Y'
,p_when_button_pressed=>wwv_flow_imp.id(389648087197492930)
,p_associated_item=>wwv_flow_imp.id(368450818058786390)
,p_error_display_location=>'INLINE_WITH_FIELD'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(368453606013796247)
,p_validation_name=>'VLD-P26_PERIODO'
,p_validation_sequence=>30
,p_validation=>'P26_PERIODO'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>unistr('Obrigat\00F3rio selecionar o per\00EDodo para o Atendimento')
,p_always_execute=>'Y'
,p_when_button_pressed=>wwv_flow_imp.id(389648087197492930)
,p_error_display_location=>'INLINE_WITH_FIELD'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(368453913494797254)
,p_validation_name=>'VLD-P26_ID_CANAL_CONTATO'
,p_validation_sequence=>40
,p_validation=>'P26_ID_CANAL_CONTATO'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>unistr('Obrigat\00F3rio selecionar a maneira de retornarmos com sua solicita\00E7\00E3o')
,p_always_execute=>'Y'
,p_when_button_pressed=>wwv_flow_imp.id(389648087197492930)
,p_associated_item=>wwv_flow_imp.id(368451613229786392)
,p_error_display_location=>'INLINE_WITH_FIELD'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(149220472237751500)
,p_validation_name=>'VLD_DSP_WHATSAPP'
,p_validation_sequence=>50
,p_validation=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'  --',
'    IF REPLACE(REPLACE(REPLACE(REPLACE(:P26_DSP_WHATSAPP, ''(''), '' ''), '')''), ''-'') IS NULL AND :P26_ID_CANAL_CONTATO = 8 THEN',
'        RETURN FALSE;',
'    END IF;',
'    --',
'END;'))
,p_validation2=>'PLSQL'
,p_validation_type=>'FUNC_BODY_RETURNING_BOOLEAN'
,p_error_message=>unistr('Obrigat\00F3rio ter o whatsapp no seu cadastro.')
,p_when_button_pressed=>wwv_flow_imp.id(389648087197492930)
,p_associated_item=>wwv_flow_imp.id(209492977819534991)
,p_error_display_location=>'INLINE_WITH_FIELD'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(149220543067751501)
,p_validation_name=>'VLD_DSP_CELULAR'
,p_validation_sequence=>60
,p_validation=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'  --',
'    IF REPLACE(REPLACE(REPLACE(REPLACE(:P26_DSP_CELULAR_BENEFICIARIO, ''(''), '' ''), '')''), ''-'') IS NULL AND :P26_ID_CANAL_CONTATO = 15 THEN',
'        RETURN FALSE;',
'    END IF;',
'    --',
'END;'))
,p_validation2=>'PLSQL'
,p_validation_type=>'FUNC_BODY_RETURNING_BOOLEAN'
,p_error_message=>unistr('Obrigat\00F3rio ter o n\00FAmero de celular no seu cadastro.')
,p_when_button_pressed=>wwv_flow_imp.id(389648087197492930)
,p_associated_item=>wwv_flow_imp.id(230741927885032827)
,p_error_display_location=>'INLINE_WITH_FIELD'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(240133849387694144)
,p_validation_name=>'VLD_DSP_TELEFONE_CONTATO'
,p_validation_sequence=>70
,p_validation=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'  --',
'    IF REPLACE(REPLACE(REPLACE(REPLACE(:P26_DSP_TELEFONE_BENEFICIARIO, ''(''), '' ''), '')''), ''-'') IS NULL AND :P26_ID_CANAL_CONTATO = 9 THEN',
'        RETURN FALSE;',
'    END IF;',
'    --',
'END;'))
,p_validation2=>'PLSQL'
,p_validation_type=>'FUNC_BODY_RETURNING_BOOLEAN'
,p_error_message=>unistr('Obrigat\00F3rio ter o n\00FAmero de telefone no seu cadastro.')
,p_when_button_pressed=>wwv_flow_imp.id(389648087197492930)
,p_associated_item=>wwv_flow_imp.id(230742229550032831)
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(149220646942751502)
,p_validation_name=>'VLD_DSP_EMAIL'
,p_validation_sequence=>80
,p_validation=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'  --',
'    IF :P26_DSP_EMAIL_BENEFICIARIO IS NULL AND :P26_ID_CANAL_CONTATO = 10 THEN',
'        RETURN FALSE;',
'    END IF;',
'    --',
'END;'))
,p_validation2=>'PLSQL'
,p_validation_type=>'FUNC_BODY_RETURNING_BOOLEAN'
,p_error_message=>unistr('Obrigat\00F3rio ter o email no seu cadastro.')
,p_when_button_pressed=>wwv_flow_imp.id(389648087197492930)
,p_associated_item=>wwv_flow_imp.id(230742412083032832)
,p_error_display_location=>'INLINE_WITH_FIELD'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(368454208189798157)
,p_validation_name=>'VLD-P26_OUTRO_TELEFONE'
,p_validation_sequence=>90
,p_validation=>'P26_OUTRO_TELEFONE'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>unistr('Obrigat\00F3rio preencher o outro n\00FAmero para contato.')
,p_always_execute=>'Y'
,p_validation_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'IF :P26_ID_CANAL_CONTATO = 11 THEN',
' RETURN TRUE;',
'END IF;'))
,p_validation_condition2=>'PLSQL'
,p_validation_condition_type=>'FUNCTION_BODY'
,p_when_button_pressed=>wwv_flow_imp.id(389648087197492930)
,p_associated_item=>wwv_flow_imp.id(368451951565786393)
,p_error_display_location=>'INLINE_WITH_FIELD'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(230169529376101103)
,p_name=>'AD_PERIODO_CHECKBOX'
,p_event_sequence=>30
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P26_PERIODO'
,p_condition_element=>'P26_PERIODO'
,p_triggering_condition_type=>'IN_LIST'
,p_triggering_expression=>unistr('Todos os Per\00EDodos')
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(230169972014101144)
,p_event_id=>wwv_flow_imp.id(230169529376101103)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attribute_01=>wwv_flow_string.join(wwv_flow_t_varchar2(
'$(''#P26_PERIODO_0'').prop(''checked'', false);',
'$(''#P26_PERIODO_1'').prop(''checked'', false);',
'$(''#P26_PERIODO_2'').prop(''checked'', false);',
'',
'$(''#P26_PERIODO_0:not(:checked)'').prop(''disabled'', true);',
'$(''#P26_PERIODO_1:not(:checked)'').prop(''disabled'', true);',
'$(''#P26_PERIODO_2:not(:checked)'').prop(''disabled'', true);'))
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(230170419812101144)
,p_event_id=>wwv_flow_imp.id(230169529376101103)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attribute_01=>'apex.item("P26_PERIODO").enable();'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(229842269652610955)
,p_name=>'AD_DIA_SEMANA_CHECKBOX'
,p_event_sequence=>40
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P26_DIA_SEMANA'
,p_condition_element=>'P26_DIA_SEMANA'
,p_triggering_condition_type=>'IN_LIST'
,p_triggering_expression=>'8'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(229842406636610956)
,p_event_id=>wwv_flow_imp.id(229842269652610955)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attribute_01=>wwv_flow_string.join(wwv_flow_t_varchar2(
'$(''#P26_DIA_SEMANA_0'').prop(''checked'', false);',
'$(''#P26_DIA_SEMANA_1'').prop(''checked'', false);',
'$(''#P26_DIA_SEMANA_2'').prop(''checked'', false);',
'$(''#P26_DIA_SEMANA_3'').prop(''checked'', false);',
'$(''#P26_DIA_SEMANA_4'').prop(''checked'', false);',
'$(''#P26_DIA_SEMANA_5'').prop(''checked'', false);',
'',
'$(''#P26_DIA_SEMANA_0:not(:checked)'').prop(''disabled'', true);',
'$(''#P26_DIA_SEMANA_1:not(:checked)'').prop(''disabled'', true);',
'$(''#P26_DIA_SEMANA_2:not(:checked)'').prop(''disabled'', true);',
'$(''#P26_DIA_SEMANA_3:not(:checked)'').prop(''disabled'', true);',
'$(''#P26_DIA_SEMANA_4:not(:checked)'').prop(''disabled'', true);',
'$(''#P26_DIA_SEMANA_5:not(:checked)'').prop(''disabled'', true);'))
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(229842483721610957)
,p_event_id=>wwv_flow_imp.id(229842269652610955)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attribute_01=>'apex.item("P26_DIA_SEMANA").enable();'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(230170817535103256)
,p_name=>'AD_CHECKBOX_COMPLEMENTO'
,p_event_sequence=>50
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexbeforepagesubmit'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(230171129883103256)
,p_event_id=>wwv_flow_imp.id(230170817535103256)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attribute_01=>wwv_flow_string.join(wwv_flow_t_varchar2(
'apex.item("P26_PERIODO").enable();',
'apex.item("P26_DIA_SEMANA").enable();',
''))
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(235681384895143166)
,p_name=>'AD_ID_CANAL_CONTATO_NULL'
,p_event_sequence=>60
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P26_ID_CANAL_CONTATO'
,p_condition_element=>'P26_ID_CANAL_CONTATO'
,p_triggering_condition_type=>'NULL'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(235681527054143167)
,p_event_id=>wwv_flow_imp.id(235681384895143166)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P26_DSP_CELULAR_BENEFICIARIO,P26_DSP_TELEFONE_BENEFICIARIO,P26_DSP_EMAIL_BENEFICIARIO,P26_OUTRO_TELEFONE,P26_DSP_WHATSAPP'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(235681592758143168)
,p_name=>'AD_ID_CANAL_CONTATO_WHATSAPP'
,p_event_sequence=>70
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P26_ID_CANAL_CONTATO'
,p_condition_element=>'P26_ID_CANAL_CONTATO'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'8'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(235681714261143169)
,p_event_id=>wwv_flow_imp.id(235681592758143168)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P26_DSP_WHATSAPP'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(235681760318143170)
,p_event_id=>wwv_flow_imp.id(235681592758143168)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P26_DSP_TELEFONE_BENEFICIARIO,P26_DSP_EMAIL_BENEFICIARIO,P26_OUTRO_TELEFONE,P26_DSP_CELULAR_BENEFICIARIO'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(209493060433534992)
,p_name=>'AD_ID_CANAL_CONTATO_CELULAR'
,p_event_sequence=>80
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P26_ID_CANAL_CONTATO'
,p_condition_element=>'P26_ID_CANAL_CONTATO'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'15'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(209493212708534993)
,p_event_id=>wwv_flow_imp.id(209493060433534992)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P26_DSP_CELULAR_BENEFICIARIO'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(209493234296534994)
,p_event_id=>wwv_flow_imp.id(209493060433534992)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P26_DSP_TELEFONE_BENEFICIARIO,P26_DSP_EMAIL_BENEFICIARIO,P26_OUTRO_TELEFONE,P26_DSP_WHATSAPP'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(235681907407143171)
,p_name=>'AD_ID_CANAL_CONTATO_TELEFONE'
,p_event_sequence=>90
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P26_ID_CANAL_CONTATO'
,p_condition_element=>'P26_ID_CANAL_CONTATO'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'9'
,p_bind_type=>'live'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(235681965457143172)
,p_event_id=>wwv_flow_imp.id(235681907407143171)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P26_DSP_TELEFONE_BENEFICIARIO'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(235682154396143174)
,p_event_id=>wwv_flow_imp.id(235681907407143171)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P26_DSP_CELULAR_BENEFICIARIO,P26_DSP_EMAIL_BENEFICIARIO,P26_OUTRO_TELEFONE,P26_DSP_WHATSAPP'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(176582976988264225)
,p_name=>'AD_ID_CANAL_CONTATO_EMAIL'
,p_event_sequence=>100
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P26_ID_CANAL_CONTATO'
,p_condition_element=>'P26_ID_CANAL_CONTATO'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'10'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(176583051109264226)
,p_event_id=>wwv_flow_imp.id(176582976988264225)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P26_DSP_EMAIL_BENEFICIARIO'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(176583197432264227)
,p_event_id=>wwv_flow_imp.id(176582976988264225)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P26_DSP_CELULAR_BENEFICIARIO,P26_DSP_TELEFONE_BENEFICIARIO,P26_OUTRO_TELEFONE,P26_DSP_WHATSAPP'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(176583233932264228)
,p_name=>'AD_ID_CANAL_CONTATO_OUTROS'
,p_event_sequence=>110
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P26_ID_CANAL_CONTATO'
,p_condition_element=>'P26_ID_CANAL_CONTATO'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'11'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(176583353845264229)
,p_event_id=>wwv_flow_imp.id(176583233932264228)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P26_OUTRO_TELEFONE'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(176583487089264230)
,p_event_id=>wwv_flow_imp.id(176583233932264228)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P26_DSP_CELULAR_BENEFICIARIO,P26_DSP_TELEFONE_BENEFICIARIO,P26_DSP_EMAIL_BENEFICIARIO,P26_DSP_WHATSAPP'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(165505808810092394)
,p_name=>unistr('Mostrar Bot\00E3o se Alterei o campo')
,p_event_sequence=>130
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P26_DSP_WHATSAPP,P26_DSP_CELULAR_BENEFICIARIO,P26_DSP_TELEFONE_BENEFICIARIO,P26_DSP_EMAIL_BENEFICIARIO'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'keydown'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(165505853752092395)
,p_event_id=>wwv_flow_imp.id(165505808810092394)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_name=>unistr('Mostrar Bot\00E3o SAVE')
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'BUTTON'
,p_affected_button_id=>wwv_flow_imp.id(165503834816074191)
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(165505964116092396)
,p_name=>unistr('Esconder Bot\00E3o de Salvar Contato')
,p_event_sequence=>140
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'ready'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(165506053675092397)
,p_event_id=>wwv_flow_imp.id(165505964116092396)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'BUTTON'
,p_affected_button_id=>wwv_flow_imp.id(165503834816074191)
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(240133785734694143)
,p_process_sequence=>10
,p_process_point=>'AFTER_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'PRC_CARREGA_DADOS'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'SELECT TELEFONE_FIXO,',
'       CELULAR,',
'       EMAIL,',
'       WHATSAPP',
'  INTO :P26_DSP_TELEFONE_BENEFICIARIO,',
'       :P26_DSP_CELULAR_BENEFICIARIO,',
'       :P26_DSP_EMAIL_BENEFICIARIO,',
'       :P26_DSP_WHATSAPP',
'  FROM RMS_CLIENTE_BENEFICIARIO',
' WHERE ID = :P26_ID_BENEFICIARIO;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>121001352531651960
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(165505193879092388)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'SALVAR_ALTERACOES_CONTATO'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    MSG_ VARCHAR2(4000);',
'    v_beneficiario number; -- demanda 35268',
'BEGIN',
'---- demanda 35268',
'IF :P26_ID_BENEFICIARIO = :GLOBAL_ID_CLIENTE_BENEFICIARIO THEN ',
'',
'    V_BENEFICIARIO := :GLOBAL_ID_CLIENTE_BENEFICIARIO;',
'ELSE',
'    V_BENEFICIARIO := :P26_ID_BENEFICIARIO;',
'',
'END IF;',
'---- demanda 35268',
'',
' PKG_RMS_CLIENTE.PRC_RMS_CLI_BENEFICIARIO_ALTERACAO(P_ID                                  => V_BENEFICIARIO, --:GLOBAL_ID_CLIENTE_BENEFICIARIO, DEMANDA 35268',
'                                                    P_ID_CONTRATO_PLANO                   => :GLOBAL_ID_CONTRATO_PLANO,',
'												    P_ID_BENEFICIARIO_TIPO                => 1,',
'												    P_ID_CLIENTE                          => :GLOBAL_ID_CLIENTE,',
'												    P_NOME                                => NULL,',
'												    P_EMAIL  					          => :P26_DSP_EMAIL_BENEFICIARIO,',
'												    P_CPF 						          => NULL,',
'												    P_CPF_TITULAR 				          => NULL,',
'												    P_RG 						          => NULL,',
'												    P_COD_EXTERNO 			              => NULL,',
'												    P_CELULAR 					          => REGEXP_REPLACE(:P26_DSP_CELULAR_BENEFICIARIO, ''[^[:digit:]]''), ',
'												    P_TELEFONE_FIXO 			          => REGEXP_REPLACE(:P26_DSP_TELEFONE_BENEFICIARIO, ''[^[:digit:]]''),',
'												    P_TELEFONE_COMERCIAL 	              => NULL,',
'												    P_DATA_NASCIMENTO 		              => NULL,',
'												    P_SEXO 						          => NULL,',
'												    P_ESTADO_CIVIL 				          => NULL,',
'												    P_NOME_MAE 					          => NULL,',
'												    P_CEP 						          => NULL, ',
'												    P_LOGRADOURO 				          => NULL, ',
'												    P_COMPLEMENTO 				          => NULL, ',
'												    P_NUMERO 					          => NULL, ',
'												    P_BAIRRO 					          => NULL, ',
'												    P_CIDADE 					          => NULL, ',
'												    P_IBGE_CIDADE 				          => NULL,',
'												    P_UF 						          => NULL, ',
'												    P_IBGE_UF 					          => NULL, ',
'												    P_TIPO_PLANO 				          => 1,',
'												    P_STATUS 					          => 1,',
'												    P_ID_CLIENTE_CONTRATO                 => :GLOBAL_ID_CLIENTE_CONTRATO,',
'                                                    P_WHATSAPP                            => REGEXP_REPLACE(:P26_DSP_WHATSAPP, ''[^[:digit:]]''), ',
'												    P_DATA_ALTERACAO 				      => SYSDATE,',
'												    P_USUARIO_ALTERACAO			          => :GLOBAL_APP_USER,',
'												    P0_MENSAGEM                           => MSG_',
'                                                    );',
'',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when=>'SAVE'
,p_process_when_type=>'REQUEST_EQUALS_CONDITION'
,p_process_success_message=>'Canais de contato atualizados!'
,p_internal_uid=>46372760676050205
);
wwv_flow_imp.component_end;
end;
/
