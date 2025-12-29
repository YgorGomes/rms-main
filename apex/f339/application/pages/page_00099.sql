prompt --application/pages/page_00099
begin
--   Manifest
--     PAGE: 00099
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
 p_id=>99
,p_name=>unistr('RMS-PORTAL-BENE-Solicitar or\00E7amento')
,p_alias=>unistr('RMS-PORTAL-BENE-SOLICITAR-OR\00C7AMENTO-PASSO1')
,p_page_mode=>'MODAL'
,p_step_title=>unistr('Solicitar Or\00E7amento')
,p_autocomplete_on_off=>'OFF'
,p_step_template=>wwv_flow_imp.id(401043125721715713)
,p_page_template_options=>'#DEFAULT#'
,p_dialog_height=>'500'
,p_dialog_width=>'1000'
,p_page_component_map=>'17'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(431464464538783384)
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
 p_id=>wwv_flow_imp.id(431464602938783384)
,p_plug_name=>unistr('Solicitar Or\00E7amento - Passo 1')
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
 p_id=>wwv_flow_imp.id(431464745322783384)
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
 p_id=>wwv_flow_imp.id(478926521566613865)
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
 p_id=>wwv_flow_imp.id(503658516466500410)
,p_plug_name=>unistr('Or\00E7amento')
,p_region_template_options=>'#DEFAULT#:t-Region--stacked:t-Region--scrollBody:margin-left-lg:margin-right-lg'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>20
,p_include_in_reg_disp_sel_yn=>'Y'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(160969961326332678)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(431464745322783384)
,p_button_name=>'voltar'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--danger:t-Button--simple:t-Button--iconLeft:t-Button--hoverIconPush'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'Voltar'
,p_button_position=>'CLOSE'
,p_button_redirect_url=>'f?p=&APP_ID.:97:&SESSION.::&DEBUG.:::'
,p_icon_css_classes=>' fa-arrow-left'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(160969618576332677)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(431464745322783384)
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
 p_id=>wwv_flow_imp.id(160979219653332691)
