prompt --application/pages/page_00008
begin
--   Manifest
--     PAGE: 00008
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
 p_id=>8
,p_name=>'RMS-PORTAL-BENE-FORMULARIO DEPENDENTES'
,p_alias=>'REDE-MAIS-PORTAL-BENE-FORMULARIO-DEPENDENTES'
,p_page_mode=>'MODAL'
,p_step_title=>'Cadastro de Dependente'
,p_warn_on_unsaved_changes=>'N'
,p_autocomplete_on_off=>'OFF'
,p_javascript_code=>wwv_flow_string.join(wwv_flow_t_varchar2(
'function fncAlertaQtdDependente(){',
'    apex.server.process("PRC_AJAX_QTD_DEPENDENTE", {/*Sem parametros para enviar*/},',
'            {',
'            success: function (pData) {',
'                if (pData.success === true) {',
'                    let vAdicional = pData.adicional;',
'                    let vValor     = pData.valor;',
'                    console.log(''Teste adicional '' + vAdicional);',
'                    console.log(pData);',
'                    //console.log(pData.valor);',
'                    ',
'                    //QUANDO A REQUISICAO VIER VERDADEIRA',
'                     if ( vAdicional === true) {',
unistr('                          Swal.fire(''Aten\00E7\00E3o!'','),
unistr('                                    ''A inclus\00E3o de um novo dependente resultar\00E1 em cobran\00E7a adicional de ''+ vValor + '' no seu plano.'','),
'                                    ''warning'') }',
'                } else {',
'                    console.log(pData.message);',
'                }',
'            },',
'            error: function (request, status, error) {',
'                console.log(error);',
'            }',
'        })',
'}'))
,p_javascript_code_onload=>'fncAlertaQtdDependente();'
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
'    color: #333333;',
'    border: none;',
'}',
'',
'/*Icones Nav*/',
'.IconHome {',
'    background-image: url(#APP_IMAGES#home.png);',
'    width: 27px!important;',
'    height: 27px!important;',
'    background-size: 25px 25px;',
'    background-repeat: no-repeat;',
'    background-position: center;',
'}',
'',
'.IconTeleconsulta {',
'    background-image: url(#APP_IMAGES#teleconsulta.png);',
'    width: 27px!important;',
'    height: 27px!important;',
'    background-size: 25px 25px;',
'    background-repeat: no-repeat;',
'    background-position: center;',
'}',
'',
'.IconConsultas {',
'    background-image: url(#APP_IMAGES#consultas.png);',
'    width: 27px!important;',
'    height: 27px!important;',
'    background-size: 25px 25px;',
'    background-repeat: no-repeat;',
'    background-position: center;',
'}',
'',
'.IconExames {',
'    background-image: url(#APP_IMAGES#exames.png);',
'    width: 27px!important;',
'    height: 27px!important;',
'    background-size: 25px 25px;',
'    background-repeat: no-repeat;',
'    background-position: center;',
'}',
'',
'.IconAgendamentos {',
'    background-image: url(#APP_IMAGES#agendamento.png);',
'    width: 27px!important;',
'    height: 27px!important;',
'    background-size: 25px 25px;',
'    background-repeat: no-repeat;',
'    background-position: center;',
'}',
'',
'.IconNotificacoes {',
'    background-image: url(#APP_IMAGES#notificacoes.png);',
'    width: 27px!important;',
'    height: 27px!important;',
'    background-size: 25px 25px;',
'    background-repeat: no-repeat;',
'    background-position: center;',
'}',
'',
'.IconCarteirinha {',
'    background-image: url(#APP_IMAGES#carteirinha.png);',
'    width: 27px!important;',
'    height: 27px!important;',
'    background-size: 25px 25px;',
'    background-repeat: no-repeat;',
'    background-position: center;',
'}',
'',
'.IconPerfil {',
'    background-image: url(#APP_IMAGES#perfil.png);',
'    width: 27px!important;',
'    height: 27px!important;',
'    background-size: 25px 25px;',
'    background-repeat: no-repeat;',
'    background-position: center;',
'}',
'',
'.IconDependentes {',
'    background-image: url(#APP_IMAGES#perfil.png);',
'    width: 27px!important;',
'    height: 27px!important;',
'    background-size: 25px 25px;',
'    background-repeat: no-repeat;',
'    background-position: center;',
'}',
'',
'.IconAjuda {',
'    background-image: url(#APP_IMAGES#ajuda.png);',
'    width: 27px!important;',
'    height: 27px!important;',
'    background-size: 25px 25px;',
'    background-repeat: no-repeat;',
'    background-position: center;',
'}',
'',
'.IconMedicamentosFarmacias {',
'    background-image: url(#APP_IMAGES#medicamentos.png);',
'    width: 27px!important;',
'    height: 27px!important;',
'    background-size: 25px 25px;',
' '))
,p_page_component_map=>'16'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(424692491358273812)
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
 p_id=>wwv_flow_imp.id(647878103041551848)
