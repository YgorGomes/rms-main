prompt --application/pages/page_00101
begin
--   Manifest
--     PAGE: 00101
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
 p_id=>101
,p_name=>unistr('RMS-PORTAL-BENE-Solicitar or\00E7amento - Passo 3')
,p_alias=>unistr('RMS-PORTAL-BENE-SOLICITAR-OR\00C7AMENTO-PASSO-3')
,p_page_mode=>'MODAL'
,p_step_title=>unistr('Solicitar Or\00E7amento ')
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
 p_id=>wwv_flow_imp.id(431502503270800401)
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
 p_id=>wwv_flow_imp.id(431502583727800401)
,p_plug_name=>unistr('Solicitar Or\00E7amento - Passo 3')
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
 p_id=>wwv_flow_imp.id(431502654983800401)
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
 p_id=>wwv_flow_imp.id(531151406546500413)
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
 p_id=>wwv_flow_imp.id(160991818564349659)
,p_button_sequence=>130
,p_button_plug_id=>wwv_flow_imp.id(531151406546500413)
,p_button_name=>'SAVE'
,p_button_action=>'REDIRECT_URL'
,p_button_template_options=>'#DEFAULT#:t-Button--iconLeft:t-Button--hoverIconPush'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>unistr('Salvar Altera\00E7\00E3o')
,p_button_redirect_url=>'javascript:saveButton(''SAVE'');'
,p_icon_css_classes=>'fa-plus-circle'
,p_button_cattributes=>'style="float:right;"'
,p_grid_new_row=>'Y'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(160991012388349658)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(431502654983800401)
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
 p_id=>wwv_flow_imp.id(160990591111349658)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(431502654983800401)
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
 p_id=>wwv_flow_imp.id(161013802215349689)
,p_branch_name=>'Go To Page 102'
,p_branch_action=>'f?p=&APP_ID.:102:&SESSION.::&DEBUG.:102:P102_ID_BENEFICIARIO:&P101_ID_BENEFICIARIO.&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_when_button_id=>wwv_flow_imp.id(160991012388349658)
,p_branch_sequence=>20
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(161013350648349689)
,p_branch_name=>'Go To Page 100'
,p_branch_action=>'f?p=&APP_ID.:100:&SESSION.::&DEBUG.::P100_ID_BENEFICIARIO:&P101_ID_BENEFICIARIO.&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'BEFORE_VALIDATION'
,p_branch_type=>'REDIRECT_URL'
,p_branch_when_button_id=>wwv_flow_imp.id(160990591111349658)
,p_branch_sequence=>10
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(251352769467842470)
,p_name=>'P101_DSP_WHATSAPP'
,p_item_sequence=>90
,p_item_plug_id=>wwv_flow_imp.id(531151406546500413)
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
 p_id=>wwv_flow_imp.id(272601719533340306)
,p_name=>'P101_DSP_CELULAR_BENEFICIARIO'
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_imp.id(531151406546500413)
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
 p_id=>wwv_flow_imp.id(272602021198340310)
,p_name=>'P101_DSP_TELEFONE_BENEFICIARIO'
,p_item_sequence=>100
,p_item_plug_id=>wwv_flow_imp.id(531151406546500413)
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
' WHERE ID = :P101_ID_BENEFICIARIO), ''SEM TELEFONE'') ',
'FROM DUAL'))
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(272602203731340311)
,p_name=>'P101_DSP_EMAIL_BENEFICIARIO'
,p_item_sequence=>110
,p_item_plug_id=>wwv_flow_imp.id(531151406546500413)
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
 p_id=>wwv_flow_imp.id(410310156091093866)
,p_name=>'P101_PERIODO'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(531151406546500413)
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
 p_id=>wwv_flow_imp.id(410310609707093869)
,p_name=>'P101_DIA_SEMANA'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(531151406546500413)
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
 p_id=>wwv_flow_imp.id(410310995665093869)
,p_name=>'P101_PROFISSIONAL_SEXO_SOLICITADO'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(531151406546500413)
,p_prompt=>unistr('Prefer\00EAncia de g\00EAnero para atendimento')
,p_display_as=>'NATIVE_SELECT_LIST'
,p_named_lov=>'LOV_SEXO_PROFISSIONAL'
,p_lov=>'.'||wwv_flow_imp.id(405041734985258674)||'.'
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
 p_id=>wwv_flow_imp.id(410311404878093871)