,p_branch_name=>'Go To Page 100'
,p_branch_action=>'f?p=&APP_ID.:100:&SESSION.::&DEBUG.:100:P100_ID_BENEFICIARIO,P100_TIPO_SOLICITACAO:&P99_ID_BENEFICIARIO.,&P99_TIPO_SOLICITACAO.&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_when_button_id=>wwv_flow_imp.id(160969618576332677)
,p_branch_sequence=>20
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(207037562170377584)
,p_branch_name=>'Go To Page 97'
,p_branch_action=>'f?p=&APP_ID.:97:&SESSION.::&DEBUG.:100::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>30
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(154028422306057096)
,p_name=>'P99_CATEGORIA'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(503658516466500410)
,p_item_default=>'P50_TIPO_CATEGORIA'
,p_item_default_type=>'ITEM'
,p_prompt=>'Categoria'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT DESCRICAO,',
'       ID',
'  FROM RMS_ESPECIALIDADE_CATEGORIA',
' WHERE STATUS           = ''A''',
'   AND TIPO_SOLICITACAO = DECODE(:P99_TIPO_SOLICITACAO,41,1,42,2,:P99_TIPO_SOLICITACAO)',
'ORDER BY DESCRICAO;'))
,p_lov_display_null=>'YES'
,p_lov_cascade_parent_items=>'P99_TIPO_SOLICITACAO'
,p_ajax_optimize_refresh=>'Y'
,p_cHeight=>1
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_template_options=>'#DEFAULT#:margin-top-md'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(202268474529046218)
,p_name=>'P99_ERROR_MSG'
,p_item_sequence=>130
,p_item_plug_id=>wwv_flow_imp.id(503658516466500410)
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(202269012289046223)
,p_name=>'P99_CPF'
,p_item_sequence=>140
,p_item_plug_id=>wwv_flow_imp.id(503658516466500410)
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(262058306492366543)
,p_name=>'P99_PAGERETURN'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(431464602938783384)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(273395391364767511)
,p_name=>'P99_TITULO_PAGINA'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(431464602938783384)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(407105734416874540)
,p_name=>'P99_TIPO_SOLICITACAO'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(503658516466500410)
,p_item_default=>wwv_flow_string.join(wwv_flow_t_varchar2(
'declare',
'v_retorno number;',
'',
'begin',
'    if :P50_TIPO   = 1 THEN',
'        V_RETORNO  := 41;',
'    ELSE ',
'        V_RETORNO := 42;',
'    END IF;',
'    RETURN V_RETORNO;',
'    ',
'end;'))
,p_item_default_type=>'FUNCTION_BODY'
,p_item_default_language=>'PLSQL'
,p_prompt=>unistr('Tipo de solicita\00E7\00E3o')
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT TISO.NOME_TIPO_SOLICITACAO as DISPLAY_VALUE',
'      , ID_TIPO_SOLICITACAO RETURN_VALUE',
'FROM CRM_TIPO_SOLICITACAO TISO',
'    ,CRM_TIPO_PROTOCOLO TIPR',
'where tipr.id_tipo_protocolo = tiso.id_tipo_protocolo',
'AND TIPO = ''PROTOCOLO''',
'AND TISO.ID_TIPO_PROTOCOLO = 2',
'order by 1'))
,p_lov_display_null=>'YES'
,p_cHeight=>1
,p_tag_attributes=>'READONLY'
,p_colspan=>3
,p_read_only_when=>'P99_READONLY'
,p_read_only_when_type=>'ITEM_IS_NOT_NULL'
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_template_options=>'#DEFAULT#:margin-top-md'
,p_lov_display_extra=>'NO'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(431470123819783402)
,p_name=>'P99_READONLY'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(431464602938783384)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(431500097875983570)
,p_name=>'P99_ESPECIALIDADE'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(503658516466500410)
,p_use_cache_before_default=>'NO'
,p_item_default=>'P50_ESPECIALIDADE'
,p_item_default_type=>'ITEM'
,p_prompt=>'Especialidade'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select REPLACE(NOME,''-'') NOME, ID',
'  from vw_crm_especialidade',
' WHERE STATUS = ''A''',
'   and ID_ESPECIALIDADE_CATEGORIA = :P99_CATEGORIA',
'ORDER BY NOME, ID_ESPECIALIDADE_CATEGORIA;'))
,p_lov_display_null=>'YES'
,p_lov_cascade_parent_items=>'P99_CATEGORIA'
,p_ajax_optimize_refresh=>'Y'
,p_cHeight=>1
,p_tag_attributes=>'&P24_READONLY.'
,p_begin_on_new_line=>'N'
,p_read_only_when=>'P99_READONLY'
,p_read_only_when_type=>'ITEM_IS_NOT_NULL'
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_template_options=>'#DEFAULT#:margin-top-md'
,p_lov_display_extra=>'NO'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(431500466274983572)
,p_name=>'P99_ESCOLHER_CIDADE'
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(503658516466500410)
,p_item_default=>'N'
,p_prompt=>unistr('Este Atendimento ser\00E1 no Munic\00EDpio em que Reside?')
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>unistr('STATIC2:Sim;S,N\00E3o;N')
,p_cHeight=>1
,p_read_only_when=>'P99_ID_PRESTADOR'
,p_read_only_when_type=>'ITEM_IS_NOT_NULL'
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_template_options=>'#DEFAULT#:margin-left-lg:margin-right-lg'
,p_lov_display_extra=>'NO'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(431500859864983573)
,p_name=>'P99_DSP_UF'
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_imp.id(503658516466500410)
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
 p_id=>wwv_flow_imp.id(431501298699983573)
,p_name=>'P99_UF'
,p_item_sequence=>90
,p_item_plug_id=>wwv_flow_imp.id(503658516466500410)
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
 p_id=>wwv_flow_imp.id(431501666882983573)
,p_name=>'P99_DSP_CIDADE'
,p_item_sequence=>100
,p_item_plug_id=>wwv_flow_imp.id(503658516466500410)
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
 p_id=>wwv_flow_imp.id(431501927732106276)
,p_name=>'P99_OUT_NUM_PROTOCOLO'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(478926521566613865)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(431502048820983574)
,p_name=>'P99_CIDADE'
,p_item_sequence=>110
,p_item_plug_id=>wwv_flow_imp.id(503658516466500410)
,p_prompt=>unistr('Munic\00EDpio')
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT DISTINCT DISTRITO_IBGE DISPLAY,',
'       DISTRITO_IBGE          RETURN',
'  FROM CRM_ESTADO_DISTRITO_IBGE',
' WHERE ESTADO_IBGE = :P99_UF',
'ORDER BY DISTRITO_IBGE'))
,p_lov_display_null=>'YES'
,p_lov_null_text=>'- Selecione a Cidade -'
,p_lov_cascade_parent_items=>'P99_UF'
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
 p_id=>wwv_flow_imp.id(431502363545106276)
