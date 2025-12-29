prompt --application/pages/page_00444
begin
--   Manifest
--     PAGE: 00444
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
 p_id=>444
,p_name=>'bkp-carteirinha'
,p_alias=>'BKP-CARTEIRINHA'
,p_page_mode=>'MODAL'
,p_step_title=>'bkp-carteirinha'
,p_autocomplete_on_off=>'OFF'
,p_javascript_code=>wwv_flow_string.join(wwv_flow_t_varchar2(
'function checkMobile() { ',
' if( navigator.userAgent.match(/Android/i)',
' || navigator.userAgent.match(/webOS/i)',
' || navigator.userAgent.match(/iPhone/i)',
' || navigator.userAgent.match(/iPad/i)',
' || navigator.userAgent.match(/iPod/i)',
' || navigator.userAgent.match(/BlackBerry/i)',
' || navigator.userAgent.match(/Windows Phone/i)',
' ){',
'    apex.item("P12_MOBILE").setValue(1);',
'  }',
' else {',
'     apex.item("P12_MOBILE").setValue(0);',
'  }',
'};',
'',
''))
,p_css_file_urls=>wwv_flow_string.join(wwv_flow_t_varchar2(
'',
'    ',
'    '))
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'/*carterinha*/',
'#cartaoWeb { ',
'    margin-left: auto;',
'    margin-right: auto;  ',
'    width: 379px;',
'    height: 240px;',
'    background: url("#APP_IMAGES#Carteirinha-rms-epharma.png");',
'    background-size: cover;',
'    border-radius: 8px;',
'    margin-top: 4px;',
'}',
'#cartaoMobile {   ',
'    margin-top: 100px;',
'    -webkit-transform: rotate(90deg);',
'    width: 358px;',
'    height: 226px;',
'    background: url("#APP_IMAGES#Carteirinha-rms-epharma.png");',
'    background-size: cover;',
'    border-radius: 8px;',
'}',
'#cardMobile{',
'    height: 600px;',
'}',
'',
'}',
'  margin: 2em auto;',
'}',
'',
'    ',
'',
'#left, #right {',
'    width: 50%; ',
'    margin:5px; ',
'    padding: 1em;',
'    background: white;  ',
'}',
'',
'#left {   ',
'    float: left;',
'    margin-top: 95px;  ',
'}',
'',
'#right {   ',
'    float: right;',
'    margin-top: 77px;',
'    margin-right: 20px;',
'}',
'',
'#nome {',
'    margin-left: 35px;',
'    font-weight: 400;',
'    font-size: 13px;',
'    text-transform: uppercase;',
'    font-family: ''Source Code Pro'', monospace;',
'    color: #ffffff;',
'    margin-bottom: -17px;',
'    width: 170px;',
'}',
'',
'#cpf {',
'    margin-left: 35px;',
'    font-size: 12px;',
'    font-family: ''Source Code Pro'', monospace;',
'    color: #ffffff;',
'    text-transform: uppercase;',
'}',
'',
'',
'#dataNascimento {    ',
'    font-size: 12px;',
'    font-family: ''Source Code Pro'', monospace;',
'    margin-bottom: -15px;',
'    margin-right: 14px;',
'    color: #ffffff;',
'    text-transform: uppercase;',
'}',
'',
'#dataValidade {    ',
'    font-size: 12px;',
'    text-transform: uppercase;',
'    font-family: ''Source Code Pro'', monospace;',
'    color: #ffffff;',
'        }',
'					',
'',
'',
'/* title */',
'',
'#Carterinha_heading {',
'    font-size: 25px;',
'    font-weight: 600;',
'    margin-bottom: 10px;',
'    margin-left: 15px;',
'}',
''))
,p_step_template=>wwv_flow_imp.id(251255879017003865)
,p_page_template_options=>'#DEFAULT#'
,p_page_comment=>wwv_flow_string.join(wwv_flow_t_varchar2(
'/*carterinha*/',
'#cartaoPernambucanas {   ',
'    width: 550px;',
'    height: 325px;',
'    background: url(r/rmsdevora/115/files/static/v13/carteirinha-verso.jpg);',
'    background-size: cover;',
'}',
'  margin: 2em auto;',
'}',
'',
'#left, #right {',
'    width: 50%; ',
'    margin:5px; ',
'    padding: 1em;',
'    background: white;  ',
'}',
'',
'#left {   ',
'  float:left;',
'  margin-top: 150px;    ',
'}',
'',
'#right {   ',
'    float:right; ',
'    margin-top: 150px;',
'    margin-right: 35px;',
'}',
'',
'#nome {    ',
'    margin-left: 40px;',
'    font-weight: bold;',
'    font-size: 23px;',
'    font-family: arial,helvetica,sans-serif;',
'    color: #1e3c85;',
'        }					',
'',
'#cpf {    ',
'    margin-left: 40px;',
'    font-weight: bold;',
'    font-size: 17px;',
'    font-family: arial,helvetica,sans-serif;',
'    color: #1e3c85;',
'        }					',
'',
'#dataNascimento {    ',
'    font-weight: bold;',
'    font-size: 17px;',
'    font-family: arial,helvetica,sans-serif;',
'    color: #1e3c85;',
'        }					',
'',
'#dataValidade {    ',
'    font-weight: bold;',
'    font-size: 17px;',
'    font-family: arial,helvetica,sans-serif;',
'    color: #1e3c85;',
'        }',
'					',
'#sitePernambucanas {    ',
'    font-weight: bold;',
'    font-size: 14px;',
'    font-family: arial,helvetica,sans-serif;',
'    color: #1e3c85;',
'    margin-left: -170px;',
'    margin-top: 3px;    ',
'        }',
'',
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
'    background-repeat: no-repeat;',
'    background-position: center;',
'}',
'',
'/* title */',
'',
'#Carterinha_heading {',
'    font-size: 25px;',
'    font-weight: 600;',
'    margin-bottom: 10px;',
'}',
'',
'.t-Region-title {',
'    color: #1d3c85;',
'}		'))
,p_page_component_map=>'17'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(224499484629058791)
,p_plug_name=>'Novo'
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
 p_id=>wwv_flow_imp.id(492239392505248168)