,p_plug_name=>'Dados do dependente'
,p_region_name=>'DadosDependentes'
,p_region_template_options=>'#DEFAULT#:t-Region--stacked:t-Region--scrollBody:margin-bottom-md'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>20
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'TEXT',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(647868346400285602)
,p_plug_name=>unistr('Endere\00E7o')
,p_region_name=>'Endereco'
,p_parent_plug_id=>wwv_flow_imp.id(647878103041551848)
,p_region_template_options=>'#DEFAULT#:t-Region--textContent:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>10
,p_plug_display_point=>'SUB_REGIONS'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(151902988919491365)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(424692491358273812)
,p_button_name=>'SALVAR'
,p_button_action=>'REDIRECT_URL'
,p_button_template_options=>'#DEFAULT#:t-Button--large:t-Button--iconLeft:t-Button--hoverIconPush'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>unistr('Salvar Altera\00E7\00E3o')
,p_button_position=>'BELOW_BOX'
,p_button_alignment=>'RIGHT'
,p_button_redirect_url=>'javascript:saveButton(''SALVAR'');'
,p_button_condition=>'P8_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_icon_css_classes=>'fa-plus-circle'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(151903425441491365)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(424692491358273812)
,p_button_name=>'CREATE'
,p_button_action=>'REDIRECT_URL'
,p_button_template_options=>'#DEFAULT#:t-Button--large:t-Button--iconLeft:t-Button--hoverIconPush'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>unistr('Salvar Altera\00E7\00E3o')
,p_button_position=>'BELOW_BOX'
,p_button_alignment=>'RIGHT'
,p_button_redirect_url=>'javascript:saveButton(''CRIAR'');'
,p_button_condition=>'P8_ID'
,p_button_condition_type=>'ITEM_IS_NULL'
,p_icon_css_classes=>'fa-plus-circle'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(151903800921491365)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(424692491358273812)
,p_button_name=>'CANCEL'
,p_button_static_id=>'btnVoltarMenu'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--large:t-Button--simple:t-Button--iconLeft:t-Button--hoverIconPush'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Voltar'
,p_button_position=>'BELOW_BOX'
,p_button_alignment=>'LEFT'
,p_button_execute_validations=>'N'
,p_icon_css_classes=>'fa-arrow-left'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(151923397809491385)
,p_branch_name=>'BTN_CREATE_SAVE'
,p_branch_action=>'f?p=&APP_ID.:8:&SESSION.::&DEBUG.:8:P8_ID:&P8_ID.&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>1
,p_branch_condition_type=>'REQUEST_IN_CONDITION'
,p_branch_condition=>'CRIAR, SALVAR'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(151922982024491384)
,p_branch_name=>'BTN_VOLTAR'
,p_branch_action=>'f?p=&APP_ID.:7:&SESSION.::&DEBUG.:RP,7::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_when_button_id=>wwv_flow_imp.id(151903800921491365)
,p_branch_sequence=>11
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(151904436668491366)
,p_name=>'P8_NOME'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(647878103041551848)
,p_prompt=>'Nome'
,p_placeholder=>'- Digite aqui -'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_colspan=>6
,p_read_only_when=>'P8_ID'
,p_read_only_when_type=>'ITEM_IS_NOT_NULL'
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
 p_id=>wwv_flow_imp.id(151904869341491367)
,p_name=>'P8_RG'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(647878103041551848)
,p_prompt=>'RG'
,p_placeholder=>'Exemplo: 00.000.000-0'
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
 p_id=>wwv_flow_imp.id(151905307071491368)
,p_name=>'P8_CPF'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(647878103041551848)
,p_prompt=>'CPF'
,p_placeholder=>'Exemplo: 000.000.000-00'
,p_display_as=>'PLUGIN_APEX MASK PLUGIN'
,p_cSize=>30
,p_cHeight=>1
,p_tag_attributes=>'onBlur="cpfCheck(this,''P8_CPF'')"'
,p_begin_on_new_line=>'N'
,p_display_when=>'P8_ID'
,p_display_when_type=>'ITEM_IS_NULL'
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'attribute_01', '000.000.000-00',
  'attribute_02', 'N',
  'attribute_03', 'N',
  'attribute_04', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(151905686474491368)
,p_name=>'P8_DSP_CPF'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(647878103041551848)
,p_prompt=>'CPF'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_begin_on_new_field=>'N'
,p_display_when=>'P8_ID'
,p_display_when_type=>'ITEM_IS_NOT_NULL'
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_template_options=>'#DEFAULT#'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(151906083824491369)
,p_name=>'P8_DATA_NASCIMENTO'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(647878103041551848)
,p_prompt=>'Data de Nascimento'
,p_placeholder=>'00/00/0000'
,p_display_as=>'NATIVE_DATE_PICKER'
,p_cSize=>30
,p_cMaxlength=>10
,p_tag_attributes=>'onkeyup="mascara(this, mdata);"'
,p_colspan=>2
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_template_options=>'#DEFAULT#'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'navigation_list_for', 'NONE',
  'show', 'button',
  'show_other_months', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(151906498253491369)
,p_name=>'P8_CELULAR'
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(647878103041551848)
,p_prompt=>'Celular (DDD)'
,p_placeholder=>'(00) 00000-0000'
,p_display_as=>'PLUGIN_APEX MASK PLUGIN'
,p_cSize=>30
,p_cHeight=>1
,p_tag_attributes=>'onBlur="celularCheck(this.value,''P8_CELULAR'')"'
,p_begin_on_new_line=>'N'
,p_colspan=>2
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'attribute_01', '(00) 00000-0000',
  'attribute_02', 'N',
  'attribute_03', 'N',
  'attribute_04', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(151906862892491369)