,p_name=>'P99_MENSAGEM'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(478926521566613865)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(431502463251983575)
,p_name=>'P99_BAIRRO'
,p_item_sequence=>120
,p_item_plug_id=>wwv_flow_imp.id(503658516466500410)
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
 p_id=>wwv_flow_imp.id(431502719816106276)
,p_name=>'P99_NUM_PROTOCOLO'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(478926521566613865)
,p_prompt=>unistr('N\00BA Protocolo')
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_tag_attributes=>'readonly'
,p_display_when=>'P99_ID'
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
 p_id=>wwv_flow_imp.id(431503179295106276)
,p_name=>'P99_STATUS'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(478926521566613865)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(431503541024106277)
,p_name=>'P99_ID'
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(478926521566613865)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(431503930180106277)
,p_name=>'P99_ID_BENEFICIARIO'
,p_item_sequence=>150
,p_item_plug_id=>wwv_flow_imp.id(503658516466500410)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(431504361160106277)
,p_name=>'P99_ID_PRESTADOR_ESPECIALIDADE'
,p_item_sequence=>90
,p_item_plug_id=>wwv_flow_imp.id(478926521566613865)
,p_prompt=>'P99_ID_PRESTADOR_ESPECIALIDADE'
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
 p_id=>wwv_flow_imp.id(431505951572106284)
