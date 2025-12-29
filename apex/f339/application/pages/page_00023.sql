prompt --application/pages/page_00023
begin
--   Manifest
--     PAGE: 00023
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
 p_id=>23
,p_name=>'RMS-PORTAL-BENE-Telemedicina-Passo 3'
,p_alias=>'RMS-PORTAL-BENE-TELEMEDICINA-PASSO-3'
,p_page_mode=>'MODAL'
,p_step_title=>unistr('Consult\00F3rio Digital')
,p_autocomplete_on_off=>'OFF'
,p_javascript_code=>wwv_flow_string.join(wwv_flow_t_varchar2(
'document.getElementById(''id_botao_finish'').addEventListener(''click'', function() {',
unistr('    // Salva o texto original do bot\00E3o'),
'    var textoOriginal = this.querySelector(''.t-Button-label'').textContent;',
'    ',
'    this.disabled = true;',
'    this.querySelector(''.t-Button-label'').textContent = ''Aguardando...'';',
'    this.classList.add(''botao-processando'');',
'    ',
unistr('    // Monitora se o usu\00E1rio clica "N\00E3o" no SweetAlert'),
'    setTimeout(() => {',
'        const botaoNao = document.querySelector(''.swal2-cancel'');',
'        if (botaoNao) {',
'            botaoNao.addEventListener(''click'', () => {',
unistr('                // Restaura o bot\00E3o ao estado original'),
'                this.disabled = false;',
'                this.querySelector(''.t-Button-label'').textContent = textoOriginal;',
'                this.classList.remove(''botao-processando'');',
'            });',
'        }',
'    }, 100);',
'});'))
,p_javascript_code_onload=>wwv_flow_string.join(wwv_flow_t_varchar2(
'function fncTelefone(){',
'  Swal.fire({icon: ''warning'',',
unistr('             title: ''Solicite o Atendimento pelo n\00FAmero &GLOBAL_TELEFONE_CENTRAL.'','),
'             showConfirmButton: false,',
'             timer: 5000',
'           })',
'}',
'',
'function BtnWhats(){',
unistr(' var URL = "http://wppredirect.tk/go/?p=5511976920714&m=Produto: Cuidar Mais PNB | Nome: &GLOBAL_NOME_USUARIO. | CPF: &GLOBAL_CPF_MASCARA. | Solicita\00E7\00E3o: Telemedicina.";'),
' var win = window.open(URL, "_blank");',
'}',
''))
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'.TextoInformativo{',
'    display: inline!important;',
'}',
'',
'.TextoHeader{',
'    font-weight: bold;',
'    margin-top: 20px;',
'}',
'',
'.TextoBody1{',
'    font-weight: bold;',
'}',
'',
'.botao-processando {',
'    opacity: 0.6;',
'    cursor: not-allowed;',
'}'))
,p_page_template_options=>'#DEFAULT#'
,p_page_component_map=>'16'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(469863330640233100)
,p_plug_name=>'RegionTexto'
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--removeHeader:t-Region--noUI:t-Region--scrollBody:margin-top-md:margin-left-lg:margin-right-lg'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>40
,p_include_in_reg_disp_sel_yn=>'Y'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="TextoInformativo">',
unistr(' <div class="TextoHeader"> Ao clicar em "Iniciar V\00EDdeo Chamada", aguarde e em instantes conectaremos voc\00EA com o nosso consult\00F3rio digital.</div> <br>'),
'',
unistr(' Nessa primeira etapa, o atendimento ser\00E1 feito por um de nossos enfermeiros que ir\00E1 fazer uma avalia\00E7\00E3o inicial e poder\00E1 encaminhar para um m\00E9dico de plant\00E3o se necess\00E1rio.<br><br>'),
'',
unistr(' <div class="TextoBody1">Para uma boa experi\00EAncia no atendimento da &P23_TIPO_SERVICO. segue algumas dicas abaixo:</div><br>'),
' ',
'<ul>',
'<li>Feche outros programas e aplicativos que estejam usando a internet.</li>',
unistr('<li>Procure, na medida do poss\00EDvel, um ambiente calmo e silencioso.</li>'),
'<li>Procure ambientes iluminados por uma fonte de luz artificial ou natural.</li>',
unistr('<li>Procure nivelar a c\00E2mera com a altura dos seus olhos.</li>'),
'</ul>',
'',
'<br>',
'Na tela &P23_TIPO_SERVICO. pode demorar alguns minutos para entrar um enfermeiro.',
'<br><br>',
unistr('Sua sa\00FAde \00E9 muito importante para n\00F3s ! Tenha um bom atendimento.'),
'<br><br>',
'</div>'))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(586173875181016153)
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
 p_id=>wwv_flow_imp.id(586174055044016153)
,p_plug_name=>'Buttons'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(401049327609715723)
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_03'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'TEXT',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(624249335485453989)
,p_plug_name=>unistr('Revis\00E3o dos dados preenchidos')
,p_region_name=>'RegionCanalPreferencia'
,p_region_template_options=>'#DEFAULT#:t-Region--stacked:t-Region--scrollBody:margin-left-lg:margin-right-lg'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>30
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(200182998818739191)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(586174055044016153)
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
 p_id=>wwv_flow_imp.id(200183367399739192)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(586174055044016153)