,p_name=>'P8_TEL_FIXO'
,p_item_sequence=>90
,p_item_plug_id=>wwv_flow_imp.id(647878103041551848)
,p_prompt=>'Tel. Fixo (DDD)'
,p_placeholder=>'(00) 0000-0000'
,p_display_as=>'PLUGIN_APEX MASK PLUGIN'
,p_cSize=>30
,p_cHeight=>1
,p_tag_attributes=>'onBlur="telefoneCheck(this.value,''P8_TEL_FIXO'')"'
,p_begin_on_new_line=>'N'
,p_colspan=>2
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'attribute_01', '(00) 0000-0000',
  'attribute_02', 'N',
  'attribute_03', 'N',
  'attribute_04', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(151907315029491370)
,p_name=>'P8_EMAIL'
,p_item_sequence=>100
,p_item_plug_id=>wwv_flow_imp.id(647878103041551848)
,p_prompt=>'Email'
,p_placeholder=>'Exemplo: email@email.com'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_tag_attributes=>'onBlur="validacaoEmail(''P8_EMAIL'')";'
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
 p_id=>wwv_flow_imp.id(151907639838491370)
,p_name=>'P8_SEXO'
,p_item_sequence=>110
,p_item_plug_id=>wwv_flow_imp.id(647878103041551848)
,p_prompt=>'Sexo'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_named_lov=>'LOV_SEXO'
,p_lov=>'.'||wwv_flow_imp.id(181517256243190868)||'.'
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
 p_id=>wwv_flow_imp.id(151908131605491370)
,p_name=>'P8_ESTADO_CIVIL'
,p_item_sequence=>120
,p_item_plug_id=>wwv_flow_imp.id(647878103041551848)
,p_prompt=>'Estado Civil'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_named_lov=>'LOV_ESTADO_CIVIL'
,p_lov=>'.'||wwv_flow_imp.id(405942254653022866)||'.'
,p_lov_display_null=>'YES'
,p_lov_null_text=>'- Selecione -'
,p_cHeight=>1
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(151908517811491370)
,p_name=>'P8_ID_GRAU_PARENTESCO'
,p_item_sequence=>130
,p_item_plug_id=>wwv_flow_imp.id(647878103041551848)
,p_prompt=>'Grau de Parentesco'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT DESCRICAO,',
'       ID',
'  FROM RMS_GRAU_PARENTESCO',
' WHERE STATUS = ''A''',
'ORDER BY DESCRICAO'))
,p_lov_display_null=>'YES'
,p_lov_null_text=>'- Selecione -'
,p_cHeight=>1
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(151908926275491371)
,p_name=>'P8_DATA_ADESAO'
,p_item_sequence=>140
,p_item_plug_id=>wwv_flow_imp.id(647878103041551848)
,p_prompt=>unistr('Data de Ades\00E3o')
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_display_when=>'P8_ID'
,p_display_when_type=>'ITEM_IS_NOT_NULL'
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
 p_id=>wwv_flow_imp.id(151909253146491371)
,p_name=>'P8_ID_CLIENTE_CONTRATO'
,p_item_sequence=>150
,p_item_plug_id=>wwv_flow_imp.id(647878103041551848)
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(151909949885491372)
,p_name=>'P8_RESIDE_MESMO_MUNICIPIO'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(647868346400285602)
,p_item_default=>'S'
,p_prompt=>unistr('Reside no mesmo endere\00E7o do titular?')
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT MESMO_ENDERECO_TITULAR',
'  FROM RMS_CLIENTE_BENEFICIARIO',
' WHERE ID = :P8_ID'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>unistr('STATIC2:Sim;S,N\00E3o;N')
,p_cHeight=>1
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_item_comment=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT RESIDE_MESMO_MUNICIPIO',
'  FROM RMS_CLIENTE_BENEFICIARIO',
' WHERE ID = :P8_ID'))
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(151910389384491372)
,p_name=>'P8_ID'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(647868346400285602)
,p_use_cache_before_default=>'NO'
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(151910761470491373)
,p_name=>'P8_CEP'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(647868346400285602)
,p_use_cache_before_default=>'NO'
,p_prompt=>'CEP'
,p_placeholder=>'Exemplo: 00000-000'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT FNC_MASK_CEP(CEP)',
'  FROM RMS_CLIENTE_BENEFICIARIO',
' WHERE ID = :P8_ID'))
,p_source_type=>'QUERY'
,p_display_as=>'PLUGIN_APEX MASK PLUGIN'
,p_cSize=>30
,p_cHeight=>1
,p_tag_attributes=>'onBlur="buscarcep(''P8_CEP'',''P8_ENDERECO'',''P8_BAIRRO'',''P8_CIDADE'',''P8_ESTADO'',''P8_IBGE_UF''); cepCheck(this.value,''P8_CEP'');";  onKeyPress="buscarcep(''P8_CEP'',''P8_ENDERECO'',''P8_BAIRRO'',''P8_CIDADE'',''P8_ESTADO'',''P8_IBGE_UF'')";'
,p_colspan=>2
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'attribute_01', '00000-000',
  'attribute_02', 'N',
  'attribute_03', 'N',
  'attribute_04', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(151911203060491373)