,p_plug_name=>'Carteirinha virtual'
,p_region_name=>'Carterinha'
,p_region_template_options=>'#DEFAULT#:t-Region--removeHeader:t-Region--noUI:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>20
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(274070134355734605)
,p_plug_name=>'Carteirinha Mobile'
,p_region_name=>'cardMobile'
,p_parent_plug_id=>wwv_flow_imp.id(492239392505248168)
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(401048254937715723)
,p_plug_display_sequence=>40
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_display_point=>'SUB_REGIONS'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
unistr('<div id="cartaoMobile">\00A0 '),
unistr('  <div id="left">\00A0 \00A0 \00A0'),
unistr('    <div  id="nome">&P444_NOME_BNF.<br> &nbsp </div>\00A0 \00A0 \00A0'),
unistr('    <div  id="cpf">CPF <br> &P444_CPF.</div>\00A0'),
unistr('  </div>\00A0 '),
unistr('	<div id="right">\00A0 \00A0 \00A0'),
unistr('    <div  id="dataNascimento">Data de Nascimento<br>&P444_DATA_NASCIMENTO.</div>\00A0 \00A0 '),
unistr('    <div  id="dataValidade">Data de Validade<br> &P444_DATA_VALIDADE.</div>\00A0'),
'  </div>',
'</div>'))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(450487536443550456)
,p_plug_name=>'Carteirinha Web'
,p_parent_plug_id=>wwv_flow_imp.id(492239392505248168)
,p_region_template_options=>'#DEFAULT#:t-Region--removeHeader:t-Region--noBorder:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>30
,p_plug_display_point=>'SUB_REGIONS'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
unistr('<div id="cartaoWeb">\00A0 '),
unistr('  <div id="left">\00A0 \00A0 \00A0'),
unistr('    <div  id="nome">&P444_NOME_BNF.<br> &nbsp </div>\00A0 \00A0 \00A0'),
unistr('    <div  id="cpf">CPF <br> &P444_CPF.</div>\00A0'),
unistr('  </div>\00A0 '),
unistr('	<div id="right">\00A0 \00A0 \00A0'),
unistr('    <div  id="dataNascimento">Data de Nascimento<br>&P444_DATA_NASCIMENTO.</div>\00A0 \00A0 '),
unistr('    <div  id="dataValidade">Data de Validade<br> &P444_DATA_VALIDADE.</div>\00A0'),
'  </div>',
'</div>'))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(163360098488165872)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(224499484629058791)
,p_button_name=>'BTN_VOLTAR'
,p_button_static_id=>'botaoHome'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--danger:t-Button--simple:t-Button--iconLeft:t-Button--hoverIconPush:t-Button--gapTop'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'Voltar'
,p_button_position=>'BELOW_BOX'
,p_button_alignment=>'LEFT'
,p_button_redirect_url=>'f?p=&APP_ID.:6:&SESSION.::&DEBUG.:6::'
,p_icon_css_classes=>'fa-arrow-left'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(163360795823165884)
,p_name=>'P444_ID_BENEFICIARIO'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(492239392505248168)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(163361179084165888)
,p_name=>'P444_CPF'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(492239392505248168)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(163361568679165888)
,p_name=>'P444_NOME_BNF'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(492239392505248168)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(163362007687165889)
,p_name=>'P444_DATA_NASCIMENTO'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(492239392505248168)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(163362336733165889)
,p_name=>'P444_DATA_VALIDADE'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(492239392505248168)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(163362810130165890)
,p_name=>'P444_MOBILE'
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(492239392505248168)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(163366589477165932)
,p_name=>'AD_CHECKMOBILE'
,p_event_sequence=>10
,p_condition_element=>'P444_MOBILE'
,p_triggering_condition_type=>'NULL'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'ready'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(163367046808165932)
,p_event_id=>wwv_flow_imp.id(163366589477165932)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attribute_01=>'checkMobile();'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(163364199159165926)
,p_name=>'AD_ESCONDE_CARTAO'
,p_event_sequence=>20
,p_condition_element=>'P444_MOBILE'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'0'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'ready'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(163364686128165930)
,p_event_id=>wwv_flow_imp.id(163364199159165926)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(450487536443550456)
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(163366140542165932)
,p_event_id=>wwv_flow_imp.id(163364199159165926)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(450487536443550456)
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(163365638592165931)
,p_event_id=>wwv_flow_imp.id(163364199159165926)
,p_event_result=>'FALSE'
,p_action_sequence=>20
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(274070134355734605)
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(163365191003165931)
,p_event_id=>wwv_flow_imp.id(163364199159165926)
,p_event_result=>'TRUE'
,p_action_sequence=>30
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(274070134355734605)
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(163363812933165924)
,p_process_sequence=>10
,p_process_point=>'AFTER_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'PRC_CARREGA_CARTERINHA'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    SELECT FNC_MASK_CNPJ_CPF(CPF),',
'           INITCAP(NOME),',
'           TO_CHAR(DATA_NASCIMENTO,''DD/MM/YYYY''),	     ',
'           (SELECT TO_CHAR(RCC.DATA_ENCERRAMENTO,''DD/MM/YYYY'')',
'              FROM RMS_CLIENTE_CONTRATO RCC,',
'		   RMS_CONTRATO_PLANO COPL',
'	     WHERE RCC.ID = COPL.ID_CLIENTE_CONTRATO',
'	       AND COPL.ID = ID_CONTRATO_PLANO)',
'      INTO :P444_CPF,',
'           :P444_NOME_BNF,',
'           :P444_DATA_NASCIMENTO,',
'           :P444_DATA_VALIDADE		 ',
'      FROM RMS_CLIENTE_BENEFICIARIO',
'     WHERE ID = :GLOBAL_ID_CLIENTE_BENEFICIARIO;',
'EXCEPTION WHEN OTHERS THEN',
' RAISE_APPLICATION_ERROR(-20001,''Erro ao carregar carterinha.''||SQLERRM);',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>44231379730123741
);
wwv_flow_imp.component_end;
end;
/
