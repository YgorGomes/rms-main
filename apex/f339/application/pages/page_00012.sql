prompt --application/pages/page_00012
begin
--   Manifest
--     PAGE: 00012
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
 p_id=>12
,p_name=>'RMS-CARTEIRINHA'
,p_alias=>'CARTEIRINHA'
,p_page_mode=>'MODAL'
,p_step_title=>'Carteirinha'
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
'    //apex.item("P12_MOBILE").setValue(1);',
'    apex.submit({set:{"P12_MOBILE": "1"}})',
'    //apex.submit(''MOBILE'');',
'  }',
' else {',
'     //apex.item("P12_MOBILE").setValue(0);',
'     apex.submit({set:{"P12_MOBILE": "0"}})',
'     //apex.submit(''WEB'');',
'  }',
'};',
'',
''))
,p_css_file_urls=>wwv_flow_string.join(wwv_flow_t_varchar2(
'',
'    ',
'    '))
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'#cartaoWeb { ',
'    margin-left: auto;',
'    margin-right: auto;  ',
'    width: 379px;',
'    height: 240px;',
'    background: url("#APP_FILES#carteirinhaRms.png");',
'    background-size: cover;',
'    border-radius: 20px;',
'    margin-top: 4px;',
'    transition: 0.8s;',
'    /*box-shadow: 2px 2px 8px 0px rgba(0, 0, 0, 0.3); Sombra Carteirinha */',
'}',
'',
'#cartaoWeb:hover { ',
'    transform: scale(1.01);',
'}',
'',
'#cartaoWebE { ',
'    margin-left: auto;',
'    margin-right: auto;  ',
'    width: 379px;',
'    height: 240px;',
'    background: url("#APP_FILES#Carteirinha-rms-epharma.png");',
'    background-size: cover;',
'    border-radius: 20px;',
'    margin-top: 4px;',
'    transition: 0.8s;',
'    /*box-shadow: 2px 2px 8px 0px rgba(0, 0, 0, 0.3); Sombra Carteirinha */',
'}',
'',
'#cartaoWebE:hover { ',
'    transform: scale(1.01);',
'}',
'',
'#cartaoMobile {   ',
'    margin-top: 100px;',
'    margin-bottom: 100px;',
'    -webkit-transform: rotate(90deg);',
'    transform: rotate(90deg);',
'    will-change: transform;',
'    width: 460px;',
'    height: 285px;',
'    background: url("#APP_FILES#carteirinhaRms.png");',
'    background-size: cover;',
'    border-radius: 8px;',
'}',
'',
'#cartaoMobileE {   ',
'    margin-top: 100px;',
'    margin-bottom: 100px;',
'    -webkit-transform: rotate(90deg);',
'    transform: rotate(90deg);',
'    will-change: transform;',
'    width: 460px;',
'    height: 285px;',
'    background: url("#APP_FILES#Carteirinha-rms-epharma.png");',
'    background-size: cover;',
'    border-radius: 8px;',
'}',
'',
'#cardMobile{',
'    height: 500px;',
'}   ',
'',
'#left, #right {',
'    width: 44%; ',
'    margin:1px; ',
'    padding: 1em; ',
'}',
'',
'#left {   ',
'    float: left;',
'    margin-left: 15px;',
'    margin-top: 85px;',
'}',
'',
'#right {   ',
'    float: right;',
'    margin-top: 85px;',
'}',
'',
'#footer{',
'    float: left;',
'    margin-left: 2px;',
'    margin-top:  10px;',
'    line-height: 1px;',
'    font-family: ''Source Code Pro'', monospace;',
'    font-size: 10px;',
'    color: #ffffff;',
'    width: 220px;',
'}',
'',
'#footerMobile{',
'    float: left;',
'    margin-left: 43px;',
'    margin-top: -17px;',
'    line-height: 1px;',
'    color: #ffffff;',
'}',
'',
'#nome {',
'    margin-left: 2px;',
'    font-weight: 700;',
'    font-size: 13px;',
'    text-transform: uppercase;',
'    font-family: ''Source Code Pro'', monospace;',
'    color: #ffffff;',
'    margin-bottom: 0px;',
'    width: 195px;',
'}',
'',
'#cpf {',
'    margin-top: 10px;',
'    margin-left: 2px;',
'    font-size: 12px;',
'    font-family: ''Source Code Pro'', monospace;',
'    color: #ffffff;',
'    text-transform: uppercase;',
'}',
'',
'#dataNascimento {    ',
'    margin-left: 5px; ',
'    font-size: 12px;',
'    font-family: ''Source Code Pro'', monospace;',
'    color: #ffffff;',
'    text-transform: uppercase;',
'}',
'',
'#dataValidade {   ',
'     margin-top: 17px; ',
'    margin-left: 5px;    ',
'    font-size: 12px;',
'    text-transform: uppercase;',
'    font-family: ''Source Code Pro'', monospace;',
'    color: #ffffff;',
'}',
'',
'#Carterinha_heading {',
'    font-size: 25px;',
'    font-weight: 600;',
'    margin-bottom: 5px;',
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
 p_id=>wwv_flow_imp.id(210583630382225465)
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
 p_id=>wwv_flow_imp.id(478323538258414842)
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
 p_id=>wwv_flow_imp.id(183276647037206284)
