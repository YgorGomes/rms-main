prompt --application/pages/page_00024
begin
--   Manifest
--     PAGE: 00024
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
 p_id=>24
,p_name=>'RMS-PORTAL-BENE-Solicitar agendamento- Passo 1'
,p_alias=>'SOLICITAR-AGENDAMENTO-PASSO-1'
,p_page_mode=>'MODAL'
,p_step_title=>unistr('Formul\00E1rio de agendamento')
,p_autocomplete_on_off=>'OFF'
,p_step_template=>wwv_flow_imp.id(401043125721715713)
,p_page_template_options=>'#DEFAULT#'
,p_dialog_height=>'500'
,p_dialog_width=>'1000'
,p_page_component_map=>'17'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(389635509350492910)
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
 p_id=>wwv_flow_imp.id(389635647750492910)
,p_plug_name=>'Solicitar agendamento- Passo 1'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(401048254937715723)
,p_plug_display_sequence=>10
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'TEXT',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(389635790134492910)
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
 p_id=>wwv_flow_imp.id(437097566378323391)
,p_plug_name=>'Selecione o Paciente para Agendamento'
,p_region_name=>'SelecionePaciente'
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--textContent:t-Region--hiddenOverflow:margin-top-lg'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>30
,p_plug_display_condition_type=>'NEVER'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(461829561278209936)
,p_plug_name=>'Agendamento'
,p_region_template_options=>'#DEFAULT#:t-Region--stacked:t-Region--scrollBody:margin-left-lg:margin-right-lg'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>20
,p_include_in_reg_disp_sel_yn=>'Y'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(389637683034492920)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(389635790134492910)
,p_button_name=>'voltar'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--danger:t-Button--simple:t-Button--iconLeft:t-Button--hoverIconPush'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'Voltar'
,p_button_position=>'CLOSE'
,p_button_alignment=>'RIGHT'
,p_button_redirect_url=>'f?p=&APP_ID.:&P24_PAGERETURN.:&SESSION.::&DEBUG.:::'
,p_icon_css_classes=>' fa-arrow-left'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(389637934788492920)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(389635790134492910)
,p_button_name=>'NEXT'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--danger:t-Button--iconRight:t-Button--hoverIconPush'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>unistr('Pr\00F3ximo')
,p_button_position=>'NEXT'
,p_button_alignment=>'RIGHT'
,p_button_execute_validations=>'N'
,p_icon_css_classes=>'fa-arrow-right'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(389639515988492925)
,p_branch_name=>'Go To Page 25'
,p_branch_action=>'f?p=&APP_ID.:25:&SESSION.::&DEBUG.:25:P25_ID_BENEFICIARIO,P25_TIPO_SOLICITACAO:&P24_ID_BENEFICIARIO.,&P24_TIPO_SOLICITACAO.&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_when_button_id=>wwv_flow_imp.id(389637934788492920)
,p_branch_sequence=>20
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(202270024509046233)
,p_branch_name=>'Go To Page 4'
,p_branch_action=>'f?p=&APP_ID.:4:&SESSION.::&DEBUG.:25::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>30
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(202267581414046209)
,p_name=>'P24_ERROR_MSGG'
,p_item_sequence=>120
,p_item_plug_id=>wwv_flow_imp.id(461829561278209936)
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(220225532553076059)
,p_name=>'P24_PAGERETURN'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(389635647750492910)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(231562617425477027)
,p_name=>'P24_TITULO_PAGINA'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(389635647750492910)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(365271693327584053)
,p_name=>'P24_TIPO_SOLICITACAO'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(461829561278209936)
,p_use_cache_before_default=>'NO'
,p_prompt=>unistr('Tipo de solicita\00E7\00E3o')
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>unistr('STATIC2:M\00E9dicos e Cl\00EDnicas;1,Exames e Laborat\00F3rios;2')
,p_lov_display_null=>'YES'
,p_lov_null_text=>'- Selecione -'
,p_cHeight=>1
,p_colspan=>3
,p_read_only_when=>'P24_READONLY'
,p_read_only_when_type=>'ITEM_IS_NOT_NULL'
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_template_options=>'#DEFAULT#:margin-top-md'
,p_lov_display_extra=>'YES'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(389637349880492918)
,p_name=>'P24_READONLY'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(389635647750492910)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(389666056786693083)
,p_name=>'P24_ESPECIALIDADE'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(461829561278209936)
,p_prompt=>'Especialidades ou exames'
,p_placeholder=>unistr('Digite o C\00F3digo ou Especialidade')
,p_display_as=>'NATIVE_AUTO_COMPLETE'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ESPE.TUSS||'' - ''||REPLACE(ESPE.NOME,''-'')',
'  FROM RMS_ESPECIALIDADE           ESPE,',
'       RMS_ESPECIALIDADE_CATEGORIA ESCA',
' WHERE ESCA.ID = ESPE.ID_ESPECIALIDADE_CATEGORIA',
'   AND ESCA.TIPO_SOLICITACAO = :P24_TIPO_SOLICITACAO',
'   AND EXISTS (SELECT 1',
'                 FROM RMS_PRESTADOR_ESPECIALIDADE PRESP,',
'                      RMS_PRESTADOR               PRES',
'                WHERE ESPE.ID = PRESP.ID_ESPECIALIDADE',
'                  AND PRES.ID = PRESP.ID_PRESTADOR',
'                  AND PRES.STATUS = ''A'')'))
,p_lov_cascade_parent_items=>'P24_TIPO_SOLICITACAO'
,p_ajax_optimize_refresh=>'Y'
,p_cSize=>115
,p_tag_attributes=>'&P24_READONLY.'
,p_begin_on_new_line=>'N'
,p_read_only_when=>'P24_READONLY'
,p_read_only_when_type=>'ITEM_IS_NOT_NULL'
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_template_options=>'#DEFAULT#:margin-top-md'
,p_lov_display_extra=>'YES'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'fetch_on_type', 'Y',
  'match_type', 'CONTAINS_IGNORE',
  'min_chars', '3',
  'use_cache', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(389666425185693085)