,p_name=>'P101_ID_CANAL_CONTATO'
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(531151406546500413)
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
 p_id=>wwv_flow_imp.id(410311743214093872)
,p_name=>'P101_OUTRO_TELEFONE'
,p_item_sequence=>120
,p_item_plug_id=>wwv_flow_imp.id(531151406546500413)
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
 p_id=>wwv_flow_imp.id(431504955578800404)
,p_name=>'P101_ID_BENEFICIARIO'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(431502583727800401)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(160997170615349673)
,p_validation_name=>'VLD-P101_PROFISSIONAL_SEXO_SOLICITADO'
,p_validation_sequence=>10
,p_validation=>'P101_PROFISSIONAL_SEXO_SOLICITADO'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>unistr('Obrigat\00F3rio selecionar o Atendimento')
,p_always_execute=>'Y'
,p_when_button_pressed=>wwv_flow_imp.id(160991012388349658)
,p_associated_item=>wwv_flow_imp.id(410310995665093869)
,p_error_display_location=>'INLINE_WITH_FIELD'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(160997573346349673)
,p_validation_name=>'VLD-P101_DIA_SEMANA'
,p_validation_sequence=>20
,p_validation=>'P101_DIA_SEMANA'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>unistr('Obrigat\00F3rio selecionar o dia para Atendimento')
,p_always_execute=>'Y'
,p_when_button_pressed=>wwv_flow_imp.id(160991012388349658)
,p_associated_item=>wwv_flow_imp.id(410310609707093869)
,p_error_display_location=>'INLINE_WITH_FIELD'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(160997956632349673)
,p_validation_name=>'VLD-P101_PERIODO'
,p_validation_sequence=>30
,p_validation=>'P101_PERIODO'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>unistr('Obrigat\00F3rio selecionar o per\00EDodo para o Atendimento')
,p_always_execute=>'Y'
,p_when_button_pressed=>wwv_flow_imp.id(160991012388349658)
,p_error_display_location=>'INLINE_WITH_FIELD'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(160998405358349674)
,p_validation_name=>'VLD-P101_ID_CANAL_CONTATO'
,p_validation_sequence=>40
,p_validation=>'P101_ID_CANAL_CONTATO'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>unistr('Obrigat\00F3rio selecionar a maneira de retornarmos com sua solicita\00E7\00E3o')
,p_always_execute=>'Y'
,p_when_button_pressed=>wwv_flow_imp.id(160991012388349658)
,p_associated_item=>wwv_flow_imp.id(410311404878093871)
,p_error_display_location=>'INLINE_WITH_FIELD'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(160995550388349671)
,p_validation_name=>'VLD_DSP_WHATSAPP'
,p_validation_sequence=>50
,p_validation=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'  --',
'    IF REPLACE(REPLACE(REPLACE(REPLACE(:P101_DSP_WHATSAPP, ''(''), '' ''), '')''), ''-'') IS NULL AND :P101_ID_CANAL_CONTATO = 8 THEN',
'        RETURN FALSE;',
'    END IF;',
'    --',
'END;'))
,p_validation2=>'PLSQL'
,p_validation_type=>'FUNC_BODY_RETURNING_BOOLEAN'
,p_error_message=>unistr('Obrigat\00F3rio ter o whatsapp no seu cadastro.')
,p_when_button_pressed=>wwv_flow_imp.id(160991012388349658)
,p_associated_item=>wwv_flow_imp.id(251352769467842470)
,p_error_display_location=>'INLINE_WITH_FIELD'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(160996005274349671)
,p_validation_name=>'VLD_DSP_CELULAR'
,p_validation_sequence=>60
,p_validation=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'  --',
'    IF REPLACE(REPLACE(REPLACE(REPLACE(:P101_DSP_CELULAR_BENEFICIARIO, ''(''), '' ''), '')''), ''-'') IS NULL AND :P101_ID_CANAL_CONTATO = 15 THEN',
'        RETURN FALSE;',
'    END IF;',
'    --',
'END;'))
,p_validation2=>'PLSQL'
,p_validation_type=>'FUNC_BODY_RETURNING_BOOLEAN'
,p_error_message=>unistr('Obrigat\00F3rio ter o n\00FAmero de celular no seu cadastro.')
,p_when_button_pressed=>wwv_flow_imp.id(160991012388349658)
,p_associated_item=>wwv_flow_imp.id(272601719533340306)
,p_error_display_location=>'INLINE_WITH_FIELD'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(160996760203349672)
,p_validation_name=>'VLD_DSP_TELEFONE_CONTATO'
,p_validation_sequence=>70
,p_validation=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'  --',
'    IF REPLACE(REPLACE(REPLACE(REPLACE(:P101_DSP_TELEFONE_BENEFICIARIO, ''(''), '' ''), '')''), ''-'') IS NULL AND :P101_ID_CANAL_CONTATO = 9 THEN',
'        RETURN FALSE;',
'    END IF;',
'    --',
'END;'))
,p_validation2=>'PLSQL'
,p_validation_type=>'FUNC_BODY_RETURNING_BOOLEAN'
,p_error_message=>unistr('Obrigat\00F3rio ter o n\00FAmero de telefone no seu cadastro.')
,p_when_button_pressed=>wwv_flow_imp.id(160991012388349658)
,p_associated_item=>wwv_flow_imp.id(272602021198340310)
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(160996428690349672)
,p_validation_name=>'VLD_DSP_EMAIL'
,p_validation_sequence=>80
,p_validation=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'  --',
'    IF :P101_DSP_EMAIL_BENEFICIARIO IS NULL AND :P101_ID_CANAL_CONTATO = 10 THEN',
'        RETURN FALSE;',
'    END IF;',
'    --',
'END;'))
,p_validation2=>'PLSQL'
,p_validation_type=>'FUNC_BODY_RETURNING_BOOLEAN'
,p_error_message=>unistr('Obrigat\00F3rio ter o email no seu cadastro.')
,p_when_button_pressed=>wwv_flow_imp.id(160991012388349658)
,p_associated_item=>wwv_flow_imp.id(272602203731340311)
,p_error_display_location=>'INLINE_WITH_FIELD'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(160998814996349674)
,p_validation_name=>'VLD-P101_OUTRO_TELEFONE'
,p_validation_sequence=>90
,p_validation=>'P101_OUTRO_TELEFONE'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>unistr('Obrigat\00F3rio preencher o outro n\00FAmero para contato.')
,p_always_execute=>'Y'
,p_validation_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'IF :P101_ID_CANAL_CONTATO = 11 THEN',
' RETURN TRUE;',
'END IF;'))
,p_validation_condition2=>'PLSQL'
,p_validation_condition_type=>'FUNCTION_BODY'
,p_when_button_pressed=>wwv_flow_imp.id(160991012388349658)
,p_associated_item=>wwv_flow_imp.id(410311743214093872)
,p_error_display_location=>'INLINE_WITH_FIELD'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(161009110273349686)
,p_name=>'AD_PERIODO_CHECKBOX'
,p_event_sequence=>30
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P101_PERIODO'
,p_condition_element=>'P101_PERIODO'
,p_triggering_condition_type=>'IN_LIST'
,p_triggering_expression=>unistr('Todos os Per\00EDodos')
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(161009561139349686)
,p_event_id=>wwv_flow_imp.id(161009110273349686)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attribute_01=>wwv_flow_string.join(wwv_flow_t_varchar2(
'$(''#P101_PERIODO_0'').prop(''checked'', false);',
'$(''#P101_PERIODO_1'').prop(''checked'', false);',
'$(''#P101_PERIODO_2'').prop(''checked'', false);',
'',
'$(''#P101_PERIODO_0:not(:checked)'').prop(''disabled'', true);',
'$(''#P101_PERIODO_1:not(:checked)'').prop(''disabled'', true);',
'$(''#P101_PERIODO_2:not(:checked)'').prop(''disabled'', true);'))
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(161010058238349686)
,p_event_id=>wwv_flow_imp.id(161009110273349686)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attribute_01=>'apex.item("P101_PERIODO").enable();'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(161007651093349685)
,p_name=>'AD_DIA_SEMANA_CHECKBOX'
,p_event_sequence=>40
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P101_DIA_SEMANA'
,p_condition_element=>'P101_DIA_SEMANA'
,p_triggering_condition_type=>'IN_LIST'
,p_triggering_expression=>'8'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(161008209196349685)
,p_event_id=>wwv_flow_imp.id(161007651093349685)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attribute_01=>wwv_flow_string.join(wwv_flow_t_varchar2(
'$(''#P101_DIA_SEMANA_0'').prop(''checked'', false);',
'$(''#P101_DIA_SEMANA_1'').prop(''checked'', false);',
'$(''#P101_DIA_SEMANA_2'').prop(''checked'', false);',
'$(''#P101_DIA_SEMANA_3'').prop(''checked'', false);',
'$(''#P101_DIA_SEMANA_4'').prop(''checked'', false);',
'$(''#P101_DIA_SEMANA_5'').prop(''checked'', false);',
'',
'$(''#P101_DIA_SEMANA_0:not(:checked)'').prop(''disabled'', true);',
'$(''#P101_DIA_SEMANA_1:not(:checked)'').prop(''disabled'', true);',
'$(''#P101_DIA_SEMANA_2:not(:checked)'').prop(''disabled'', true);',
'$(''#P101_DIA_SEMANA_3:not(:checked)'').prop(''disabled'', true);',
'$(''#P101_DIA_SEMANA_4:not(:checked)'').prop(''disabled'', true);',
'$(''#P101_DIA_SEMANA_5:not(:checked)'').prop(''disabled'', true);'))
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(161008674762349686)
,p_event_id=>wwv_flow_imp.id(161007651093349685)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attribute_01=>'apex.item("P101_DIA_SEMANA").enable();'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(161006756077349684)
,p_name=>'AD_CHECKBOX_COMPLEMENTO'
,p_event_sequence=>50
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexbeforepagesubmit'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(161007249663349684)
,p_event_id=>wwv_flow_imp.id(161006756077349684)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attribute_01=>wwv_flow_string.join(wwv_flow_t_varchar2(
'apex.item("P101_PERIODO").enable();',
'apex.item("P101_DIA_SEMANA").enable();',
''))
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(160999861255349676)
,p_name=>'AD_ID_CANAL_CONTATO_NULL'
,p_event_sequence=>60
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P101_ID_CANAL_CONTATO'
,p_condition_element=>'P101_ID_CANAL_CONTATO'
,p_triggering_condition_type=>'NULL'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(161000390742349676)
,p_event_id=>wwv_flow_imp.id(160999861255349676)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P101_DSP_CELULAR_BENEFICIARIO,P101_DSP_TELEFONE_BENEFICIARIO,P101_DSP_EMAIL_BENEFICIARIO,P101_OUTRO_TELEFONE,P101_DSP_WHATSAPP'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(161005361393349683)
,p_name=>'AD_ID_CANAL_CONTATO_WHATSAPP'
,p_event_sequence=>70
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P101_ID_CANAL_CONTATO'
,p_condition_element=>'P101_ID_CANAL_CONTATO'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'8'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(161006349229349683)
,p_event_id=>wwv_flow_imp.id(161005361393349683)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P101_DSP_WHATSAPP'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(161005902328349683)
,p_event_id=>wwv_flow_imp.id(161005361393349683)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P101_DSP_TELEFONE_BENEFICIARIO,P101_DSP_EMAIL_BENEFICIARIO,P101_OUTRO_TELEFONE,P101_DSP_CELULAR_BENEFICIARIO'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(161010490077349687)
,p_name=>'AD_ID_CANAL_CONTATO_CELULAR'
,p_event_sequence=>80
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P101_ID_CANAL_CONTATO'
,p_condition_element=>'P101_ID_CANAL_CONTATO'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'15'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(161010966365349687)
,p_event_id=>wwv_flow_imp.id(161010490077349687)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P101_DSP_CELULAR_BENEFICIARIO'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(161011508395349687)
,p_event_id=>wwv_flow_imp.id(161010490077349687)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P101_DSP_TELEFONE_BENEFICIARIO,P101_DSP_EMAIL_BENEFICIARIO,P101_OUTRO_TELEFONE,P101_DSP_WHATSAPP'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(161003966093349682)
,p_name=>'AD_ID_CANAL_CONTATO_TELEFONE'
,p_event_sequence=>90
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P101_ID_CANAL_CONTATO'
,p_condition_element=>'P101_ID_CANAL_CONTATO'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'9'
,p_bind_type=>'live'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(161004520311349682)
,p_event_id=>wwv_flow_imp.id(161003966093349682)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P101_DSP_TELEFONE_BENEFICIARIO'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(161004936267349682)
,p_event_id=>wwv_flow_imp.id(161003966093349682)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P101_DSP_CELULAR_BENEFICIARIO,P101_DSP_EMAIL_BENEFICIARIO,P101_OUTRO_TELEFONE,P101_DSP_WHATSAPP'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(161002593295349680)
,p_name=>'AD_ID_CANAL_CONTATO_EMAIL'
,p_event_sequence=>100
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P101_ID_CANAL_CONTATO'
,p_condition_element=>'P101_ID_CANAL_CONTATO'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'10'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(161003122263349680)
,p_event_id=>wwv_flow_imp.id(161002593295349680)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P101_DSP_EMAIL_BENEFICIARIO'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(161003588023349680)
,p_event_id=>wwv_flow_imp.id(161002593295349680)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P101_DSP_CELULAR_BENEFICIARIO,P101_DSP_TELEFONE_BENEFICIARIO,P101_OUTRO_TELEFONE,P101_DSP_WHATSAPP'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(161011909673349688)
,p_name=>'AD_ID_CANAL_CONTATO_OUTROS'
,p_event_sequence=>110
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P101_ID_CANAL_CONTATO'
,p_condition_element=>'P101_ID_CANAL_CONTATO'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'11'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(161012393986349688)
,p_event_id=>wwv_flow_imp.id(161011909673349688)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P101_OUTRO_TELEFONE'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(161012886244349688)
,p_event_id=>wwv_flow_imp.id(161011909673349688)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P101_DSP_CELULAR_BENEFICIARIO,P101_DSP_TELEFONE_BENEFICIARIO,P101_DSP_EMAIL_BENEFICIARIO,P101_DSP_WHATSAPP'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(161001688004349679)
,p_name=>unistr('Mostrar Bot\00E3o se Alterei o campo')
,p_event_sequence=>130
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P101_DSP_WHATSAPP,P101_DSP_CELULAR_BENEFICIARIO,P101_DSP_TELEFONE_BENEFICIARIO,P101_DSP_EMAIL_BENEFICIARIO'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'keydown'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(161002172374349679)
,p_event_id=>wwv_flow_imp.id(161001688004349679)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_name=>unistr('Mostrar Bot\00E3o SAVE')
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'BUTTON'
,p_affected_button_id=>wwv_flow_imp.id(160991818564349659)
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(161000818561349677)
,p_name=>unistr('Esconder Bot\00E3o de Salvar Contato')
,p_event_sequence=>140
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'ready'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(161001284534349678)
,p_event_id=>wwv_flow_imp.id(161000818561349677)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'BUTTON'
,p_affected_button_id=>wwv_flow_imp.id(160991818564349659)
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(160999475135349675)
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
'  INTO :P101_DSP_TELEFONE_BENEFICIARIO,',
'       :P101_DSP_CELULAR_BENEFICIARIO,',
'       :P101_DSP_EMAIL_BENEFICIARIO,',
'       :P101_DSP_WHATSAPP',
'  FROM RMS_CLIENTE_BENEFICIARIO',
' WHERE ID = :P101_ID_BENEFICIARIO;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>41867041932307492
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(160999067095349674)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'SALVAR_ALTERACOES_CONTATO'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    MSG_ VARCHAR2(4000);',
'BEGIN',
' PKG_RMS_CLIENTE.PRC_RMS_CLI_BENEFICIARIO_ALTERACAO(P_ID                                  => :GLOBAL_ID_CLIENTE_BENEFICIARIO,',
'                                                    P_ID_CONTRATO_PLANO                   => :GLOBAL_ID_CONTRATO_PLANO,',
'												    P_ID_BENEFICIARIO_TIPO                => 1,',
'												    P_ID_CLIENTE                          => :GLOBAL_ID_CLIENTE,',
'												    P_NOME                                => NULL,',
'												    P_EMAIL  					          => :P101_DSP_EMAIL_BENEFICIARIO,',
'												    P_CPF 						          => NULL,',
'												    P_CPF_TITULAR 				          => NULL,',
'												    P_RG 						          => NULL,',
'												    P_COD_EXTERNO 			              => NULL,',
'												    P_CELULAR 					          => REGEXP_REPLACE(:P101_DSP_CELULAR_BENEFICIARIO, ''[^[:digit:]]''), ',
'												    P_TELEFONE_FIXO 			          => REGEXP_REPLACE(:P101_DSP_TELEFONE_BENEFICIARIO, ''[^[:digit:]]''),',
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
'                                                    P_WHATSAPP                            => REGEXP_REPLACE(:P101_DSP_WHATSAPP, ''[^[:digit:]]''), ',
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
,p_internal_uid=>41866633892307491
);
wwv_flow_imp.component_end;
end;
/