,p_plug_name=>'Carteirinha WebE'
,p_parent_plug_id=>wwv_flow_imp.id(478323538258414842)
,p_region_template_options=>'#DEFAULT#:t-Region--removeHeader:t-Region--noBorder:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>40
,p_plug_display_point=>'SUB_REGIONS'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div id="cartaoBemProtege" class="cartaoBemProtege">',
'<div id="cartaoWebE">',
'',
'  <div id="left">',
'    <div  id="nome">&P12_NOME_BNF.<br></div>',
unistr('    <div  id="cpf"><span style="color:#ffffff;">NUM CART\00C3O/CPF:</span><br> &P12_CPF.</div>'),
'    <div  id="footer">',
'        <p><span style="color:#ffffff;">AUTORIZADOR:</span> EPHARMA</p>',
unistr('        <p><span style="color:#ffffff;">IDENTIFICADOR:</span> REDE MAIS SA\00DADE</p>'),
'    </div>',
'  </div>',
'  <div id="right">',
'    <div  id="dataNascimento"><span style="color:#ffffff;">Data de Nascimento:</span><br>&P12_DATA_NASCIMENTO.</div>',
'    <div  id="dataValidade"><span style="color:#ffffff;">Data de Validade:</span><br> &P12_DATA_VALIDADE.</div>',
'  </div>',
'</div>',
'</div>'))
,p_plug_display_condition_type=>'FUNCTION_BODY'
,p_plug_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'IF :GLOBAL_STA_EPHARMA = 1 AND :P12_MOBILE = 0 THEN',
'    RETURN TRUE;',
'ELSE',
'    RETURN FALSE;',
'END IF;'))
,p_plug_display_when_cond2=>'PLSQL'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(183276793152206285)
,p_plug_name=>'Carteirinha Mobile'
,p_region_name=>'cardMobile'
,p_parent_plug_id=>wwv_flow_imp.id(478323538258414842)
,p_region_template_options=>'#DEFAULT#:t-Region--removeHeader:t-Region--noBorder:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>50
,p_plug_display_point=>'SUB_REGIONS'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
unistr('<div id="cartaoBemProtege" class="cartaoBemProtege">\00A0'),
unistr('<div id="cartaoMobile">\00A0 '),
unistr('  <div id="left">\00A0 \00A0 \00A0'),
'    <div  id="nome">&P12_NOME_BNF.</div>',
unistr('    <div  id="cpf"><span style="color:#ffffff;">NUM CART\00C3O/CPF:</span><br> &P12_CPF.</div>'),
unistr('  </div> \00A0 \00A0'),
unistr('  <div id="right">\00A0 \00A0 '),
unistr('    <div  id="dataNascimento"><span style="color:#ffffff;">Data de Nascimento:</span><br>&P12_DATA_NASCIMENTO.</div>\00A0 \00A0 '),
'    <div  id="dataValidade"><span style="color:#ffffff;">Data de Validade:</span><br> &P12_DATA_VALIDADE.</div>',
'  </div>',
'</div>',
'</div>'))
,p_plug_display_condition_type=>'FUNCTION_BODY'
,p_plug_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'IF :GLOBAL_STA_EPHARMA = 0 AND :P12_MOBILE = 1 THEN',
'    RETURN TRUE;',
'END IF;'))
,p_plug_display_when_cond2=>'PLSQL'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(183276885913206286)
,p_plug_name=>'Carteirinha MobileE'
,p_region_name=>'cardMobile'
,p_parent_plug_id=>wwv_flow_imp.id(478323538258414842)
,p_region_template_options=>'#DEFAULT#:t-Region--removeHeader:t-Region--noBorder:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>60
,p_plug_display_point=>'SUB_REGIONS'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
unistr('<div id="cartaoBemProtege" class="cartaoBemProtege">\00A0'),
unistr('<div id="cartaoMobileE">\00A0 '),
unistr('  <div id="left">\00A0 \00A0 \00A0'),
'    <div  id="nome">&P12_NOME_BNF.</div>',
unistr('    <div  id="cpf"><span style="color:#ffffff;">NUM CART\00C3O/CPF:</span><br> &P12_CPF.</div>'),
'    <div  id="footer" style="margin-top:25px">',
'        <p><span style="color:#ffffff;">AUTORIZADOR:</span> EPHARMA</p>',
unistr('        <p><span style="color:#ffffff;">IDENTIFICADOR:</span> REDE MAIS SA\00DADE</p>'),
'    </div>',
unistr('  </div> \00A0 \00A0'),
unistr('  <div id="right">\00A0 \00A0 '),
unistr('    <div  id="dataNascimento"><span style="color:#ffffff;">Data de Nascimento:</span><br>&P12_DATA_NASCIMENTO.</div>\00A0 \00A0 '),
'    <div  id="dataValidade"><span style="color:#ffffff;">Data de Validade:</span><br> &P12_DATA_VALIDADE.</div>',
'  </div>',
'</div>',
'</div>'))
,p_plug_display_condition_type=>'FUNCTION_BODY'
,p_plug_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'IF :GLOBAL_STA_EPHARMA = 1 AND :P12_MOBILE = 1 THEN',
'    RETURN TRUE;',
'END IF;'))
,p_plug_display_when_cond2=>'PLSQL'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(436571682196717130)
,p_plug_name=>'Carteirinha Web'
,p_parent_plug_id=>wwv_flow_imp.id(478323538258414842)
,p_region_template_options=>'#DEFAULT#:t-Region--removeHeader:t-Region--noBorder:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>30
,p_plug_display_point=>'SUB_REGIONS'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div id="cartaoBemProtege" class="cartaoBemProtege">',
'<div id="cartaoWeb">',
'',
'  <div id="left">',
'    <div  id="nome">&P12_NOME_BNF.</div>',
unistr('    <div  id="cpf"><span style="color:#ffffff;">NUM CART\00C3O/CPF:</span><br> &P12_CPF.</div>'),
'  </div>',
'  <div id="right">',
'    <div  id="dataNascimento"><span style="color:#ffffff;">Data de Nascimento:</span><br>&P12_DATA_NASCIMENTO.</div>',
'    <div  id="dataValidade"><span style="color:#ffffff;">Data de Validade:</span><br> &P12_DATA_VALIDADE.</div>',
'  </div>',
'</div>',
'',
'</div>',
'',
''))
,p_plug_display_condition_type=>'FUNCTION_BODY'
,p_plug_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'IF :GLOBAL_STA_EPHARMA = 0 AND :P12_MOBILE = 0 THEN',
'    RETURN TRUE;',
'END IF;'))
,p_plug_display_when_cond2=>'PLSQL'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(132834670010355700)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(210583630382225465)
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
 p_id=>wwv_flow_imp.id(132835421062355710)