,p_name=>'P99_RETORNO'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(503658516466500410)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(431732144427103320)
,p_name=>'P99_ID_PRESTADOR'
,p_item_sequence=>100
,p_item_plug_id=>wwv_flow_imp.id(478926521566613865)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(160970709675332680)
,p_validation_name=>'VLD-P99_TIPO_SOLICITACAO'
,p_validation_sequence=>10
,p_validation=>'P99_TIPO_SOLICITACAO'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>unistr('Obrigat\00F3rio preencher o Tipo de solicita\00E7\00E3o ')
,p_always_execute=>'Y'
,p_when_button_pressed=>wwv_flow_imp.id(160969618576332677)
,p_associated_item=>wwv_flow_imp.id(407105734416874540)
,p_error_display_location=>'INLINE_WITH_FIELD'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(160971842083332684)
,p_validation_name=>'VLD-P99_ESPECIALIDADE'
,p_validation_sequence=>20
,p_validation=>'P99_ESPECIALIDADE'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>unistr('Obrigat\00F3rio preencher a Especialidade/Exame')
,p_always_execute=>'Y'
,p_when_button_pressed=>wwv_flow_imp.id(160969618576332677)
,p_associated_item=>wwv_flow_imp.id(431500097875983570)
,p_error_display_location=>'INLINE_WITH_FIELD'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(160971126371332683)
,p_validation_name=>'VLD-UF-NOT-NULL'
,p_validation_sequence=>40
,p_validation=>'P99_UF'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>unistr('Obrigat\00F3rio selecionar o Estado')
,p_always_execute=>'Y'
,p_validation_condition=>'P99_ESCOLHER_CIDADE'
,p_validation_condition2=>'N'
,p_validation_condition_type=>'VAL_OF_ITEM_IN_COND_EQ_COND2'
,p_when_button_pressed=>wwv_flow_imp.id(160969618576332677)
,p_associated_item=>wwv_flow_imp.id(431501298699983573)
,p_error_display_location=>'INLINE_WITH_FIELD'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(160971515725332684)
,p_validation_name=>'VLD-CIDADE-NOT-NULL'
,p_validation_sequence=>50
,p_validation=>'P99_CIDADE'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>unistr('Obrigat\00F3rio selecionar a Cidade')
,p_always_execute=>'Y'
,p_validation_condition=>'P99_ESCOLHER_CIDADE'
,p_validation_condition2=>'N'
,p_validation_condition_type=>'VAL_OF_ITEM_IN_COND_EQ_COND2'
,p_when_button_pressed=>wwv_flow_imp.id(160969618576332677)
,p_associated_item=>wwv_flow_imp.id(431502048820983574)
,p_error_display_location=>'INLINE_WITH_FIELD'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(160973424353332686)
,p_name=>'AD_DADOS_BENEFICIARIO'
,p_event_sequence=>10
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P99_ID_BENEFICIARIO'
,p_condition_element=>'P99_ID_BENEFICIARIO'
,p_triggering_condition_type=>'NOT_NULL'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(160973843559332687)
,p_event_id=>wwv_flow_imp.id(160973424353332686)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_SET_VALUE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P99_ESCOLHER_CIDADE'
,p_attribute_01=>'STATIC_ASSIGNMENT'
,p_attribute_02=>'S'
,p_attribute_09=>'N'
,p_wait_for_result=>'Y'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(160974259648332687)
,p_name=>'AD_ATENDIDO_MESMO_MUNICIPIO'
,p_event_sequence=>20
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P99_ESCOLHER_CIDADE'
,p_condition_element=>'P99_ESCOLHER_CIDADE'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'S'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(160974757020332688)
,p_event_id=>wwv_flow_imp.id(160974259648332687)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_CLEAR'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P99_UF,P99_CIDADE,P99_BAIRRO'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(160975236243332688)
,p_event_id=>wwv_flow_imp.id(160974259648332687)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_CLEAR'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P99_DSP_CIDADE,P99_DSP_UF,P99_BAIRRO'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(160975780848332689)
,p_event_id=>wwv_flow_imp.id(160974259648332687)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P99_DSP_UF,P99_DSP_CIDADE'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(160976307971332689)
,p_event_id=>wwv_flow_imp.id(160974259648332687)
,p_event_result=>'FALSE'
,p_action_sequence=>20
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P99_UF,P99_CIDADE'
,p_attribute_01=>'N'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(160977276799332690)
,p_event_id=>wwv_flow_imp.id(160974259648332687)
,p_event_result=>'FALSE'
,p_action_sequence=>30
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P99_DSP_CIDADE,P99_DSP_UF'
,p_attribute_01=>'N'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(160977800871332690)
,p_event_id=>wwv_flow_imp.id(160974259648332687)
,p_event_result=>'TRUE'
,p_action_sequence=>30
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P99_UF,P99_CIDADE'
,p_attribute_01=>'N'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(160976759087332689)
,p_event_id=>wwv_flow_imp.id(160974259648332687)
,p_event_result=>'TRUE'
,p_action_sequence=>40
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_EXECUTE_PLSQL_CODE'
,p_attribute_01=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'V_ESTADO VARCHAR2(100);',
'V_CIDADE VARCHAR2(100);',
'BEGIN',
'	IF :P99_ID_PRESTADOR  IS NOT NULL THEN',
'	SELECT UF,',
'				 CIDADE,',
'				 BAIRRO',
'		INTO :P99_DSP_UF,',
'				 :P99_DSP_CIDADE,',
'				 :P99_BAIRRO			',
'		FROM RMS_PRESTADOR',
'	 WHERE ID = :P99_ID_PRESTADOR;',
'	ELSE',
'     IF:P50_IBGE IS NOT NULL THEN',
'    select distinct c.ESTADO_IBGE',
'      INTO V_ESTADO',
'     from CRM_ESTADO_DISTRITO_IBGE c',
'      WHERE c.COD_ESTADO_IBGE = SUBSTR(:P50_IBGE,0,2);',
'     SELECT initcap(c.nome_cidade)',
'      INTO V_CIDADE',
'      FROM RMS_IBGE_UF c',
'     WHERE c.ibge_cidade = :P50_IBGE;',
'     :P99_DSP_CIDADE := V_CIDADE;',
'     :P99_DSP_UF     := V_ESTADO;',
'     :P99_BAIRRO     := ''CENTRO'';',
'	 ELSE',
'    	SELECT CLBE.UF,',
'				 CLBE.CIDADE,',
'				 CLBE.BAIRRO',
'		INTO :P99_DSP_UF,',
'				 :P99_DSP_CIDADE,',
'				 :P99_BAIRRO',
'		FROM RMS_CLIENTE_BENEFICIARIO CLBE',
'	 WHERE CLBE.ID = :P99_ID_BENEFICIARIO;',
'     END IF;',
'	END IF;',
'EXCEPTION WHEN OTHERS THEN',
' NULL;',
'END;',
''))
,p_attribute_02=>'P99_ID_BENEFICIARIO'
,p_attribute_03=>'P99_DSP_UF,P99_DSP_CIDADE,P99_BAIRRO'
,p_attribute_04=>'N'
,p_attribute_05=>'PLSQL'
,p_wait_for_result=>'Y'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(160978163721332690)
,p_name=>'AD-HIDDEN-ESCOLHER_ENDERECO'
,p_event_sequence=>30
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P99_ESCOLHER_CIDADE'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
,p_display_when_type=>'ITEM_IS_NOT_NULL'
,p_display_when_cond=>'P99_ID_PRESTADOR'
,p_da_event_comment=>unistr('Caso o Prestador venha selecionado esconde o item para que seja preenchido o Endere\00E7o do Prestador')
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(160978729314332691)
,p_event_id=>wwv_flow_imp.id(160978163721332690)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P99_ESCOLHER_CIDADE'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(202268569841046219)
,p_name=>'AD_VLD_PROTOCOCO_DUPLICADO'
,p_event_sequence=>40
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'ready'
,p_display_when_type=>'ITEM_IS_NOT_NULL'
,p_display_when_cond=>'P99_ERROR_MSG'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(202268679857046220)
,p_event_id=>wwv_flow_imp.id(202268569841046219)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attribute_01=>wwv_flow_string.join(wwv_flow_t_varchar2(
'var mensagem = apex.item("P99_ERROR_MSG").getValue()',
'Swal.fire({',
'  icon: "error",',
'  title: mensagem',
'  }).then((result) => {',
'  if (result.isConfirmed) {',
'    ',
'    apex.submit("Go To Page 97");',
'  }',
'});'))
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(202268927576046222)
,p_event_id=>wwv_flow_imp.id(202268569841046219)
,p_event_result=>'TRUE'
,p_action_sequence=>30
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_EXECUTE_PLSQL_CODE'
,p_attribute_01=>':P99_ERROR_MSG := NULL;'
,p_attribute_02=>'P99_ERROR_MSG'
,p_attribute_03=>'P99_ERROR_MSG'
,p_attribute_04=>'N'
,p_attribute_05=>'PLSQL'
,p_wait_for_result=>'Y'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(202268362245046217)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'PRC_VLD_PROTOCOCO_DUPLICADO'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    V_COUNT NUMBER;',
'    V_NOME VARCHAR2(255);',
'    V_CPF_TITULAR VARCHAR(255);',
'    V_CPF_DEPENDENTE VARCHAR(255);',
'BEGIN',
'    SELECT NOME ',
'    INTO V_NOME',
'    FROM RMS_ESPECIALIDADE',
'    WHERE ID = :P50_ESPECIALIDADE;',
'',
'',
'    SELECT COUNT(1)',
'    INTO V_COUNT',
'    FROM RMS_ESPECIALIDADE ESPE,',
'         CRM_PROTOCOLO     PROT  ',
'    WHERE ESPE.ID = PROT.ID_ESPECIALIDADE',
'      AND ESPE.ID = :P50_ESPECIALIDADE  ',
'      AND PROT.ID_BENEFICIARIO = :P99_ID_BENEFICIARIO',
'      AND ID_CRM_STATUS IN (5, 18, 7, 14, 6); ',
'',
'    ',
'    IF V_COUNT >= 1 THEN',
unistr('        APEX_UTIL.SET_SESSION_STATE(''P99_ERROR_MSG'', ''Voc\00EA j\00E1 possui uma solicita\00E7\00E3o aberta para '' || V_NOME || ''. Aguarde a finaliza\00E7\00E3o antes de abrir uma nova. '');'),
'    END IF;',
'END;',
'',
'',
'  '))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>83135929042004034
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(160972937510332686)
,p_process_sequence=>20
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'PRC_CARREGA_ESPECIALIDADE'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'',
'    IF :P99_ID_PRESTADOR_ESPECIALIDADE IS NOT NULL THEN',
'',
'     SELECT ESPE.TUSS||'' - ''||REPLACE(ESPE.NOME,''-'')',
'       INTO :P99_ESPECIALIDADE',
'       FROM RMS_ESPECIALIDADE ESPE',
'      WHERE ESPE.STATUS = ''A''',
'        AND ESPE.ID = (SELECT PE.ID_ESPECIALIDADE',
'      		     FROM RMS_PRESTADOR_ESPECIALIDADE PE',
'    		    WHERE PE.ID = :P99_ID_PRESTADOR_ESPECIALIDADE);',
'      ',
'      IF :P99_RETORNO IS NOT NULL THEN',
'        :P99_READONLY := ''readonly="readonly"'';',
'      END IF;',
'      ',
'     END IF; ',
' ',
'EXCEPTION WHEN OTHERS THEN',
' :P99_ESPECIALIDADE := NULL;',
'END;	',
'',
'BEGIN',
' IF :P99_TIPO_SOLICITACAO = 1',
' THEN',
'   :P99_TITULO_PAGINA := ''Agendamento de consulta'';',
'ELSIF :P99_TIPO_SOLICITACAO = 2',
'  THEN',
'   :P99_TITULO_PAGINA := ''Agendamento de exame'';',
' END IF;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>41840504307290503
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(160972610923332685)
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
,p_internal_uid=>41840177720290502
);
wwv_flow_imp.component_end;
end;
/