,p_button_name=>'FINISH'
,p_button_static_id=>'id_botao_finish'
,p_button_action=>'REDIRECT_URL'
,p_button_template_options=>'#DEFAULT#:t-Button--danger:t-Button--iconLeft:t-Button--hoverIconPush'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>unistr('Iniciar V\00EDdeo chamada')
,p_button_position=>'BOTTOM'
,p_button_alignment=>'RIGHT'
,p_button_redirect_url=>'javascript:saveButtonMessage(''FINISH'',''Obrigado por preencher seus dados! Podemos iniciar o procedimento de &P23_TIPO_SERVICO.?'');'
,p_button_css_classes=>'classe_botao_finish'
,p_icon_css_classes=>'fa-video-camera'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(216691964854437601)
,p_branch_name=>'TELECONSULTA_TELEMEDICINA_RMS'
,p_branch_action=>'f?p=235:1:&SESSION.::&DEBUG.::P1_SALA,P1_APP_CALLBACK,P1_VALIDADO,P1_ID_AGENDAMENTO_TELECONSULTA,P1_TIPO_SERVICO,P_COR_1,P_COR_2,P_COR_3,P_COR_4:&P_URL_SALA.,&APP_ID.,Y,&P23_ID_AGENDAMENTO_TELECONSULTA.,&P23_TIPO_SERVICO.,ce1c1c,3f3f40,f6f8fa,f6f8fa'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_when_button_id=>wwv_flow_imp.id(200183367399739192)
,p_branch_sequence=>10
,p_branch_condition_type=>'EXISTS'
,p_branch_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT 1 ',
'  FROM DUAL',
unistr(' WHERE :P23_TIPO_SERVICO = ''Orienta\00E7\00E3o de Sa\00FAde Online'''),
'   AND EXISTS (SELECT 1',
'                 FROM VW_CONTRATO_TELEMEDICINA',
'                WHERE ID_CONTRATO_PLANO  = :GLOBAL_ID_CONTRATO_PLANO)'))
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(231768132110476895)
,p_branch_name=>'TELECONSULTA_TELEPSICOLOGIA_RMS'
,p_branch_action=>'f?p=235:1:&SESSION.::&DEBUG.::P1_SALA,P1_APP_CALLBACK,P1_VALIDADO,P1_ID_AGENDAMENTO_TELECONSULTA,P1_TIPO_SERVICO,P_COR_1,P_COR_2,P_COR_3,P_COR_4:&P_URL_SALA.,&APP_ID.,Y,&P23_ID_AGENDAMENTO_TELECONSULTA.,&P23_TIPO_SERVICO.,ce1c1c,3f3f40,f6f8fa,f6f8fa'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_when_button_id=>wwv_flow_imp.id(200183367399739192)
,p_branch_sequence=>20
,p_branch_condition_type=>'EXISTS'
,p_branch_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT 1 ',
'  FROM DUAL',
' WHERE :P23_TIPO_SERVICO = ''Psicologia On-line''',
'   AND EXISTS (SELECT 1',
'                 FROM VW_CONTRATO_TELEPSICOLOGIA',
'                WHERE ID_CONTRATO_PLANO  = :GLOBAL_ID_CONTRATO_PLANO)'))
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(153863339365277594)
,p_branch_name=>'TELECONSULTA_APOIO_EMOCIONAL_RMS'
,p_branch_action=>'f?p=235:1:&SESSION.::&DEBUG.::P1_SALA,P1_APP_CALLBACK,P1_VALIDADO,P1_ID_AGENDAMENTO_TELECONSULTA,P1_TIPO_SERVICO,P_COR_1,P_COR_2,P_COR_3,P_COR_4:&P_URL_SALA.,&APP_ID.,Y,&P23_ID_AGENDAMENTO_TELECONSULTA.,&P23_TIPO_SERVICO.,ce1c1c,3f3f40,f6f8fa,f6f8fa'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_when_button_id=>wwv_flow_imp.id(200183367399739192)
,p_branch_sequence=>30
,p_branch_condition_type=>'EXISTS'
,p_branch_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT 1 ',
'  FROM DUAL',
' WHERE :P23_TIPO_SERVICO = ''Apoio Emocional''',
'   AND EXISTS (SELECT 1',
'                 FROM VW_CONTRATO_APOIO_EMOCIONAL',
'                WHERE ID_CONTRATO_PLANO  = :GLOBAL_ID_CONTRATO_PLANO)'))
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(179057735152713687)
,p_branch_name=>'TELECONSULTA_APOIO_NUTRI_RMS'
,p_branch_action=>'f?p=235:1:&SESSION.::&DEBUG.::P1_SALA,P1_APP_CALLBACK,P1_VALIDADO,P1_ID_AGENDAMENTO_TELECONSULTA,P1_TIPO_SERVICO,P_COR_1,P_COR_2,P_COR_3,P_COR_4:&P_URL_SALA.,&APP_ID.,Y,&P23_ID_AGENDAMENTO_TELECONSULTA.,&P23_TIPO_SERVICO.,621694,3f3f40,f6f8fa,f6f8fa'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_when_button_id=>wwv_flow_imp.id(200183367399739192)
,p_branch_sequence=>40
,p_branch_condition_type=>'EXISTS'
,p_branch_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT 1 ',
'  FROM DUAL',
' WHERE :P23_TIPO_SERVICO = ''Apoio Nutri Online''',
'   AND EXISTS (SELECT 1',
'                 FROM VW_CONTRATO_APOIO_NUTRI',
'                WHERE ID_CONTRATO_PLANO  = :GLOBAL_ID_CONTRATO_PLANO)'))
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(200191181663739202)
,p_branch_name=>'BTN_PREVIOUS'
,p_branch_action=>'f?p=&APP_ID.:22:&SESSION.::&DEBUG.::P22_TIPO_SERVICO:&P23_TIPO_SERVICO.&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_when_button_id=>wwv_flow_imp.id(200182998818739191)
,p_branch_sequence=>50
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(231767924553476893)
,p_name=>'P23_TIPO_SERVICO'
,p_item_sequence=>180
,p_item_plug_id=>wwv_flow_imp.id(624249335485453989)
,p_prompt=>unistr('Tipo de Servi\00E7o:')
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_field_template=>wwv_flow_imp.id(401136623207715780)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(416276218250578322)
,p_name=>'P23_ID_AGENDAMENTO_TELECONSULTA'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(624249335485453989)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(417313954713990821)
,p_name=>'P23_DSP_BENEFICIARIO'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(624249335485453989)
,p_prompt=>unistr('Usu\00E1rio')
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_field_template=>wwv_flow_imp.id(401136623207715780)
,p_item_template_options=>'#DEFAULT#'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(417316378754990845)
,p_name=>'P23_SINTOMAS'
,p_item_sequence=>160
,p_item_plug_id=>wwv_flow_imp.id(624249335485453989)
,p_prompt=>'Sintomas:'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_field_template=>wwv_flow_imp.id(401136623207715780)
,p_item_template_options=>'#DEFAULT#'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(417316523796990846)
,p_name=>'P23_OUTROS_SINTOMAS'
,p_item_sequence=>170
,p_item_plug_id=>wwv_flow_imp.id(624249335485453989)
,p_prompt=>'Outros Sintomas:'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_display_when=>'P23_OUTROS_SINTOMAS'
,p_display_when_type=>'ITEM_IS_NOT_NULL'
,p_field_template=>wwv_flow_imp.id(401136623207715780)
,p_item_template_options=>'#DEFAULT#'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(417584598255221864)
,p_name=>'P23_ALTURA'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(624249335485453989)
,p_prompt=>'Sua altura:'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(401136623207715780)
,p_item_template_options=>'#DEFAULT#'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(417584836580224143)
,p_name=>'P23_PESO'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(624249335485453989)
,p_prompt=>'Seu peso:'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(401136623207715780)
,p_item_template_options=>'#DEFAULT#'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(417585210895225865)
,p_name=>'P23_CARDIACO'
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(624249335485453989)
,p_prompt=>unistr('Problema card\00EDaco:')
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_named_lov=>'LOV_SIM_NAO'
,p_lov=>'.'||wwv_flow_imp.id(406944670734801002)||'.'
,p_field_template=>wwv_flow_imp.id(401136623207715780)
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(417585689367227674)
,p_name=>'P23_FUMANTE'
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_imp.id(624249335485453989)
,p_prompt=>'Fumante:'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(401136623207715780)
,p_item_template_options=>'#DEFAULT#'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(417586028386229153)
,p_name=>'P23_DIABETICO'
,p_item_sequence=>90
,p_item_plug_id=>wwv_flow_imp.id(624249335485453989)
,p_prompt=>unistr('Diab\00E9tico:')
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_named_lov=>'LOV_SIM_NAO'
,p_lov=>'.'||wwv_flow_imp.id(406944670734801002)||'.'
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(401136623207715780)
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(417586308871230697)
,p_name=>'P23_PRESSAO_ALTA'
,p_item_sequence=>100
,p_item_plug_id=>wwv_flow_imp.id(624249335485453989)
,p_prompt=>unistr('Press\00E3o alta:')
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_named_lov=>'LOV_SIM_NAO'
,p_lov=>'.'||wwv_flow_imp.id(406944670734801002)||'.'
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(401136623207715780)
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(417586742695232040)
,p_name=>'P23_ASMA_BRONQUITE'
,p_item_sequence=>110
,p_item_plug_id=>wwv_flow_imp.id(624249335485453989)
,p_prompt=>'Asma ou bronquite:'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_named_lov=>'LOV_SIM_NAO'
,p_lov=>'.'||wwv_flow_imp.id(406944670734801002)||'.'
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(401136623207715780)
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(417587082348233488)
,p_name=>'P23_ALGUM_MEDICAMENTO'
,p_item_sequence=>120
,p_item_plug_id=>wwv_flow_imp.id(624249335485453989)
,p_prompt=>'Algum medicamento:'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_named_lov=>'LOV_SIM_NAO'
,p_lov=>'.'||wwv_flow_imp.id(406944670734801002)||'.'
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(401136623207715780)
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(417587368136234772)
,p_name=>'P23_GRAVIDA'
,p_item_sequence=>130
,p_item_plug_id=>wwv_flow_imp.id(624249335485453989)
,p_prompt=>unistr('Est\00E1 gr\00E1vida?')
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_named_lov=>'LOV_SIM_NAO'
,p_lov=>'.'||wwv_flow_imp.id(406944670734801002)||'.'
,p_display_when=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
' V_VALIDA NUMBER;',
'BEGIN',
' SELECT COUNT(1)',
'   INTO V_VALIDA',
'   FROM RMS_CLIENTE_BENEFICIARIO',
'  WHERE ID   = :P23_ID_BENEFICIARIO',
'    AND SEXO = ''F'';',
'',
' IF V_VALIDA > 0 THEN',
'  RETURN TRUE;',
' END IF;',
'END;'))
,p_display_when2=>'PLSQL'
,p_display_when_type=>'FUNCTION_BODY'
,p_field_template=>wwv_flow_imp.id(401136623207715780)
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(417587814097236496)
,p_name=>'P23_AMAMENTANDO'
,p_item_sequence=>140
,p_item_plug_id=>wwv_flow_imp.id(624249335485453989)
,p_prompt=>unistr('Est\00E1 amamentando?')
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_named_lov=>'LOV_SIM_NAO'
,p_lov=>'.'||wwv_flow_imp.id(406944670734801002)||'.'
,p_begin_on_new_line=>'N'
,p_display_when=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
' V_VALIDA NUMBER;',
'BEGIN',
' SELECT COUNT(1)',
'   INTO V_VALIDA',
'   FROM RMS_CLIENTE_BENEFICIARIO',
'  WHERE ID   = :P23_ID_BENEFICIARIO',
'    AND SEXO = ''F'';',
'',
' IF V_VALIDA > 0 THEN',
'  RETURN TRUE;',
' END IF;',
'END;'))
,p_display_when2=>'PLSQL'
,p_display_when_type=>'FUNCTION_BODY'
,p_field_template=>wwv_flow_imp.id(401136623207715780)
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(417588173566239110)
,p_name=>'P23_QUAL_MEDICAMENTO'
,p_item_sequence=>150
,p_item_plug_id=>wwv_flow_imp.id(624249335485453989)
,p_prompt=>'Medicamento:'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_field_template=>wwv_flow_imp.id(401136623207715780)
,p_item_template_options=>'#DEFAULT#'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(417695616876862090)
,p_name=>'P23_IDADE'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(624249335485453989)
,p_prompt=>unistr('Faixa et\00E1ria:')
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_lov=>'STATIC:Menor de 18 anos;Menor de 18 anos,18 - 24 anos;18 - 24 anos,24 - 34 anos;24 - 34 anos,35 - 44 anos;35 - 44 anos,45 - 54 anos;45 - 54 anos,55 - 64 anos;55 - 64 anos,65 +;65 +'
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(401136623207715780)
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(586177878638016158)
,p_name=>'P23_ID_BENEFICIARIO'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(624249335485453989)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(200190240531739201)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'PRC_SALA_TELECONSULTA_TELEMEDICINA'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'CURSOR C_DADOS IS',
'SELECT CLBE.ID',
' ,     CLI.ID ID_CLIENTE',
' ,     COTE.NOME_FORNECEDOR FORNECEDOR',
' ,     COTE.PAGINA_FLUXO',
' ,     NVL(CLBE.STATUS_PESSOA_TOPMED, 0) STATUS_TOPMED',
' ,     CLBE.DATA_STATUS_PESSOA_TOPMED',
' ,     NVL(CLBE.STATUS_PESSOA_ASQ, 0) STATUS_ASQ',
' ,     CLBE.DATA_STATUS_PESSOA_ASQ',
' ,     CLBE.ID_BENEFICIARIO_ASQ',
' ,     CLBE.ID_DSMPI_ASQ',
' ,     COTE.ATRIBUTO_CONTRATO',
'  FROM RMS_CLIENTE_BENEFICIARIO CLBE',
'  ,    VW_CONTRATO_TELEMEDICINA COTE',
'  ,    RMS_CLIENTE CLI',
' WHERE CLBE.ID_CONTRATO_PLANO = COTE.ID_CONTRATO_PLANO',
'   AND CLBE.ID_CLIENTE        = CLI.ID',
'   AND CLBE.ID                = :GLOBAL_ID_CLIENTE_BENEFICIARIO;',
'',
'V_DADOS C_DADOS%ROWTYPE;',
'V_ERRO  VARCHAR2(4000);',
'V_URL   VARCHAR2(4000);',
'--',
'R_NO_DATA_FOUND EXCEPTION;',
'BEGIN',
'',
'   --',
'   OPEN C_DADOS;',
'    FETCH C_DADOS INTO V_DADOS;',
'   --',
'    IF C_DADOS%NOTFOUND',
'     THEN',
'       RAISE R_NO_DATA_FOUND;',
'    END IF;',
'   --  ',
'    CLOSE C_DADOS; ',
'  --',
'   :P11_IDSALA                  := '''';',
'   :P11_ID                      := '''';',
'   :P11_CPF_BENEFICIARIO        := '''';',
'   :P11_ID_CLIENTE_BENEFICIARIO := '''';',
'   :P11_RETORNO                 := '''';',
'   :P11_JSON_RETORNO            := '''';',
'   :P11_JSON_ENVIO              := '''';',
'   :P11_URL_SALA                := '''';',
'   :P11_ID_REUNIAO_WHEREBY      := '''';',
'   :P11_ID_USUARIO_TOPMED       := '''';',
'  ',
'   PKG_TELECONSULTA.PRC_TELECONSULTA(P_IDADE                        => :P20_IDADE,',
'                                     P_PESO                         => :P20_PESO,',
'                                     P_ALTURA                       => TO_NUMBER(REPLACE(REPLACE(:P20_ALTURA, '',''), ''.'')) / 100,',
'                                     P_FUMANTE                      => :P20_FUMANTE,',
'                                     P_DIABETICO                    => :P20_DIABETICO,',
'                                     P_PRESSAO_ALTA                 => :P20_PRESSAO_ALTA,',
'                                     P_CARDIACO                     => :P20_CARDIACO,',
'                                     P_ASMA_BRONQUITE               => :P20_ASMA_BRONQUITE,',
'                                     P_GRAVIDA                      => :P20_GRAVIDA,',
'                                     P_AMAMENTANDO                  => :P20_AMAMENTANDO,',
'                                     P_ID_SINTOMA                   => :P22_ID_SINTOMA,',
'                                     P_OUTROS_SINTOMAS              => :P22_OUTROS_SINTOMAS,',
'                                     P_ALGUM_MEDICAMENTO            => :P20_ALGUM_MEDICAMENTO,',
'                                     P_QUAL_MEDICAMENTO             => :P20_QUAL_MEDICAMENTO,',
'                                     P_ID_CLIENTE_BENEFICIARIO      => :P23_ID_BENEFICIARIO,',
'                                     P_STA_PLATAFORMA               => ''W'',',
'                                     PO_ID_AGENDAMENTO_TELECONSULTA => :P23_ID_AGENDAMENTO_TELECONSULTA);',
'  ',
'  --',
'   IF V_DADOS.FORNECEDOR = ''ASQ''',
'    THEN',
'      --',
'       PKG_INTEGRACOES_ASQ.PRC_GERA_URL_SALA (PO_STATUS_CODE => V_DADOS.STATUS_ASQ,',
'                                              PO_URL         => :P_URL_SALA,',
'                                              PO_URL_ADMIN   => :P_URL_SALA_ADMIN );',
'      --',
'       PKG_INTEGRACOES_ASQ.PRC_VINCULO_TELETRIAGEM(P_ID_BENEFICIARIO  => V_DADOS.ID,',
'                                                   P_URL_ADMIN        => :P_URL_SALA_ADMIN,',
'                                                   P_CODIGO_OPERADORA => V_DADOS.ATRIBUTO_CONTRATO);',
'      --',
'   ELSIF V_DADOS.FORNECEDOR = ''RMS''',
'    THEN',
'      --',
'    ',
'       PKG_TELECONSULTA.PRC_INGRESSA_USUARIO_TELETRIAGEM (P_ID_BENEFICIARIO => V_DADOS.ID, ',
'                                                          PO_NOME_SALA      => :P_URL_SALA);',
'      --',
'       ',
'       UPDATE CRM_AGENDAMENTO_TELECONSULTA',
'          SET URL_SALA = :P_URL_SALA',
'        WHERE ID       = :P23_ID_AGENDAMENTO_TELECONSULTA;',
'',
'       -- INICIO 20096 - Ajuste APEX 10/07/2024 ',
'       UPDATE RMS_TELETRIAGEM',
'          SET TIPO_SERVICO = :P23_TIPO_SERVICO',
'        WHERE NOME_SALA = :P_URL_SALA;',
'       -- FIM 20096 - Ajuste APEX 10/07/2024',
'      --',
'   ELSIF V_DADOS.FORNECEDOR = ''TOPMED''',
'    THEN',
'      --',
'       :P11_ID 		                := :P23_ID_AGENDAMENTO_TELECONSULTA;',
'       :P11_ID_CLIENTE_BENEFICIARIO := :P23_ID_BENEFICIARIO;',
'      --',
'',
'       V_URL := APEX_PAGE.GET_URL (P_APPLICATION => :APP_ID',
'                              ,P_PAGE        => V_DADOS.PAGINA_FLUXO',
'                              ,P_ITEMS       => ''P74_ID_VIDEO''',
'                              ,P_VALUES      => :P23_ID_AGENDAMENTO_TELECONSULTA);',
'                             -- RAISE_APPLICATION_ERROR(-20001,V_URL);',
'       -- ',
'       APEX_UTIL.REDIRECT_URL (P_URL => V_URL); ',
'',
'   END IF;',
'  --',
'',
'  EXCEPTION',
'         WHEN R_NO_DATA_FOUND THEN',
unistr('          APEX_ERROR.ADD_ERROR (P_MESSAGE          => ''Dados do servi\00E7o n\00E3o encontrados. Entre em contato com nossa central.'','),
'                                P_DISPLAY_LOCATION => APEX_ERROR.C_INLINE_IN_NOTIFICATION );',
'',
'         WHEN OTHERS THEN',
'          V_ERRO := SQLERRM;',
'         -- ',
'          APEX_ERROR.ADD_ERROR (P_MESSAGE          => ''Ocorreu um erro! Entre em contato com a central e apresente o erro: '' || V_ERRO,',
'                               P_DISPLAY_LOCATION => APEX_ERROR.C_INLINE_IN_NOTIFICATION );',
'       --',
'',
'END; '))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(200183367399739192)
,p_process_when=>'P23_TIPO_SERVICO'
,p_process_when_type=>'VAL_OF_ITEM_IN_COND_EQ_COND2'
,p_process_when2=>unistr('Orienta\00E7\00E3o de Sa\00FAde Online')
,p_internal_uid=>81057807328697018
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(231768176139476896)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'PRC_SALA_TELECONSULTA_TELEPSICOLOGIA'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'CURSOR C_DADOS IS',
'SELECT CLBE.ID',
' ,     CLI.ID ID_CLIENTE',
' ,     COTE.NOME_FORNECEDOR FORNECEDOR',
' ,     COTE.PAGINA_FLUXO',
' ,     NVL(CLBE.STATUS_PESSOA_TOPMED, 0) STATUS_TOPMED',
' ,     CLBE.DATA_STATUS_PESSOA_TOPMED',
' ,     NVL(CLBE.STATUS_PESSOA_ASQ, 0) STATUS_ASQ',
' ,     CLBE.DATA_STATUS_PESSOA_ASQ',
' ,     CLBE.ID_BENEFICIARIO_ASQ',
' ,     CLBE.ID_DSMPI_ASQ',
' ,     COTE.ATRIBUTO_CONTRATO',
'  FROM RMS_CLIENTE_BENEFICIARIO CLBE',
'  ,    VW_CONTRATO_TELEPSICOLOGIA COTE',
'  ,    RMS_CLIENTE CLI',
' WHERE CLBE.ID_CONTRATO_PLANO = COTE.ID_CONTRATO_PLANO',
'   AND CLBE.ID_CLIENTE        = CLI.ID',
'   AND CLBE.ID                = :GLOBAL_ID_CLIENTE_BENEFICIARIO;   ',
'--',
'V_DADOS C_DADOS%ROWTYPE;',
'V_ERRO  VARCHAR2(4000);',
'V_URL   VARCHAR2(4000);',
'--',
'R_NO_DATA_FOUND EXCEPTION;',
'BEGIN',
'',
'  --',
'   OPEN C_DADOS;',
'    FETCH C_DADOS INTO V_DADOS;',
'   --',
'    IF C_DADOS%NOTFOUND',
'     THEN',
'       RAISE R_NO_DATA_FOUND;',
'    END IF;',
'   --  ',
'    CLOSE C_DADOS; ',
'   ',
'  --',
'   :P11_IDSALA                  := '''';',
'   :P11_ID                      := '''';',
'   :P11_CPF_BENEFICIARIO        := '''';',
'   :P11_ID_CLIENTE_BENEFICIARIO := '''';',
'   :P11_RETORNO                 := '''';',
'   :P11_JSON_RETORNO            := '''';',
'   :P11_JSON_ENVIO              := '''';',
'   :P11_URL_SALA                := '''';',
'   :P11_ID_REUNIAO_WHEREBY      := '''';',
'   :P11_ID_USUARIO_TOPMED       := '''';',
'  ',
'   PKG_TELECONSULTA.PRC_TELECONSULTA(P_IDADE                        => :P20_IDADE,',
'                                     P_PESO                         => :P20_PESO,',
'                                     P_ALTURA                       => TO_NUMBER(REPLACE(REPLACE(:P20_ALTURA, '',''), ''.'')) / 100,',
'                                     P_FUMANTE                      => :P20_FUMANTE,',
'                                     P_DIABETICO                    => :P20_DIABETICO,',
'                                     P_PRESSAO_ALTA                 => :P20_PRESSAO_ALTA,',
'                                     P_CARDIACO                     => :P20_CARDIACO,',
'                                     P_ASMA_BRONQUITE               => :P20_ASMA_BRONQUITE,',
'                                     P_GRAVIDA                      => :P20_GRAVIDA,',
'                                     P_AMAMENTANDO                  => :P20_AMAMENTANDO,',
'                                     P_ID_SINTOMA                   => :P22_ID_SINTOMA,',
'                                     P_OUTROS_SINTOMAS              => :P22_OUTROS_SINTOMAS,',
'                                     P_ALGUM_MEDICAMENTO            => :P20_ALGUM_MEDICAMENTO,',
'                                     P_QUAL_MEDICAMENTO             => :P20_QUAL_MEDICAMENTO,',
'                                     P_ID_CLIENTE_BENEFICIARIO      => :P23_ID_BENEFICIARIO,',
'                                     P_STA_PLATAFORMA               => ''W'',',
'                                     PO_ID_AGENDAMENTO_TELECONSULTA => :P23_ID_AGENDAMENTO_TELECONSULTA);',
'  --',
'   IF V_DADOS.FORNECEDOR = ''ASQ''',
'    THEN',
'      --',
'       PKG_INTEGRACOES_ASQ.PRC_GERA_URL_SALA (PO_STATUS_CODE => V_DADOS.STATUS_ASQ,',
'                                              PO_URL         => :P_URL_SALA,',
'                                              PO_URL_ADMIN   => :P_URL_SALA_ADMIN );',
'      --',
'       PKG_INTEGRACOES_ASQ.PRC_VINCULO_TELETRIAGEM(P_ID_BENEFICIARIO  => V_DADOS.ID,',
'                                                   P_URL_ADMIN        => :P_URL_SALA_ADMIN,',
'                                                   P_CODIGO_OPERADORA => V_DADOS.ATRIBUTO_CONTRATO);',
'      --',
'   ELSIF V_DADOS.FORNECEDOR = ''RMS''',
'    THEN',
'      --',
'       PKG_TELECONSULTA.PRC_INGRESSA_USUARIO_TELETRIAGEM (P_ID_BENEFICIARIO => V_DADOS.ID, ',
'                                                          PO_NOME_SALA      => :P_URL_SALA);',
'      --',
'       UPDATE CRM_AGENDAMENTO_TELECONSULTA',
'          SET URL_SALA = :P_URL_SALA',
'        WHERE ID       = :P23_ID_AGENDAMENTO_TELECONSULTA;',
'',
'       -- INICIO 20096 - Ajuste APEX 10/07/2024 ',
'       UPDATE RMS_TELETRIAGEM',
'          SET TIPO_SERVICO = :P23_TIPO_SERVICO',
'        WHERE NOME_SALA = :P_URL_SALA;',
'       -- FIM 20096 - Ajuste APEX 10/07/2024',
'      --',
'   ELSIF V_DADOS.FORNECEDOR = ''TOPMED''',
'    THEN',
'      --',
'       :P11_ID 		                := :P23_ID_AGENDAMENTO_TELECONSULTA;',
'       :P11_ID_CLIENTE_BENEFICIARIO := :P23_ID_BENEFICIARIO;',
'      --',
'',
'       V_URL := APEX_PAGE.GET_URL (P_APPLICATION => :APP_ID',
'                              ,P_PAGE        => V_DADOS.PAGINA_FLUXO',
'                              ,P_ITEMS       => ''P74_ID_VIDEO''',
'                              ,P_VALUES      => :P23_ID_AGENDAMENTO_TELECONSULTA);',
'                             -- RAISE_APPLICATION_ERROR(-20001,V_URL);',
'       -- ',
'       APEX_UTIL.REDIRECT_URL (P_URL => V_URL); ',
'',
'   END IF;',
' ',
'  --',
'   EXCEPTION',
'     WHEN R_NO_DATA_FOUND THEN',
unistr('      APEX_ERROR.ADD_ERROR (P_MESSAGE          => ''Dados do servi\00E7o n\00E3o encontrados. Entre em contato com nossa central.'','),
'                            P_DISPLAY_LOCATION => APEX_ERROR.C_INLINE_IN_NOTIFICATION );',
'',
'     WHEN OTHERS THEN',
'      V_ERRO := SQLERRM;',
'     -- ',
'      APEX_ERROR.ADD_ERROR (P_MESSAGE          => ''Ocorreu um erro! Entre em contato com a central e apresente o erro: '' || V_ERRO,',
'                           P_DISPLAY_LOCATION => APEX_ERROR.C_INLINE_IN_NOTIFICATION );',
'   --',
' ',
'END; '))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(200183367399739192)
,p_process_when=>'P23_TIPO_SERVICO'
,p_process_when_type=>'VAL_OF_ITEM_IN_COND_EQ_COND2'
,p_process_when2=>'Psicologia On-line'
,p_internal_uid=>112635742936434713
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(153863235590277593)
,p_process_sequence=>30
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'PRC_SALA_TELECONSULTA_APOIO_EMOCIONAL'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'CURSOR C_DADOS IS',
'SELECT CLBE.ID',
' ,     CLI.ID ID_CLIENTE',
' ,     COTE.NOME_FORNECEDOR FORNECEDOR',
' ,     COTE.PAGINA_FLUXO',
' ,     NVL(CLBE.STATUS_PESSOA_TOPMED, 0) STATUS_TOPMED',
' ,     CLBE.DATA_STATUS_PESSOA_TOPMED',
' ,     NVL(CLBE.STATUS_PESSOA_ASQ, 0) STATUS_ASQ',
' ,     CLBE.DATA_STATUS_PESSOA_ASQ',
' ,     CLBE.ID_BENEFICIARIO_ASQ',
' ,     CLBE.ID_DSMPI_ASQ',
' ,     COTE.ATRIBUTO_CONTRATO',
'  FROM RMS_CLIENTE_BENEFICIARIO CLBE',
'  ,    VW_CONTRATO_APOIO_EMOCIONAL COTE',
'  ,    RMS_CLIENTE CLI',
' WHERE CLBE.ID_CONTRATO_PLANO = COTE.ID_CONTRATO_PLANO',
'   AND CLBE.ID_CLIENTE        = CLI.ID',
'   AND CLBE.ID                = :GLOBAL_ID_CLIENTE_BENEFICIARIO;   ',
'--',
'V_DADOS C_DADOS%ROWTYPE;',
'V_ERRO  VARCHAR2(4000);',
'V_URL   VARCHAR2(4000);',
'--',
'R_NO_DATA_FOUND EXCEPTION;',
'BEGIN',
'',
'  --',
'   OPEN C_DADOS;',
'    FETCH C_DADOS INTO V_DADOS;',
'   --',
'    IF C_DADOS%NOTFOUND',
'     THEN',
'       RAISE R_NO_DATA_FOUND;',
'    END IF;',
'   --  ',
'    CLOSE C_DADOS; ',
'   ',
'  --',
'   :P11_IDSALA                  := '''';',
'   :P11_ID                      := '''';',
'   :P11_CPF_BENEFICIARIO        := '''';',
'   :P11_ID_CLIENTE_BENEFICIARIO := '''';',
'   :P11_RETORNO                 := '''';',
'   :P11_JSON_RETORNO            := '''';',
'   :P11_JSON_ENVIO              := '''';',
'   :P11_URL_SALA                := '''';',
'   :P11_ID_REUNIAO_WHEREBY      := '''';',
'   :P11_ID_USUARIO_TOPMED       := '''';',
'  ',
'   PKG_TELECONSULTA.PRC_TELECONSULTA(P_IDADE                        => :P20_IDADE,',
'                                     P_PESO                         => :P20_PESO,',
'                                     P_ALTURA                       => TO_NUMBER(REPLACE(REPLACE(:P20_ALTURA, '',''), ''.'')) / 100,',
'                                     P_FUMANTE                      => :P20_FUMANTE,',
'                                     P_DIABETICO                    => :P20_DIABETICO,',
'                                     P_PRESSAO_ALTA                 => :P20_PRESSAO_ALTA,',
'                                     P_CARDIACO                     => :P20_CARDIACO,',
'                                     P_ASMA_BRONQUITE               => :P20_ASMA_BRONQUITE,',
'                                     P_GRAVIDA                      => :P20_GRAVIDA,',
'                                     P_AMAMENTANDO                  => :P20_AMAMENTANDO,',
'                                     P_ID_SINTOMA                   => :P22_ID_SINTOMA,',
'                                     P_OUTROS_SINTOMAS              => :P22_OUTROS_SINTOMAS,',
'                                     P_ALGUM_MEDICAMENTO            => :P20_ALGUM_MEDICAMENTO,',
'                                     P_QUAL_MEDICAMENTO             => :P20_QUAL_MEDICAMENTO,',
'                                     P_ID_CLIENTE_BENEFICIARIO      => :P23_ID_BENEFICIARIO,',
'                                     P_STA_PLATAFORMA               => ''W'',',
'                                     PO_ID_AGENDAMENTO_TELECONSULTA => :P23_ID_AGENDAMENTO_TELECONSULTA);',
'  --',
'   IF V_DADOS.FORNECEDOR = ''ASQ''',
'    THEN',
'      --',
'       PKG_INTEGRACOES_ASQ.PRC_GERA_URL_SALA (PO_STATUS_CODE => V_DADOS.STATUS_ASQ,',
'                                              PO_URL         => :P_URL_SALA,',
'                                              PO_URL_ADMIN   => :P_URL_SALA_ADMIN );',
'      --',
'       PKG_INTEGRACOES_ASQ.PRC_VINCULO_TELETRIAGEM(P_ID_BENEFICIARIO  => V_DADOS.ID,',
'                                                   P_URL_ADMIN        => :P_URL_SALA_ADMIN,',
'                                                   P_CODIGO_OPERADORA => V_DADOS.ATRIBUTO_CONTRATO);',
'      --',
'   ELSIF V_DADOS.FORNECEDOR = ''RMS''',
'    THEN',
'      --',
'       PKG_TELECONSULTA.PRC_INGRESSA_USUARIO_TELETRIAGEM (P_ID_BENEFICIARIO => V_DADOS.ID, ',
'                                                          PO_NOME_SALA      => :P_URL_SALA);',
'      --',
'       UPDATE CRM_AGENDAMENTO_TELECONSULTA',
'          SET URL_SALA = :P_URL_SALA',
'        WHERE ID       = :P23_ID_AGENDAMENTO_TELECONSULTA;',
'',
'       -- INICIO 20096 - Ajuste APEX 10/07/2024 ',
'       UPDATE RMS_TELETRIAGEM',
'          SET TIPO_SERVICO = :P23_TIPO_SERVICO',
'        WHERE NOME_SALA = :P_URL_SALA;',
'       -- FIM 20096 - Ajuste APEX 10/07/2024',
'      --',
'   ELSIF V_DADOS.FORNECEDOR = ''TOPMED''',
'    THEN',
'      --',
'       :P11_ID 		                := :P23_ID_AGENDAMENTO_TELECONSULTA;',
'       :P11_ID_CLIENTE_BENEFICIARIO := :P23_ID_BENEFICIARIO;',
'      --',
'',
'       V_URL := APEX_PAGE.GET_URL (P_APPLICATION => :APP_ID',
'                              ,P_PAGE        => V_DADOS.PAGINA_FLUXO',
'                              ,P_ITEMS       => ''P74_ID_VIDEO''',
'                              ,P_VALUES      => :P23_ID_AGENDAMENTO_TELECONSULTA);',
'                             -- RAISE_APPLICATION_ERROR(-20001,V_URL);',
'       -- ',
'       APEX_UTIL.REDIRECT_URL (P_URL => V_URL); ',
'',
'   END IF;',
' ',
'  --',
'   EXCEPTION',
'     WHEN R_NO_DATA_FOUND THEN',
unistr('      APEX_ERROR.ADD_ERROR (P_MESSAGE          => ''Dados do servi\00E7o n\00E3o encontrados. Entre em contato com nossa central.'','),
'                            P_DISPLAY_LOCATION => APEX_ERROR.C_INLINE_IN_NOTIFICATION );',
'',
'     WHEN OTHERS THEN',
'      V_ERRO := SQLERRM;',
'     -- ',
'      APEX_ERROR.ADD_ERROR (P_MESSAGE          => ''Ocorreu um erro! Entre em contato com a central e apresente o erro: '' || V_ERRO,',
'                           P_DISPLAY_LOCATION => APEX_ERROR.C_INLINE_IN_NOTIFICATION );',
'   --',
' ',
'END; '))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(200183367399739192)
,p_process_when=>'P23_TIPO_SERVICO'
,p_process_when_type=>'VAL_OF_ITEM_IN_COND_EQ_COND2'
,p_process_when2=>'Apoio Emocional'
,p_internal_uid=>34730802387235410
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(179057727679713686)
,p_process_sequence=>40
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'PRC_SALA_TELECONSULTA_APOIO_NUTRI'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'CURSOR C_DADOS IS',
'SELECT CLBE.ID',
' ,     CLI.ID ID_CLIENTE',
' ,     COTE.NOME_FORNECEDOR FORNECEDOR',
' ,     COTE.PAGINA_FLUXO',
' ,     NVL(CLBE.STATUS_PESSOA_TOPMED, 0) STATUS_TOPMED',
' ,     CLBE.DATA_STATUS_PESSOA_TOPMED',
' ,     NVL(CLBE.STATUS_PESSOA_ASQ, 0) STATUS_ASQ',
' ,     CLBE.DATA_STATUS_PESSOA_ASQ',
' ,     CLBE.ID_BENEFICIARIO_ASQ',
' ,     CLBE.ID_DSMPI_ASQ',
' ,     COTE.ATRIBUTO_CONTRATO',
'  FROM RMS_CLIENTE_BENEFICIARIO CLBE',
'  ,    VW_CONTRATO_APOIO_NUTRI COTE',
'  ,    RMS_CLIENTE CLI',
' WHERE CLBE.ID_CONTRATO_PLANO = COTE.ID_CONTRATO_PLANO',
'   AND CLBE.ID_CLIENTE        = CLI.ID',
'   AND CLBE.ID                = :GLOBAL_ID_CLIENTE_BENEFICIARIO;   ',
'--',
'V_DADOS C_DADOS%ROWTYPE;',
'V_ERRO  VARCHAR2(4000);',
'V_URL   VARCHAR2(4000);',
'--',
'R_NO_DATA_FOUND EXCEPTION;',
'BEGIN',
'',
'  --',
'   OPEN C_DADOS;',
'    FETCH C_DADOS INTO V_DADOS;',
'   --',
'    IF C_DADOS%NOTFOUND',
'     THEN',
'       RAISE R_NO_DATA_FOUND;',
'    END IF;',
'   --  ',
'    CLOSE C_DADOS; ',
'   ',
'  --',
'   :P11_IDSALA                  := '''';',
'   :P11_ID                      := '''';',
'   :P11_CPF_BENEFICIARIO        := '''';',
'   :P11_ID_CLIENTE_BENEFICIARIO := '''';',
'   :P11_RETORNO                 := '''';',
'   :P11_JSON_RETORNO            := '''';',
'   :P11_JSON_ENVIO              := '''';',
'   :P11_URL_SALA                := '''';',
'   :P11_ID_REUNIAO_WHEREBY      := '''';',
'   :P11_ID_USUARIO_TOPMED       := '''';',
'  ',
'   PKG_TELECONSULTA.PRC_TELECONSULTA(P_IDADE                        => :P20_IDADE,',
'                                     P_PESO                         => :P20_PESO,',
'                                     P_ALTURA                       => TO_NUMBER(REPLACE(REPLACE(:P20_ALTURA, '',''), ''.'')) / 100,',
'                                     P_FUMANTE                      => :P20_FUMANTE,',
'                                     P_DIABETICO                    => :P20_DIABETICO,',
'                                     P_PRESSAO_ALTA                 => :P20_PRESSAO_ALTA,',
'                                     P_CARDIACO                     => :P20_CARDIACO,',
'                                     P_ASMA_BRONQUITE               => :P20_ASMA_BRONQUITE,',
'                                     P_GRAVIDA                      => :P20_GRAVIDA,',
'                                     P_AMAMENTANDO                  => :P20_AMAMENTANDO,',
'                                     P_ID_SINTOMA                   => :P22_ID_SINTOMA,',
'                                     P_OUTROS_SINTOMAS              => :P22_OUTROS_SINTOMAS,',
'                                     P_ALGUM_MEDICAMENTO            => :P20_ALGUM_MEDICAMENTO,',
'                                     P_QUAL_MEDICAMENTO             => :P20_QUAL_MEDICAMENTO,',
'                                     P_ID_CLIENTE_BENEFICIARIO      => :P23_ID_BENEFICIARIO,',
'                                     P_STA_PLATAFORMA               => ''W'',',
'                                     PO_ID_AGENDAMENTO_TELECONSULTA => :P23_ID_AGENDAMENTO_TELECONSULTA);',
'  --',
'   IF V_DADOS.FORNECEDOR = ''ASQ''',
'    THEN',
'      --',
'       PKG_INTEGRACOES_ASQ.PRC_GERA_URL_SALA (PO_STATUS_CODE => V_DADOS.STATUS_ASQ,',
'                                              PO_URL         => :P_URL_SALA,',
'                                              PO_URL_ADMIN   => :P_URL_SALA_ADMIN );',
'      --',
'       PKG_INTEGRACOES_ASQ.PRC_VINCULO_TELETRIAGEM(P_ID_BENEFICIARIO  => V_DADOS.ID,',
'                                                   P_URL_ADMIN        => :P_URL_SALA_ADMIN,',
'                                                   P_CODIGO_OPERADORA => V_DADOS.ATRIBUTO_CONTRATO);',
'      --',
'   ELSIF V_DADOS.FORNECEDOR = ''RMS''',
'    THEN',
'      --',
'       PKG_TELECONSULTA.PRC_INGRESSA_USUARIO_TELETRIAGEM (P_ID_BENEFICIARIO => V_DADOS.ID, ',
'                                                          PO_NOME_SALA      => :P_URL_SALA);',
'      --',
'       UPDATE CRM_AGENDAMENTO_TELECONSULTA',
'          SET URL_SALA = :P_URL_SALA',
'        WHERE ID       = :P23_ID_AGENDAMENTO_TELECONSULTA;',
'',
'       -- INICIO 20096 - Ajuste APEX 10/07/2024 ',
'       UPDATE RMS_TELETRIAGEM',
'          SET TIPO_SERVICO = :P23_TIPO_SERVICO',
'        WHERE NOME_SALA = :P_URL_SALA;',
'       -- FIM 20096 - Ajuste APEX 10/07/2024',
'      --',
'   ELSIF V_DADOS.FORNECEDOR = ''TOPMED''',
'    THEN',
'      --',
'       :P11_ID 		                := :P23_ID_AGENDAMENTO_TELECONSULTA;',
'       :P11_ID_CLIENTE_BENEFICIARIO := :P23_ID_BENEFICIARIO;',
'      --',
'',
'       V_URL := APEX_PAGE.GET_URL (P_APPLICATION => :APP_ID',
'                              ,P_PAGE        => V_DADOS.PAGINA_FLUXO',
'                              ,P_ITEMS       => ''P74_ID_VIDEO''',
'                              ,P_VALUES      => :P23_ID_AGENDAMENTO_TELECONSULTA);',
'                             -- RAISE_APPLICATION_ERROR(-20001,V_URL);',
'       -- ',
'       APEX_UTIL.REDIRECT_URL (P_URL => V_URL); ',
'',
'   END IF;',
' ',
'  --',
'   EXCEPTION',
'     WHEN R_NO_DATA_FOUND THEN',
unistr('      APEX_ERROR.ADD_ERROR (P_MESSAGE          => ''Dados do servi\00E7o n\00E3o encontrados. Entre em contato com nossa central.'','),
'                            P_DISPLAY_LOCATION => APEX_ERROR.C_INLINE_IN_NOTIFICATION );',
'',
'     WHEN OTHERS THEN',
'      V_ERRO := SQLERRM;',
'     -- ',
'      APEX_ERROR.ADD_ERROR (P_MESSAGE          => ''Ocorreu um erro! Entre em contato com a central e apresente o erro: '' || V_ERRO,',
'                           P_DISPLAY_LOCATION => APEX_ERROR.C_INLINE_IN_NOTIFICATION );',
'   --',
' ',
'END; '))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(200183367399739192)
,p_process_when=>'P23_TIPO_SERVICO'
,p_process_when_type=>'VAL_OF_ITEM_IN_COND_EQ_COND2'
,p_process_when2=>'Apoio Nutri Online'
,p_internal_uid=>59925294476671503
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(200190676349739202)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'PRC_CARREGA_DADOS'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
' :P23_IDADE             := :P20_IDADE;',
' :P23_ALTURA            := :P20_ALTURA|| '' metros.'';',
' :P23_PESO              := :P20_PESO||'' kg.'';',
unistr(' :P23_CARDIACO          := CASE WHEN :P20_CARDIACO          = 1 THEN ''Sim'' ELSE ''N\00E3o'' END;'),
unistr(' :P23_FUMANTE           := CASE WHEN :P20_FUMANTE           = 1 THEN ''Sim'' ELSE ''N\00E3o'' END;'),
unistr(' :P23_DIABETICO         := CASE WHEN :P20_DIABETICO         = 1 THEN ''Sim'' ELSE ''N\00E3o'' END;'),
unistr(' :P23_PRESSAO_ALTA      := CASE WHEN :P20_PRESSAO_ALTA      = 1 THEN ''Sim'' ELSE ''N\00E3o'' END;'),
unistr(' :P23_ASMA_BRONQUITE    := CASE WHEN :P20_ASMA_BRONQUITE    = 1 THEN ''Sim'' ELSE ''N\00E3o'' END;'),
unistr(' :P23_ALGUM_MEDICAMENTO := CASE WHEN :P20_ALGUM_MEDICAMENTO = 1 THEN ''Sim'' ELSE ''N\00E3o'' END;'),
unistr(' :P23_GRAVIDA           := CASE WHEN :P20_GRAVIDA           = 1 THEN ''Sim'' ELSE ''N\00E3o'' END;'),
unistr(' :P23_AMAMENTANDO       := CASE WHEN :P20_AMAMENTANDO       = 1 THEN ''Sim'' ELSE ''N\00E3o'' END;'),
' :P23_QUAL_MEDICAMENTO  := :P20_QUAL_MEDICAMENTO;',
' :P23_ID_BENEFICIARIO   := :P20_ID_BENEFICIARIO;',
' :P23_OUTROS_SINTOMAS   := :P22_OUTROS_SINTOMAS;',
'',
' BEGIN',
'  SELECT LISTAGG(NOME, '', '')',
'    INTO :P23_SINTOMAS',
'    FROM BNF_SINTOMA',
'   WHERE ID IN (SELECT COLUMN_VALUE',
'                  FROM (STRING_CONVERSION_K.string_to_rows(:P22_ID_SINTOMA,'':'')));',
' EXCEPTION WHEN NO_DATA_FOUND THEN',
'  :P23_SINTOMAS := NULL;',
' END;',
'',
' BEGIN',
'  SELECT NOME',
'    INTO :P23_DSP_BENEFICIARIO',
'    FROM RMS_CLIENTE_BENEFICIARIO',
'   WHERE ID = :P23_ID_BENEFICIARIO;',
' EXCEPTION WHEN NO_DATA_FOUND THEN',
'  :P23_DSP_BENEFICIARIO := NULL;',
' END;',
'',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>81058243146697019
);
wwv_flow_imp.component_end;
end;
/