,p_name=>'P12_ID_BENEFICIARIO'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(478323538258414842)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(132835736324355720)
,p_name=>'P12_CPF'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(478323538258414842)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(132836197958355720)
,p_name=>'P12_NOME_BNF'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(478323538258414842)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(132836632038355721)
,p_name=>'P12_DATA_NASCIMENTO'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(478323538258414842)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(132837017819355721)
,p_name=>'P12_DATA_VALIDADE'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(478323538258414842)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(132837394704355722)
,p_name=>'P12_MOBILE'
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(478323538258414842)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(132841082425355763)
,p_name=>'AD_CHECKMOBILE'
,p_event_sequence=>10
,p_condition_element=>'P12_MOBILE'
,p_triggering_condition_type=>'NULL'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'ready'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(132841565237355764)
,p_event_id=>wwv_flow_imp.id(132841082425355763)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attribute_01=>'checkMobile();'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(132838759078355751)
,p_name=>'AD_ESCONDE_CARTAO'
,p_event_sequence=>20
,p_condition_element=>'P12_MOBILE'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'0'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'ready'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(132840180100355762)
,p_event_id=>wwv_flow_imp.id(132838759078355751)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(436571682196717130)
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(132840646863355763)
,p_event_id=>wwv_flow_imp.id(132838759078355751)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(436571682196717130)
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(132838413951355749)
,p_process_sequence=>10
,p_process_point=>'AFTER_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'PRC_CARREGA_CARTERINHA'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    SELECT FNC_MASK_CNPJ_CPF(CPF),',
'           --rpad(NOME,35,CHR(32)),',
'           rpad(NOME,35,'' ''||chr(32)),',
'           TO_CHAR(DATA_NASCIMENTO,''DD/MM/YYYY''),	     ',
'           (SELECT TO_CHAR(RCC.DATA_ENCERRAMENTO,''DD/MM/YYYY'')',
'              FROM RMS_CLIENTE_CONTRATO RCC,',
'		   RMS_CONTRATO_PLANO COPL',
'	     WHERE RCC.ID = COPL.ID_CLIENTE_CONTRATO',
'	       AND COPL.ID = ID_CONTRATO_PLANO)',
'      INTO :P12_CPF,',
'           :P12_NOME_BNF,',
'           :P12_DATA_NASCIMENTO,',
'           :P12_DATA_VALIDADE		 ',
'      FROM RMS_CLIENTE_BENEFICIARIO',
'     WHERE ID = :GLOBAL_ID_CLIENTE_BENEFICIARIO;',
'EXCEPTION WHEN OTHERS THEN',
' RAISE_APPLICATION_ERROR(-20001,''Erro ao carregar carterinha.''||SQLERRM);',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>13705980748313566
);
wwv_flow_imp.component_end;
end;
/