,p_name=>'P24_ESCOLHER_CIDADE'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(461829561278209936)
,p_item_default=>'N'
,p_prompt=>unistr('Este Atendimento ser\00E1 no Munic\00EDpio em que Reside?')
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>unistr('STATIC2:Sim;S,N\00E3o;N')
,p_cHeight=>1
,p_read_only_when=>'P24_ID_PRESTADOR'
,p_read_only_when_type=>'ITEM_IS_NOT_NULL'
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_template_options=>'#DEFAULT#:margin-left-lg:margin-right-lg'
,p_lov_display_extra=>'NO'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(389666818775693086)
,p_name=>'P24_DSP_UF'
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(461829561278209936)
,p_use_cache_before_default=>'NO'
,p_prompt=>'Estado'
,p_placeholder=>'Digite o Estado'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_tag_attributes=>'readonly'
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_template_options=>'#DEFAULT#'
,p_protection_level=>'S'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(389667257610693086)
,p_name=>'P24_UF'
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_imp.id(461829561278209936)
,p_prompt=>'Estado'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT DISTINCT ESTADO_IBGE DISPLAY,',
'       ESTADO_IBGE          RETURN',
'  FROM CRM_ESTADO_DISTRITO_IBGE',
'ORDER BY ESTADO_IBGE;'))
,p_lov_display_null=>'YES'
,p_lov_null_text=>'- Seleciona o Estado -'
,p_cHeight=>1
,p_tag_attributes=>'&P24_READONLY.'
,p_begin_on_new_line=>'N'
,p_begin_on_new_field=>'N'
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_template_options=>'#DEFAULT#:margin-left-lg'
,p_lov_display_extra=>'NO'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(389667625793693086)
,p_name=>'P24_DSP_CIDADE'
,p_item_sequence=>90
,p_item_plug_id=>wwv_flow_imp.id(461829561278209936)
,p_prompt=>'Cidade'
,p_placeholder=>'Digite a Cidade'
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
 p_id=>wwv_flow_imp.id(389668007731693087)
,p_name=>'P24_CIDADE'
,p_item_sequence=>100
,p_item_plug_id=>wwv_flow_imp.id(461829561278209936)
,p_prompt=>unistr('Munic\00EDpio')
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT DISTINCT DISTRITO_IBGE DISPLAY,',
'       DISTRITO_IBGE          RETURN',
'  FROM CRM_ESTADO_DISTRITO_IBGE',
' WHERE ESTADO_IBGE = :P24_UF',
'ORDER BY DISTRITO_IBGE'))
,p_lov_display_null=>'YES'
,p_lov_null_text=>'- Selecione a Cidade -'
,p_lov_cascade_parent_items=>'P24_UF'
,p_ajax_optimize_refresh=>'Y'
,p_cHeight=>1
,p_begin_on_new_line=>'N'
,p_begin_on_new_field=>'N'
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(389668422162693088)
,p_name=>'P24_BAIRRO'
,p_item_sequence=>110
,p_item_plug_id=>wwv_flow_imp.id(461829561278209936)
,p_prompt=>'Bairro'
,p_placeholder=>'Digite o Bairro'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_cMaxlength=>30
,p_tag_attributes=>'&P24_READONLY.'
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
 p_id=>wwv_flow_imp.id(389671910482815797)
