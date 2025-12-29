prompt --application/pages/page_00021
begin
--   Manifest
--     PAGE: 00021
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
 p_id=>21
,p_name=>'RMS-TELEMEDICINA-PASSO 2'
,p_alias=>'RMS-TELEMEDICINA-PASSO-2'
,p_page_mode=>'MODAL'
,p_step_title=>'RMS-TELEMEDICINA-PASSO 2'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>wwv_flow_imp.id(251255879017003865)
,p_page_template_options=>'#DEFAULT#'
,p_dialog_height=>'500'
,p_dialog_width=>'1000'
,p_page_component_map=>'17'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(586133083027995751)
,p_plug_name=>'Wizard Progress'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(401048254937715723)
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_list_id=>wwv_flow_imp.id(389522727202409954)
,p_plug_source_type=>'NATIVE_LIST'
,p_list_template_id=>wwv_flow_imp.id(401135012686715776)
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(586133148948995751)
,p_plug_name=>'Passo 2'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(401048254937715723)
,p_plug_display_sequence=>10
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'TEXT',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(586133326789995751)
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
 p_id=>wwv_flow_imp.id(624186224113306381)
,p_plug_name=>'Fields'
,p_region_name=>'RegionCanalPreferencia'
,p_region_template_options=>'#DEFAULT#:margin-top-lg:margin-left-lg:margin-right-lg'
,p_plug_template=>wwv_flow_imp.id(401048254937715723)
,p_plug_display_sequence=>20
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(200152907999718795)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(586133326789995751)
,p_button_name=>'NEXT'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--iconRight:t-Button--hoverIconPush'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>unistr('Pr\00F3ximo')
,p_button_position=>'NEXT'
,p_icon_css_classes=>'fa-arrow-right'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(200153308029718795)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(586133326789995751)
,p_button_name=>'PREVIOUS'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--primary:t-Button--iconLeft:t-Button--hoverIconPush'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'Voltar'
,p_button_position=>'PREVIOUS'
,p_button_execute_validations=>'N'
,p_icon_css_classes=>'fa-arrow-left'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(200159030063718806)
,p_branch_name=>'Go To Page 22'
,p_branch_action=>'f?p=&APP_ID.:22:&SESSION.::&DEBUG.:22:P22_ID_BENEFICIARIO:&P21_ID_BENEFICIARIO.&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_when_button_id=>wwv_flow_imp.id(200152907999718795)
,p_branch_sequence=>20
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(200158561861718806)
,p_branch_name=>'Go To Page 20'
,p_branch_action=>'f?p=&APP_ID.:20:&SESSION.::&DEBUG.::P20_ID_BENEFICIARIO:&P21_ID_BENEFICIARIO.&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'BEFORE_VALIDATION'
,p_branch_type=>'REDIRECT_URL'
,p_branch_when_button_id=>wwv_flow_imp.id(200153308029718795)
,p_branch_sequence=>10
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(586136647948995755)
,p_name=>'P21_ID_BENEFICIARIO'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(586133148948995751)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(586183565093270261)
,p_name=>'P21_TIPO_AGENDAMENTO'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(624186224113306381)
,p_use_cache_before_default=>'NO'
,p_item_default=>'EN'
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(586186409966270264)
,p_name=>'P21_PRESSAO_ALTA'
,p_item_sequence=>100
,p_item_plug_id=>wwv_flow_imp.id(624186224113306381)
,p_prompt=>unistr('Tem press\00E3o alta?')
,p_display_as=>'NATIVE_SELECT_LIST'
,p_named_lov=>'LOV_SIM_NAO'
,p_lov=>'.'||wwv_flow_imp.id(406944670734801002)||'.'
,p_lov_display_null=>'YES'
,p_lov_null_text=>'- Selecione -'
,p_cHeight=>1
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_template_options=>'#DEFAULT#:t-Form-fieldContainer--xlarge'
,p_lov_display_extra=>'YES'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(586186729354270265)
,p_name=>'P21_ASMA_BRONQUITE'
,p_item_sequence=>110
,p_item_plug_id=>wwv_flow_imp.id(624186224113306381)
,p_prompt=>'Tem Asma ou Bronquite?'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_named_lov=>'LOV_SIM_NAO'
,p_lov=>'.'||wwv_flow_imp.id(406944670734801002)||'.'
,p_lov_display_null=>'YES'
,p_lov_null_text=>'- Selecione -'
,p_cHeight=>1
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(586187183666270265)
,p_name=>'P21_GRAVIDA'
,p_item_sequence=>120
,p_item_plug_id=>wwv_flow_imp.id(624186224113306381)
,p_prompt=>unistr('Voc\00EA est\00E1 gr\00E1vida?')
,p_display_as=>'NATIVE_SELECT_LIST'
,p_named_lov=>'LOV_SIM_NAO'
,p_lov=>'.'||wwv_flow_imp.id(406944670734801002)||'.'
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
 p_id=>wwv_flow_imp.id(586187593885270265)
,p_name=>'P21_AMAMENTANDO'
,p_item_sequence=>130
,p_item_plug_id=>wwv_flow_imp.id(624186224113306381)
,p_prompt=>unistr('Voc\00EA est\00E1 amamentando?')
,p_display_as=>'NATIVE_SELECT_LIST'
,p_named_lov=>'LOV_SIM_NAO'
,p_lov=>'.'||wwv_flow_imp.id(406944670734801002)||'.'
,p_lov_display_null=>'YES'
,p_lov_null_text=>'- Selecione -'
,p_cHeight=>1
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(200156943041718804)
,p_validation_name=>'VLD-P21_PRESSAO_ALTA'
,p_validation_sequence=>10
,p_validation=>'P21_PRESSAO_ALTA'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>unistr('Campo Obrigat\00F3rio')
,p_always_execute=>'Y'
,p_when_button_pressed=>wwv_flow_imp.id(200152907999718795)
,p_associated_item=>wwv_flow_imp.id(586186409966270264)
,p_error_display_location=>'INLINE_WITH_FIELD'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(200157413403718805)
,p_validation_name=>'VLD-P21_ASMA_BRONQUITE'
,p_validation_sequence=>20
,p_validation=>'P21_ASMA_BRONQUITE'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>unistr('Campo Obrigat\00F3rio')
,p_always_execute=>'Y'
,p_when_button_pressed=>wwv_flow_imp.id(200152907999718795)
,p_associated_item=>wwv_flow_imp.id(586186729354270265)
,p_error_display_location=>'INLINE_WITH_FIELD'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(200157811565718805)
,p_validation_name=>'VLD-P21_GRAVIDA'
,p_validation_sequence=>30
,p_validation=>'P21_GRAVIDA'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>unistr('Campo Obrigat\00F3rio')
,p_always_execute=>'Y'
,p_when_button_pressed=>wwv_flow_imp.id(200152907999718795)
,p_associated_item=>wwv_flow_imp.id(586187183666270265)
,p_error_display_location=>'INLINE_WITH_FIELD'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(200158141140718805)
,p_validation_name=>'VLD-P21_AMAMENTANDO'
,p_validation_sequence=>40
,p_validation=>'P21_AMAMENTANDO'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>unistr('Campo Obrigat\00F3rio')
,p_always_execute=>'Y'
,p_when_button_pressed=>wwv_flow_imp.id(200152907999718795)
,p_associated_item=>wwv_flow_imp.id(586187593885270265)
,p_error_display_location=>'INLINE_WITH_FIELD'
);
wwv_flow_imp.component_end;
end;
/