,p_name=>'P8_ENDERECO'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(647868346400285602)
,p_use_cache_before_default=>'NO'
,p_prompt=>unistr('Endere\00E7o')
,p_placeholder=>'- Digite aqui -'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT LOGRADOURO',
'  FROM RMS_CLIENTE_BENEFICIARIO',
' WHERE ID = :P8_ID'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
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
 p_id=>wwv_flow_imp.id(151911577675491373)
,p_name=>'P8_NUMERO'
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(647868346400285602)
,p_use_cache_before_default=>'NO'
,p_prompt=>unistr('N\00BA')
,p_placeholder=>'- Digite aqui -'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT NUMERO',
'  FROM RMS_CLIENTE_BENEFICIARIO',
' WHERE ID = :P8_ID'))
,p_source_type=>'QUERY'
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
 p_id=>wwv_flow_imp.id(151911956146491374)
,p_name=>'P8_COMPLEMENTO'
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_imp.id(647868346400285602)
,p_use_cache_before_default=>'NO'
,p_prompt=>'Complemento'
,p_placeholder=>'- Digite aqui -'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT COMPLEMENTO',
'  FROM RMS_CLIENTE_BENEFICIARIO',
' WHERE ID = :P8_ID'))
,p_source_type=>'QUERY'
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
 p_id=>wwv_flow_imp.id(151912415252491374)
,p_name=>'P8_BAIRRO'
,p_item_sequence=>90
,p_item_plug_id=>wwv_flow_imp.id(647868346400285602)
,p_use_cache_before_default=>'NO'
,p_prompt=>'Bairro'
,p_placeholder=>'- Digite aqui -'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT BAIRRO',
'  FROM RMS_CLIENTE_BENEFICIARIO',
' WHERE ID = :P8_ID'))
,p_source_type=>'QUERY'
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
 p_id=>wwv_flow_imp.id(151912733210491374)
,p_name=>'P8_CIDADE'
,p_item_sequence=>100
,p_item_plug_id=>wwv_flow_imp.id(647868346400285602)
,p_use_cache_before_default=>'NO'
,p_prompt=>'Cidade'
,p_placeholder=>'- Digite aqui -'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT CIDADE',
'  FROM RMS_CLIENTE_BENEFICIARIO',
' WHERE ID = :P8_ID'))
,p_source_type=>'QUERY'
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
 p_id=>wwv_flow_imp.id(151913217178491375)
,p_name=>'P8_ESTADO'
,p_item_sequence=>110
,p_item_plug_id=>wwv_flow_imp.id(647868346400285602)
,p_use_cache_before_default=>'NO'
,p_prompt=>'Estado'
,p_placeholder=>'- Digite aqui -'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT UF',
'  FROM RMS_CLIENTE_BENEFICIARIO',
' WHERE ID = :P8_ID'))
,p_source_type=>'QUERY'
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
 p_id=>wwv_flow_imp.id(151913565084491375)
,p_name=>'P8_MENSAGEM'
,p_item_sequence=>120
,p_item_plug_id=>wwv_flow_imp.id(647868346400285602)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(151913981559491375)
,p_name=>'P8_IBGE_UF'
,p_item_sequence=>130
,p_item_plug_id=>wwv_flow_imp.id(647868346400285602)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(167375472532378694)
,p_name=>'P8_WHATSAPP'
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_imp.id(647878103041551848)
,p_prompt=>'Whatsapp'
,p_placeholder=>'(00) 00000-0000'
,p_display_as=>'PLUGIN_APEX MASK PLUGIN'
,p_cSize=>30
,p_cHeight=>1
,p_begin_on_new_line=>'N'
,p_colspan=>2
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'attribute_01', '(00) 00000-0000',
  'attribute_02', 'N',
  'attribute_03', 'N',
  'attribute_04', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(199449577835918903)