,p_name=>'P24_RETORNO'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(461829561278209936)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(389672339976815798)
,p_name=>'P24_OUT_NUM_PROTOCOLO'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(437097566378323391)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(389672775789815798)
,p_name=>'P24_MENSAGEM'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(437097566378323391)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(389673132060815798)
,p_name=>'P24_NUM_PROTOCOLO'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(437097566378323391)
,p_prompt=>unistr('N\00BA Protocolo')
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_tag_attributes=>'readonly'
,p_display_when=>'P24_ID'
,p_display_when_type=>'ITEM_IS_NOT_NULL'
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
 p_id=>wwv_flow_imp.id(389673591539815798)
,p_name=>'P24_STATUS'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(437097566378323391)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(389673953268815799)
,p_name=>'P24_ID'
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(437097566378323391)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(389674342424815799)
,p_name=>'P24_ID_BENEFICIARIO'
,p_item_sequence=>140
,p_item_plug_id=>wwv_flow_imp.id(461829561278209936)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(389674773404815799)
,p_name=>'P24_ID_PRESTADOR_ESPECIALIDADE'
,p_item_sequence=>90
,p_item_plug_id=>wwv_flow_imp.id(437097566378323391)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(389902556671812842)
,p_name=>'P24_ID_PRESTADOR'
,p_item_sequence=>100
,p_item_plug_id=>wwv_flow_imp.id(437097566378323391)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(365272687339584063)
,p_validation_name=>'VLD-P24_TIPO_SOLICITACAO'
,p_validation_sequence=>10
,p_validation=>'P24_TIPO_SOLICITACAO'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>unistr('Obrigat\00F3rio preencher o Tipo de solicita\00E7\00E3o ')
,p_always_execute=>'Y'
,p_when_button_pressed=>wwv_flow_imp.id(389637934788492920)
,p_associated_item=>wwv_flow_imp.id(365271693327584053)
,p_error_display_location=>'INLINE_WITH_FIELD'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(389463754976732234)
,p_validation_name=>'VLD-P24_ESPECIALIDADE'
,p_validation_sequence=>20
,p_validation=>'P24_ESPECIALIDADE'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>unistr('Obrigat\00F3rio preencher a Especialidade/Exame')
,p_always_execute=>'Y'
,p_when_button_pressed=>wwv_flow_imp.id(389637934788492920)
,p_associated_item=>wwv_flow_imp.id(389666056786693083)
,p_error_display_location=>'INLINE_WITH_FIELD'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(389902977903812846)
,p_validation_name=>'VLD-EXISTE-ESPECIALIDADE'
,p_validation_sequence=>30
,p_validation=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT 1',
'  FROM RMS_ESPECIALIDADE ESPE',
' WHERE TUSS||'' - ''||REPLACE(NOME,''-'') = :P24_ESPECIALIDADE',
'   AND STATUS = ''A'''))
,p_validation_type=>'EXISTS'
,p_error_message=>unistr('Especialidade/Exame n\00E3o existe, favor verificar')
,p_when_button_pressed=>wwv_flow_imp.id(389637934788492920)
,p_associated_item=>wwv_flow_imp.id(389666056786693083)
,p_error_display_location=>'INLINE_WITH_FIELD'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(370411961680856727)
,p_validation_name=>'VLD-UF-NOT-NULL'
,p_validation_sequence=>40
,p_validation=>'P24_UF'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>unistr('Obrigat\00F3rio selecionar o Estado')
,p_always_execute=>'Y'
,p_validation_condition=>'P24_ESCOLHER_CIDADE'
,p_validation_condition2=>'N'
,p_validation_condition_type=>'VAL_OF_ITEM_IN_COND_EQ_COND2'
,p_when_button_pressed=>wwv_flow_imp.id(389637934788492920)
,p_associated_item=>wwv_flow_imp.id(389667257610693086)
,p_error_display_location=>'INLINE_WITH_FIELD'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(370412051238856728)
,p_validation_name=>'VLD-CIDADE-NOT-NULL'
,p_validation_sequence=>50
,p_validation=>'P24_CIDADE'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>unistr('Obrigat\00F3rio selecionar a Cidade')
,p_always_execute=>'Y'
,p_validation_condition=>'P24_ESCOLHER_CIDADE'
,p_validation_condition2=>'N'
,p_validation_condition_type=>'VAL_OF_ITEM_IN_COND_EQ_COND2'
,p_when_button_pressed=>wwv_flow_imp.id(389637934788492920)
,p_associated_item=>wwv_flow_imp.id(389668007731693087)
,p_error_display_location=>'INLINE_WITH_FIELD'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(389828031375835658)
,p_name=>'AD_DADOS_BENEFICIARIO'
,p_event_sequence=>10
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P24_ID_BENEFICIARIO'
,p_condition_element=>'P24_ID_BENEFICIARIO'
,p_triggering_condition_type=>'NOT_NULL'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(389828416294835664)
,p_event_id=>wwv_flow_imp.id(389828031375835658)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_SET_VALUE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P24_ESCOLHER_CIDADE'
,p_attribute_01=>'STATIC_ASSIGNMENT'
,p_attribute_02=>'S'
,p_attribute_09=>'N'
,p_wait_for_result=>'Y'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(389675110532819031)
,p_name=>'AD_ATENDIDO_MESMO_MUNICIPIO'
,p_event_sequence=>20
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P24_ESCOLHER_CIDADE'
,p_condition_element=>'P24_ESCOLHER_CIDADE'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'S'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(389676027256819034)
,p_event_id=>wwv_flow_imp.id(389675110532819031)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_CLEAR'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P24_DSP_CIDADE,P24_DSP_UF,P24_BAIRRO'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(390652535505290622)
,p_event_id=>wwv_flow_imp.id(389675110532819031)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_CLEAR'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P24_UF,P24_CIDADE,P24_BAIRRO'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(389675526646819034)
,p_event_id=>wwv_flow_imp.id(389675110532819031)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P24_DSP_UF,P24_DSP_CIDADE'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(389676592716819035)
,p_event_id=>wwv_flow_imp.id(389675110532819031)
,p_event_result=>'FALSE'
,p_action_sequence=>20
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P24_UF,P24_CIDADE'
,p_attribute_01=>'N'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(389677073366819035)
,p_event_id=>wwv_flow_imp.id(389675110532819031)
,p_event_result=>'TRUE'
,p_action_sequence=>30
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P24_UF,P24_CIDADE'
,p_attribute_01=>'N'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(389677598896819035)
,p_event_id=>wwv_flow_imp.id(389675110532819031)
,p_event_result=>'FALSE'
,p_action_sequence=>30
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P24_DSP_CIDADE,P24_DSP_UF'
,p_attribute_01=>'N'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(389678064576819036)
,p_event_id=>wwv_flow_imp.id(389675110532819031)
,p_event_result=>'TRUE'
,p_action_sequence=>40
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_EXECUTE_PLSQL_CODE'
,p_attribute_01=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'	IF :P24_ID_PRESTADOR  IS NOT NULL THEN',
'	SELECT UF,',
'				 CIDADE,',
'				 BAIRRO',
'		INTO :P24_DSP_UF,',
'				 :P24_DSP_CIDADE,',
'				 :P24_BAIRRO			 ',
'		FROM RMS_PRESTADOR',
'	 WHERE ID = :P24_ID_PRESTADOR; ',
'	ELSE',
'		SELECT CLBE.UF,',
'				 CLBE.CIDADE,',
'				 CLBE.BAIRRO',
'		INTO :P24_DSP_UF,',
'				 :P24_DSP_CIDADE,',
'				 :P24_BAIRRO',
'		FROM RMS_CLIENTE_BENEFICIARIO CLBE',
'	 WHERE CLBE.ID = :P24_ID_BENEFICIARIO;	',
'	END IF;   ',
'EXCEPTION WHEN OTHERS THEN',
' NULL;',
'END;'))
,p_attribute_02=>'P24_ID_BENEFICIARIO'
,p_attribute_03=>'P24_DSP_UF,P24_DSP_CIDADE,P24_BAIRRO'
,p_attribute_04=>'N'
,p_attribute_05=>'PLSQL'
,p_wait_for_result=>'Y'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(370411696725856724)
,p_name=>'AD-HIDDEN-ESCOLHER_ENDERECO'
,p_event_sequence=>30
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P24_ESCOLHER_CIDADE'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
,p_display_when_type=>'ITEM_IS_NOT_NULL'
,p_display_when_cond=>'P24_ID_PRESTADOR'
,p_da_event_comment=>unistr('Caso o Prestador venha selecionado esconde o item para que seja preenchido o Endere\00E7o do Prestador')
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(370411811740856725)
,p_event_id=>wwv_flow_imp.id(370411696725856724)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P24_ESCOLHER_CIDADE'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(202267653880046210)
,p_name=>'VLD_PROTOCOLO_DUPLICADO'
,p_event_sequence=>40
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'ready'
,p_display_when_type=>'ITEM_IS_NOT_NULL'
,p_display_when_cond=>'P24_ERROR_MSGG'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(202269790336046231)
,p_event_id=>wwv_flow_imp.id(202267653880046210)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attribute_01=>wwv_flow_string.join(wwv_flow_t_varchar2(
'var mensagem = apex.item( "P24_ERROR_MSGG" ).getValue();',
'',
'Swal.fire({',
'  icon: "error",',
'  title: mensagem,',
'  allowOutsideClick: false',
'}).then((result) => {',
'  if (result.isConfirmed) {',
'    ',
'    apex.submit("Go To Page 4");',
'  }',
'});',
''))
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(202268006272046213)
,p_event_id=>wwv_flow_imp.id(202267653880046210)
,p_event_result=>'TRUE'
,p_action_sequence=>40
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_EXECUTE_PLSQL_CODE'
,p_attribute_01=>':P24_ERROR_MSGG := null;'
,p_attribute_02=>'P24_ERROR_MSGG'
,p_attribute_03=>'P24_ERROR_MSGG'
,p_attribute_04=>'N'
,p_attribute_05=>'PLSQL'
,p_wait_for_result=>'Y'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(202267151230046205)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'PRC_VLD_PROTOCOCO_DUPLICADO'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    V_COUNT NUMBER;',
'    V_NOME VARCHAR2(255);',
'BEGIN',
'    ',
'    SELECT NOME ',
'    INTO V_NOME',
'    FROM RMS_ESPECIALIDADE',
'    WHERE ID = :P52_ID_ESPECIALIDADE;',
'',
'    SELECT COUNT(1)',
'    INTO V_COUNT',
'    FROM RMS_ESPECIALIDADE ESPE,',
'         CRM_PROTOCOLO     PROT  ',
'    WHERE ESPE.ID = PROT.ID_ESPECIALIDADE',
'      AND ESPE.ID = :P52_ID_ESPECIALIDADE  ',
'      AND PROT.ID_BENEFICIARIO = :P24_ID_BENEFICIARIO',
'      AND ID_CRM_STATUS IN (5, 18, 7, 14, 6); ',
'    ',
'    IF V_COUNT >= 1 THEN',
unistr('        APEX_UTIL.SET_SESSION_STATE(''P24_ERROR_MSGG'', ''Voc\00EA j\00E1 possui uma solicita\00E7\00E3o aberta para '' || V_NOME || ''. Aguarde a finaliza\00E7\00E3o antes de abrir uma nova.'');'),
'    END IF;',
'END;',
'',
'',
'  '))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>83134718027004022
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(389902659055812843)
,p_process_sequence=>20
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'PRC_CARREGA_ESPECIALIDADE'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'',
' IF :P24_ID_PRESTADOR_ESPECIALIDADE IS NOT NULL THEN',
'',
' SELECT ESPE.TUSS||'' - ''||REPLACE(ESPE.NOME,''-'')',
'   INTO :P24_ESPECIALIDADE',
'   FROM RMS_ESPECIALIDADE ESPE',
'  WHERE ESPE.STATUS = ''A''',
'    AND ESPE.ID = (SELECT PE.ID_ESPECIALIDADE',
'  		     FROM RMS_PRESTADOR_ESPECIALIDADE PE',
'		    WHERE PE.ID = :P24_ID_PRESTADOR_ESPECIALIDADE);',
'  ',
'  IF :P24_RETORNO IS NOT NULL THEN',
'    :P24_READONLY := ''readonly="readonly"'';',
'  END IF;',
'  ',
' END IF; ',
' ',
'EXCEPTION WHEN OTHERS THEN',
' :P24_ESPECIALIDADE := NULL;',
'END;	',
'',
'BEGIN',
' IF :P24_TIPO_SOLICITACAO = 1',
' THEN',
'   :P24_TITULO_PAGINA := ''Agendamento de consulta'';',
'ELSIF :P24_TIPO_SOLICITACAO = 2',
'  THEN',
'   :P24_TITULO_PAGINA := ''Agendamento de exame'';',
' END IF;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>270770225852770660
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(365272845779584065)
,p_process_sequence=>30
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'PRC_APAGA_ARQUIVOS_TEMP'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'/*APAGA TABELA TEMPORARIA*/',
'BEGIN',
'    DELETE RMS_PORTA_ARQUIVO_TEMP ',
'     WHERE USUARIO = :GLOBAL_APP_USER ',
'       AND SESSAO = :APP_SESSION;',
'EXCEPTION ',
'    WHEN OTHERS THEN',
'         NULL;',
'END;     '))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>246140412576541882
);
wwv_flow_imp.component_end;
end;
/