,p_name=>'P8_NOME_SOCIAL'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(647878103041551848)
,p_prompt=>'Nome Social'
,p_placeholder=>'- Digite aqui -'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_begin_on_new_line=>'N'
,p_colspan=>6
,p_read_only_when=>'P8_ID'
,p_read_only_when_type=>'ITEM_IS_NOT_NULL'
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_template_options=>'#DEFAULT#'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(151916033928491377)
,p_validation_name=>'VLD_VALIDA_NOME'
,p_validation_sequence=>10
,p_validation=>'P8_NOME'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>'Favor preencher o Nome.'
,p_always_execute=>'Y'
,p_validation_condition=>'CRIAR'
,p_validation_condition_type=>'REQUEST_IN_CONDITION'
,p_associated_item=>wwv_flow_imp.id(151904436668491366)
,p_error_display_location=>'INLINE_WITH_FIELD'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(151916454977491378)
,p_validation_name=>'VLD_VALIDA_CPF'
,p_validation_sequence=>20
,p_validation=>'P8_CPF'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>'Favor preencher o CPF.'
,p_always_execute=>'Y'
,p_validation_condition=>'CRIAR'
,p_validation_condition_type=>'REQUEST_IN_CONDITION'
,p_associated_item=>wwv_flow_imp.id(151905307071491368)
,p_error_display_location=>'INLINE_WITH_FIELD'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(151916864655491378)
,p_validation_name=>'VLD_VALIDA_DATA_NASCIMENTO'
,p_validation_sequence=>30
,p_validation=>'P8_DATA_NASCIMENTO'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>'Favor preencher a Data de Nascimento.'
,p_always_execute=>'Y'
,p_validation_condition=>'CRIAR, SALVAR'
,p_validation_condition_type=>'REQUEST_IN_CONDITION'
,p_associated_item=>wwv_flow_imp.id(151906083824491369)
,p_error_display_location=>'INLINE_WITH_FIELD'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(151917317266491378)
,p_validation_name=>'VLD_VALIDA_SEXO'
,p_validation_sequence=>40
,p_validation=>'P8_SEXO'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>'Favor preencher o Sexo'
,p_always_execute=>'Y'
,p_validation_condition=>'CRIAR, SALVAR'
,p_validation_condition_type=>'REQUEST_IN_CONDITION'
,p_associated_item=>wwv_flow_imp.id(151907639838491370)
,p_error_display_location=>'INLINE_WITH_FIELD'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(151917693576491378)
,p_validation_name=>'VLD_VALIDA_CEP'
,p_validation_sequence=>60
,p_validation=>'P8_CEP'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>'Favor preencher o CEP.'
,p_always_execute=>'Y'
,p_validation_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'IF :REQUEST IN (''CRIAR'',''SALVAR'') AND :P8_RESIDE_MESMO_MUNICIPIO = ''N'' THEN',
' RETURN TRUE;',
'END IF;'))
,p_validation_condition2=>'PLSQL'
,p_validation_condition_type=>'FUNCTION_BODY'
,p_associated_item=>wwv_flow_imp.id(151910761470491373)
,p_error_display_location=>'INLINE_WITH_FIELD'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(151915324020491377)
,p_validation_name=>'VLD_NUMERO'
,p_validation_sequence=>70
,p_validation=>'P8_NUMERO'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>unistr('Favor preencher o N\00FAmero.')
,p_validation_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'IF :REQUEST IN (''CRIAR'',''SALVAR'') AND :P8_RESIDE_MESMO_MUNICIPIO = ''N'' THEN',
' RETURN TRUE;',
'END IF;'))
,p_validation_condition2=>'PLSQL'
,p_validation_condition_type=>'FUNCTION_BODY'
,p_associated_item=>wwv_flow_imp.id(151911577675491373)
,p_error_display_location=>'INLINE_WITH_FIELD'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(151918095088491379)
,p_validation_name=>'VLD_VALIDA_CPF_CREATE'
,p_validation_sequence=>80
,p_validation=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
' V_VALIDA_CPF NUMBER;',
'',
'BEGIN',
'',
' SELECT COUNT(1)',
'  INTO V_VALIDA_CPF',
'  FROM RMS_CLIENTE_BENEFICIARIO',
' WHERE CPF                 = REPLACE(REPLACE(:P8_CPF,''.''),''-'')',
'   AND ID_CLIENTE_CONTRATO = :GLOBAL_ID_CLIENTE_CONTRATO',
'   AND STATUS              = 1;',
'',
' IF V_VALIDA_CPF > 0 THEN',
'  RETURN FALSE;',
' END IF;',
' ',
'END;'))
,p_validation2=>'PLSQL'
,p_validation_type=>'FUNC_BODY_RETURNING_BOOLEAN'
,p_error_message=>unistr('CPF j\00E1 existe em nossa base de dados.')
,p_always_execute=>'Y'
,p_validation_condition=>'CRIAR'
,p_validation_condition_type=>'REQUEST_EQUALS_CONDITION'
,p_associated_item=>wwv_flow_imp.id(151905307071491368)
,p_error_display_location=>'INLINE_WITH_FIELD'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(151915635010491377)
,p_validation_name=>'VLD_CELULAR'
,p_validation_sequence=>90
,p_validation=>'P8_CELULAR'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>'Favor preencher o Celular.'
,p_validation_condition=>'CRIAR, SAVE'
,p_validation_condition_type=>'REQUEST_IN_CONDITION'
,p_associated_item=>wwv_flow_imp.id(151906498253491369)
,p_error_display_location=>'INLINE_WITH_FIELD'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(151914458279491376)
,p_validation_name=>'VLD_EMAIL'
,p_validation_sequence=>100
,p_validation=>'P8_EMAIL'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>'Favor preencher o Email.'
,p_validation_condition=>'CRIAR, SAVE'
,p_validation_condition_type=>'REQUEST_IN_CONDITION'
,p_associated_item=>wwv_flow_imp.id(151907315029491370)
,p_error_display_location=>'INLINE_WITH_FIELD'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(151914874855491377)
,p_validation_name=>'VLD_ESTADO_CIVIL'
,p_validation_sequence=>110
,p_validation=>'P8_ESTADO_CIVIL'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>'Favor preencher o Estado Civil.'
,p_validation_condition=>'CRIAR, SAVE'
,p_validation_condition_type=>'REQUEST_IN_CONDITION'
,p_associated_item=>wwv_flow_imp.id(151908131605491370)
,p_error_display_location=>'INLINE_WITH_FIELD'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(151919629599491381)
,p_name=>'AD_RESIDE_MESMO_MUNICIPIO'
,p_event_sequence=>40
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P8_RESIDE_MESMO_MUNICIPIO'
,p_condition_element=>'P8_RESIDE_MESMO_MUNICIPIO'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'S'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(151920106493491381)
,p_event_id=>wwv_flow_imp.id(151919629599491381)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_CLEAR'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P8_CEP,P8_ENDERECO,P8_NUMERO,P8_COMPLEMENTO,P8_BAIRRO,P8_CIDADE,P8_ESTADO,P8_IBGE_UF'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(151920610260491382)
,p_event_id=>wwv_flow_imp.id(151919629599491381)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_EXECUTE_PLSQL_CODE'
,p_attribute_01=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT FNC_MASK_CEP(CEP),',
'       LOGRADOURO,',
'       NUMERO,',
'       COMPLEMENTO,',
'       BAIRRO,',
'       CIDADE,',
'       UF,',
'       IBGE_UF',
'  INTO :P8_CEP,',
'       :P8_ENDERECO,',
'       :P8_NUMERO,',
'       :P8_COMPLEMENTO,',
'       :P8_BAIRRO,',
'       :P8_CIDADE,',
'       :P8_ESTADO,',
'       :P8_IBGE_UF',
'  FROM RMS_CLIENTE_BENEFICIARIO',
' WHERE ID = :GLOBAL_ID_CLIENTE_BENEFICIARIO;'))
,p_attribute_03=>'P8_CEP,P8_ENDERECO,P8_NUMERO,P8_COMPLEMENTO,P8_BAIRRO,P8_CIDADE,P8_ESTADO,P8_IBGE_UF'
,p_attribute_04=>'N'
,p_attribute_05=>'PLSQL'
,p_wait_for_result=>'Y'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(151921098750491382)
,p_event_id=>wwv_flow_imp.id(151919629599491381)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_DISABLE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P8_CEP,P8_ENDERECO,P8_NUMERO,P8_COMPLEMENTO,P8_BAIRRO,P8_CIDADE,P8_ESTADO'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(151921576334491383)
,p_event_id=>wwv_flow_imp.id(151919629599491381)
,p_event_result=>'FALSE'
,p_action_sequence=>20
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_ENABLE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P8_CEP,P8_ENDERECO,P8_NUMERO,P8_COMPLEMENTO,P8_BAIRRO,P8_CIDADE,P8_ESTADO'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(151921967045491383)
,p_name=>'AD_ALTERA_CEP'
,p_event_sequence=>50
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P8_CEP'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
,p_display_when_type=>'NEVER'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(151922511622491383)
,p_event_id=>wwv_flow_imp.id(151921967045491383)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_CLEAR'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P8_NUMERO,P8_COMPLEMENTO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(151919154363491380)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'PRC_PKG_RMS_CLIENTE.PRC_RMS_CLI_BENEFICIARIO_INCLUSAO'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'',
'  IF :P8_RESIDE_MESMO_MUNICIPIO = ''S'' AND :P8_CEP IS NULL THEN',
'    BEGIN',
'      SELECT FNC_MASK_CEP(CEP),',
'             LOGRADOURO,',
'             NUMERO,',
'             COMPLEMENTO,',
'             BAIRRO,',
'             CIDADE,',
'             UF,',
'             IBGE_UF,',
'             NOME_SOCIAL',
'        INTO :P8_CEP,',
'             :P8_ENDERECO,',
'             :P8_NUMERO,',
'             :P8_COMPLEMENTO,',
'             :P8_BAIRRO,',
'             :P8_CIDADE,',
'             :P8_ESTADO,',
'             :P8_IBGE_UF,',
'             :P8_NOME_SOCIAL',
'        FROM RMS_CLIENTE_BENEFICIARIO',
'       WHERE ID = :GLOBAL_ID_CLIENTE_BENEFICIARIO;',
'    EXCEPTION',
'      WHEN OTHERS THEN',
'        NULL;',
'    END;',
'  END IF;',
'',
'  PKG_RMS_CLIENTE.PRC_RMS_CLI_BENEFICIARIO_INCLUSAO(P_ID_CLIENTE          => :GLOBAL_ID_CLIENTE,',
'                                                    P_ID_CLIENTE_CONTRATO => :GLOBAL_ID_CLIENTE_CONTRATO,',
'                                                    P_ID_CONTRATO_PLANO   => :GLOBAL_ID_CONTRATO_PLANO,',
'                                                    ',
'                                                    P_ID_BENEFICIARIO_TIPO => 3,',
'                                                    P_NOME                 => :P8_NOME,',
'                                                    P_EMAIL                => :P8_EMAIL,',
'                                                    P_CPF                  => :P8_CPF,',
'                                                    P_CPF_TITULAR          => :GLOBAL_APP_USER,',
'                                                    P_RG                   => :P8_RG,',
'                                                    P_COD_EXTERNO          => NULL,',
'                                                    P_CELULAR              => :P8_CELULAR,',
'                                                    P_TELEFONE_FIXO        => :P8_TEL_FIXO,',
'                                                    P_TELEFONE_COMERCIAL   => NULL,',
'                                                    P_DATA_NASCIMENTO      => :P8_DATA_NASCIMENTO,',
'                                                    P_SEXO                 => :P8_SEXO,',
'                                                    P_ESTADO_CIVIL         => :P8_ESTADO_CIVIL,',
'                                                    P_NOME_MAE             => NULL,',
'                                                    ',
'                                                    P_MESMO_ENDERECO_TITULAR => :P8_RESIDE_MESMO_MUNICIPIO,',
'                                                    P_CEP                    => :P8_CEP,',
'                                                    P_LOGRADOURO             => :P8_ENDERECO,',
'                                                    P_COMPLEMENTO            => :P8_COMPLEMENTO,',
'                                                    P_NUMERO                 => :P8_NUMERO,',
'                                                    P_BAIRRO                 => :P8_BAIRRO,',
'                                                    P_CIDADE                 => :P8_CIDADE,',
'                                                    P_IBGE_CIDADE            => NULL,',
'                                                    P_UF                     => :P8_ESTADO,',
'                                                    P_IBGE_UF                => :P8_IBGE_UF,',
'                                                    ',
'                                                    P_TIPO_PLANO         => :GLOBAL_TIPO_PLANO,',
'                                                    P_STATUS             => 1,',
'                                                    P_ID_GRAU_PARENTESCO => :P8_ID_GRAU_PARENTESCO,',
'                                                    ',
'                                                    P_DATA_CRIACAO     => SYSDATE,',
'                                                    P_USUARIO_CRIACAO  => :GLOBAL_APP_USER,',
'                                                    P_NOME_SERVICO_API => ''portal '' ||',
'                                                                          :GLOBAL_NOME_CLIENTE,',
'                                                    P_WHATSAPP  => :P8_WHATSAPP,',
'                                                    P0_ID       => :P8_ID,',
'                                                    P0_MENSAGEM => :P8_MENSAGEM);',
'',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when=>'CRIAR'
,p_process_when_type=>'REQUEST_IN_CONDITION'
,p_process_success_message=>'Salvo com sucesso.'
,p_internal_uid=>32786721160449197
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(151918800170491379)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'PRC_PKG_RMS_CLIENTE.PRC_RMS_CLI_BENEFICIARIO_ALTERACAO'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'',
'IF :P8_RESIDE_MESMO_MUNICIPIO = ''S'' AND :P8_CEP IS NULL THEN',
' BEGIN',
'  SELECT FNC_MASK_CEP(CEP),',
'         LOGRADOURO,',
'         NUMERO,',
'         COMPLEMENTO,',
'         BAIRRO,',
'         CIDADE,',
'         UF,',
'         IBGE_UF',
'    INTO :P8_CEP,',
'         :P8_ENDERECO,',
'         :P8_NUMERO,',
'         :P8_COMPLEMENTO,',
'         :P8_BAIRRO,',
'         :P8_CIDADE,',
'         :P8_ESTADO,',
'         :P8_IBGE_UF',
'    FROM RMS_CLIENTE_BENEFICIARIO',
'   WHERE ID = :GLOBAL_ID_CLIENTE_BENEFICIARIO;',
' EXCEPTION WHEN OTHERS THEN',
'  NULL;',
' END;',
'END IF;',
'',
' PKG_RMS_CLIENTE.PRC_RMS_CLI_BENEFICIARIO_ALTERACAO(P_ID                                  => :P8_ID,',
'',
'                                                    P_ID_CLIENTE                          => :GLOBAL_ID_CLIENTE,',
'                                                    P_ID_CLIENTE_CONTRATO                 => :GLOBAL_ID_CLIENTE_CONTRATO,',
'                                                    P_ID_CONTRATO_PLANO                   => :GLOBAL_ID_CONTRATO_PLANO,',
'												   ',
'                                                    P_ID_BENEFICIARIO_TIPO                => 3,',
'												    ',
'												    P_NOME                                => :P8_NOME,',
'												    P_EMAIL  					          => :P8_EMAIL,',
'												    P_CPF 						          => :P8_DSP_CPF,',
'												    P_CPF_TITULAR 				          => :GLOBAL_APP_USER,',
'												    P_RG 						          => :P8_RG,',
'												    P_COD_EXTERNO 			              => NULL,',
'												    P_CELULAR 					          => :P8_CELULAR,',
'												    P_TELEFONE_FIXO 			          => :P8_TEL_FIXO,',
'												    P_TELEFONE_COMERCIAL 	              => NULL,',
'												    P_DATA_NASCIMENTO 		              => :P8_DATA_NASCIMENTO,',
'												    P_SEXO 						          => :P8_SEXO,',
'												    P_ESTADO_CIVIL 				          => :P8_ESTADO_CIVIL,',
'												    P_NOME_MAE 					          => NULL,',
'',
'                                                    P_MESMO_ENDERECO_TITULAR              => :P8_RESIDE_MESMO_MUNICIPIO,',
'												    P_CEP 						          => :P8_CEP,',
'												    P_LOGRADOURO 				          => :P8_ENDERECO,',
'												    P_COMPLEMENTO 				          => :P8_COMPLEMENTO,',
'												    P_NUMERO 					          => :P8_NUMERO,',
'												    P_BAIRRO 					          => :P8_BAIRRO,',
'												    P_CIDADE 					          => :P8_CIDADE,',
'												    P_IBGE_CIDADE 				          => NULL,',
'												    P_UF 						          => :P8_ESTADO,',
'												    P_IBGE_UF 					          => :P8_IBGE_UF,',
'												    ',
'                                                    P_TIPO_PLANO 				          => :GLOBAL_TIPO_PLANO,',
'												    P_STATUS 					          => 1,',
'												    P_ID_GRAU_PARENTESCO                  => :P8_ID_GRAU_PARENTESCO,',
'                                                    ',
'												    P_DATA_ALTERACAO 				     => SYSDATE,',
'												    P_USUARIO_ALTERACAO			         => :GLOBAL_APP_USER,',
'                                                    P_WHATSAPP                           => :P8_WHATSAPP,',
'												    P0_MENSAGEM                          => :P8_MENSAGEM);',
'',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when=>'SALVAR'
,p_process_when_type=>'REQUEST_IN_CONDITION'
,p_process_success_message=>'Salvo com sucesso.'
,p_internal_uid=>32786366967449196
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(151918411248491379)
,p_process_sequence=>10
,p_process_point=>'BEFORE_BOX_BODY'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'PRC_RETORNA_DADOS'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT NOME,',
'       RG,',
'       FNC_MASK_CNPJ_CPF(CPF),',
'       DATA_NASCIMENTO,',
'       CELULAR,',
'       TELEFONE_FIXO,',
'       EMAIL,',
'       SEXO,',
'       ESTADO_CIVIL,',
'       ID_GRAU_PARENTESCO,',
'       TO_DATE(DATA_CRIACAO,''DD/MM/YYYY''),',
'       MESMO_ENDERECO_TITULAR,',
'       CEP,',
'       LOGRADOURO,',
'       NUMERO,',
'       COMPLEMENTO,',
'       BAIRRO,',
'       CIDADE,',
'       UF,',
'       IBGE_UF,',
'       WHATSAPP',
'  INTO :P8_NOME,',
'       :P8_RG,',
'       :P8_DSP_CPF,',
'       :P8_DATA_NASCIMENTO,',
'       :P8_CELULAR,',
'       :P8_TEL_FIXO,',
'       :P8_EMAIL,',
'       :P8_SEXO,',
'       :P8_ESTADO_CIVIL,',
'       :P8_ID_GRAU_PARENTESCO,',
'       :P8_DATA_ADESAO,',
'       :P8_RESIDE_MESMO_MUNICIPIO,',
'       :P8_CEP,',
'       :P8_ENDERECO,',
'       :P8_NUMERO,',
'       :P8_COMPLEMENTO,',
'       :P8_BAIRRO,',
'       :P8_CIDADE,',
'       :P8_ESTADO,',
'       :P8_IBGE_UF,',
'       :P8_WHATSAPP',
'  FROM RMS_CLIENTE_BENEFICIARIO',
' WHERE ID = :P8_ID;'))
,p_process_clob_language=>'PLSQL'
,p_process_when=>'P8_ID'
,p_process_when_type=>'ITEM_IS_NOT_NULL'
,p_internal_uid=>32785978045449196
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(156174090078504896)
,p_process_sequence=>10
,p_process_point=>'ON_DEMAND'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'PRC_AJAX_QTD_DEPENDENTE'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'  --',
'   V_QTD_PLANO NUMBER;',
'   V_QTD_DEP   NUMBER;',
'   V_VALOR_ADICIONAL VARCHAR2(50);',
'  --',
'BEGIN',
'  --',
'   SELECT COUNT(*)',
'     INTO V_QTD_DEP',
'     FROM RMS_CLIENTE_BENEFICIARIO CLBE',
'    WHERE CLBE.ID_CLIENTE_BENEFICIARIO_TITULAR = :GLOBAL_ID_CLIENTE_BENEFICIARIO',
'      AND CLBE.ID_BENEFICIARIO_TIPO            = 3',
'      AND CLBE.STATUS                          = 1;',
'  --',
'   SELECT COPL.QUANTIDADE_DEPENDENTES_PLANO, ''R$ '' || FNC_MASCARA_MONETARIA(COPL.VALOR_ADICIONAL_DEPENDENTE)',
'     INTO V_QTD_PLANO, V_VALOR_ADICIONAL',
'     FROM RMS_CONTRATO_PLANO COPL',
'    WHERE COPL.ID = :GLOBAL_ID_CONTRATO_PLANO;',
'  --',
'   APEX_JSON.OPEN_OBJECT;',
'  --',
'   IF V_QTD_DEP >= V_QTD_PLANO',
'     THEN',
'       --',
'        APEX_JSON.WRITE(''valor'', V_VALOR_ADICIONAL);',
'        APEX_JSON.WRITE(''success'', true);',
'        APEX_JSON.WRITE(''adicional'', true);',
'       --',
'     ELSE',
'       --',
'        APEX_JSON.WRITE(''valor'', ''0'');',
'        APEX_JSON.WRITE(''success'', true);',
'        APEX_JSON.WRITE(''adicional'', false);',
'       --',
'   END IF;',
'  --',
'   APEX_JSON.CLOSE_OBJECT;',
'  --',
'EXCEPTION',
'  WHEN OTHERS THEN',
'    APEX_JSON.OPEN_OBJECT;',
'    APEX_JSON.WRITE(''success'', false);',
'    APEX_JSON.WRITE(''message'', SQLERRM);',
'    APEX_JSON.CLOSE_OBJECT;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>37041656875462713
);
wwv_flow_imp.component_end;
end;
/
