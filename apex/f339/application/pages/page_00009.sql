prompt --application/pages/page_00009
begin
--   Manifest
--     PAGE: 00009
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
 p_id=>9
,p_name=>'RMS-PORTAL-BENE-RELATORIO DE INFORMACOES DO PRESTADOR'
,p_alias=>'PNB-PORTAL-BENE-RELATORIO-DE-INFORMACOES-DO-PRESTADOR'
,p_page_mode=>'MODAL'
,p_step_title=>unistr('Informa\00E7\00F5es da Rede Credenciada')
,p_autocomplete_on_off=>'OFF'
,p_javascript_code=>wwv_flow_string.join(wwv_flow_t_varchar2(
'function fncReturnValue(){',
'    ',
' Swal.fire({',
'  title: ''<div class="valorRedeMais"> Valor RMS R$&P9_VALOR_REDEMAIS.</div> <p> <div class="valorPrecoComum"> Valor Comum &nbsp;&nbsp; <strike>R$&P9_VALOR_CLINICA.</strike></div>'',',
'  icon: ''success'',',
'  html: ''<div class="infoCentralLabel" id="infoCentralLabel"> Central de Atendimento</div>'' +',
'        ''<div class="infoCentralValor" id="infoCentralValor"> &GLOBAL_TELEFONE_CENTRAL.</div>'',',
'  showCloseButton: true,',
'  showCancelButton: true,',
'  cancelButtonText: ''Solicitar Agendamento'',',
'  focusConfirm: false,',
'  confirmButtonText: ''Fale pelo WhatsApp'',',
'  confirmButtonColor: ''#3BAA2C''',
'    }).then((result) => { ',
'     ',
'     if (result.value) {',
'                        window.open("http://wppredirect.tk/go/?p=5511983500126&m=Ol%C3%A1,%20meu%20nome%20%C3%A9%20&GLOBAL_NOME_USUARIO.%20e%20gostaria%20de%20solicitar%20um%20agendamento%20de%20&P9_DSP_CATEGORIA_ESPECIALIDADE.%20para%20a%20especiali'
||'dade%20&P9_DSP_ESPECIALIDADE.%20no%20credenciado(a)%20&P9_DSP_RAZAO_SOCIAL..");',
'                       }  else if (result.dismiss === Swal.DismissReason.cancel) {',
'                                                                                   apex.submit(''requestSolicitacao'');',
'                                                                                  }',
'                         ',
'                         })',
'',
'    ',
'}'))
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'#P9_DSP_VALOR_REDEMAIS_LABEL{',
'    font-size: 20px;',
'}',
'',
'#P9_DSP_VALOR_REDEMAIS_DISPLAY{',
'    font-size: 25px;',
'    margin-top: 12px',
'}',
'',
'#P9_DSP_VALOR_COMUM_DISPLAY{',
'    font-size: 20px;',
'    color: #262626;',
'}',
'',
unistr('/*Bot\00E3o Fale pelo Whatss*/'),
'.swal2-styled.swal2-confirm {',
'    border: 0;',
'    border-radius: .25em;',
'    background: initial;',
'    background-color: #3085d6;',
'    color: #fff!important;',
'    font-size: 1.0625em;',
'    border-radius: 8px!important;',
'    width: 160px!important;',
'}',
'',
unistr('/*Bot\00E3o Solicitar Agendamento*/'),
'.swal2-styled.swal2-cancel {',
'    border-radius: .25em;',
'    background: initial;',
'    background-color: #ffffff!important;',
'    border: 1px solid #333333!important;',
'    color: #333333!important;',
'    font-size: 1.0625em;',
'    border-radius: 8px!important;',
'    font-weight: 600;',
'}',
'',
'#infoCentralLabel {',
'    font-size: 20px;',
'    font-weight: 600;',
'    color: #333333;',
'    margin-top: 20px;',
'}',
'',
'#infoCentralValor {',
'    font-size: 15pt;',
'    font-weight: 600;',
'    color: #333333;',
'    margin-bottom: 5px;',
'}',
'',
'.valorPrecoComum {',
'    font-weight: 400;',
'    color: #949494;',
'}',
'',
'.valorRedeMais{',
'    font-weight: 600;',
'    color: #333333;',
'}',
'',
'@media screen and (max-width:500px){',
'.apex-item-group--rc .apex-item-grid-row {',
'    display: inline-grid;',
'}',
'',
'.apex-item-group--rc .apex-item-option:first-child:nth-last-child(4), .apex-item-group--rc .apex-item-option:first-child:nth-last-child(4)~.apex-item-option, .apex-item-group--rc .apex-item-option:first-child:nth-last-child(5), .apex-item-group--rc .'
||'apex-item-option:first-child:nth-last-child(5)~.apex-item-option {',
'    width: 100%;',
'}   ',
'}',
'',
unistr('/*Regi\00E3o dos Bot\00F5es*/'),
'.t-Region .t-Region-body {',
'    padding: 16px;',
'    color: #2f2f30; ',
'}',
'',
'',
unistr('/*Circulo do check OK do \00EDcone do swal2 verde padronizado*/'),
'.swal2-icon.swal2-success .swal2-success-ring {',
'    position: absolute;',
'    z-index: 2;',
'    top: -.25em;',
'    left: -.25em;',
'    box-sizing: content-box;',
'    width: 100%;',
'    height: 100%;',
'    border: .25em solid #3BAA2C!important;',
'    border-radius: 50%;',
'}',
'',
'/*Retira a linha abaixo do title*/',
'.t-Region-header {',
'  border-bottom-right-radius: 0!important;',
'  border-bottom-left-radius: 0!important;',
'  border-bottom: 0px;',
'  width: 100%;',
'  font-size: 1.6rem;',
'  font-weight: 500;',
'  line-height: 2.4rem;',
'  display: flex;',
'}',
'',
unistr('/*Retira espa\00E7o sobre o title*/'),
'.t-Region-headerItems--title {',
'  flex-grow: 1;',
'  text-align: left;',
'  padding: 0px;',
'  display: flex;',
'  align-items: center;',
'}',
'',
'#btnVisualizarPreco {',
'  width: 230px;',
'}',
'',
'.t-Button--large {',
'  padding: 1.2rem 1.6rem;',
'  line-height: 1.6rem;',
'}',
'',
'.a-Button, .t-Button, .ui-button {',
'  border: none;',
'  text-shadow: none;',
'  border-radius: 4px;',
'  transition: background-color .2s ease,box-shadow .2s ease,color .2s ease;',
'}',
'',
'.a-Button--hot, .t-Button--hot:not(.t-Button--simple), body .ui-button.ui-button--hot, body .ui-state-default.ui-priority-primary {',
'  background-color: #1b3c85;',
'  color: #fff;',
'}',
'',
'#cardVisualizarPreco{',
'  text-align-last: center;',
'}',
'',
'/*Retirando margin do value sobre o text*/',
'.t-Form-fieldContainer--floatingLabel .apex-item-display-only {',
'    display: block;',
'    width: 100%;',
'    padding: 27px 0 0 0;',
'    border-radius: .2rem;',
'    flex-grow: 0;',
'    line-height: 2rem;',
'    font-weight: 400;',
'    border: 1px solid;',
'    min-height: 4.8rem;',
'}',
'',
'/*Borda na Modal Dialog*/',
'.t-Dialog-bodyWrapperIn {',
'    position: absolute;',
'    top: 0;',
'    left: 0;',
'    width: 100%;',
'    height: 100%;',
'    overflow: auto;',
'    padding: 4%;',
'    padding-top: 0;',
'    padding-bottom: 0;',
'}',
'',
unistr('/*T\00EDtulo da regi\00E3o em Azul*/'),
'.t-Region-title {',
'    display: inline-block;',
'    margin: 0;',
'    color: #EC0000;',
'    font-size: 17px;',
'    font-weight: 700;',
'}',
'',
'/*Negrito no texto da label*/',
'.t-Form-fieldContainer--floatingLabel .t-Form-label {',
'    position: absolute;',
'    top: 0;',
'    left: 0;',
'    z-index: 2;',
'    pointer-events: none;',
'    text-align: left;',
'    line-height: 4.8rem;',
'    white-space: nowrap;',
'    padding: 0 .8rem;',
'    font-size: 1.4rem;',
'    transition: .2s ease;',
'    font-weight: 500;',
'}',
'',
'.apex-item-group--rc input:disabled+label {',
'    opacity: 1;',
'    cursor: default;',
'    pointer-events: none;',
'}',
'',
'.checkbox_group input:checked + label:before, .radio_group input:checked + label:before {',
'    background-color: #bf181d;',
'}'))
,p_step_template=>wwv_flow_imp.id(401043125721715713)
,p_page_css_classes=>'custom'
,p_page_template_options=>'#DEFAULT#'
,p_dialog_height=>'500'
,p_dialog_width=>'1000'
,p_dialog_chained=>'N'
,p_page_component_map=>'17'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(445530499179444497)
,p_plug_name=>unistr('Conte\00FAdo')
,p_region_name=>'Especificacao'
,p_region_template_options=>'#DEFAULT#:t-Region--removeHeader:t-Region--noUI:t-Region--scrollBody:margin-bottom-none'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>20
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(456072358463805274)
,p_plug_name=>unistr('Informa\00E7\00F5es do Local')
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--removeHeader:t-Region--noBorder:t-Region--scrollBody:margin-bottom-none'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>20
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(456075870103805309)
,p_plug_name=>'Card'
,p_region_name=>'cardVisualizarPreco'
,p_parent_plug_id=>wwv_flow_imp.id(456072358463805274)
,p_region_template_options=>'#DEFAULT#:t-Region--removeHeader:t-Region--textContent:t-Region--scrollBody:margin-top-md'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>10
,p_plug_display_point=>'SUB_REGIONS'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_plug_comment=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<html lang="pt-BR">',
'  <head>',
'    <title>ValoresCard</title>',
'',
'    <style>',
'#DIVButton {',
'    display: inline-block;',
'    background-color: #0065b7;',
'    border: transparent;',
'    color: #FFFFFF;',
'    font-size: 14px;',
'    vertical-align: middle;',
'    width: 150px;',
'    height: 50px;',
'    border-radius: 50px;',
'}',
'',
'#DIVValor {',
'    text-align: center;',
'    margin-top: 20px;',
'    margin-bottom: 15px;',
'    font-size: 20px;',
'    font-weight: 700;',
'}',
'',
'      .tabela1 #cardMais1 {             ',
'        border-collapse: unset;',
'        border: transparent;',
'        padding: 70px;',
'        padding-top: 0;',
'        padding-bottom: 0;',
'      } ',
'',
'      .tabela1 #cardMais2 {             ',
'        border-collapse: unset;',
'        border: transparent;',
'      } ',
'',
'',
'      .tabela1 hr{',
'        border: transparent;',
'      }',
'     ',
'.ImgRedeMais {',
'    border: 0;',
'    margin-bottom: 7%;',
'    margin-left: -3%;',
'}',
'',
'',
'    </style>',
' </head>',
'  ',
'<body>',
'   ',
'        <table style="height:15%; width:100%; padding: 100px; padding-top: 0px; padding-bottom: 0px; magin-bottom: 5px; ">',
'            <tr class="tabela1">',
'                <td id="cardMais1"  style="width: 25%; text-align:center; border-style:groove; border-width: 2px; border-radius: 8px;   font-family: ''Segoe UI'', Tahoma, Geneva, Verdana, sans-serif;">',
unistr('                  <div class="dspLabelPrecoRedeMais" style="text-align: center; color: #0065b7; margin-top:20px; margin-bottom:15px; font-size: 20px; font-weight: 500;"> Mais Sa\00FAde'),
'                  </div>  ',
'                  <!-- <img class="ImgRedeMais" src="#APP_IMAGES#log-laranja1.png"> -->',
'                    <hr>                ',
'                    ',
'                    <!-- <button id="DIVButton" class="visualizarPreco" type="button" onclick="visualizarPreco()">',
'                        Visualizar',
'                    </button>     -->',
'                    <div id="DIVValor" class="ValorRedeMais" style="color: #0065b7;">&P9_DSP_VALOR_REDEMAIS.</div>',
'                </td>',
'                <td id="cardMais2" style="width: 25%; text-align:center; border-style:groove; border-width: 2px; border-radius: 8px; color:#000000; font-family: ''Segoe UI'', Tahoma, Geneva, Verdana, sans-serif;">',
unistr('                    <div class="dspLabelPrecoComum" style="text-align: center; margin-top:20px; margin-bottom:25px; font-size: 20px; font-weight: 500;"> Pre\00E7o Comum'),
'                    </div>',
'                    <hr>',
'',
'                    <div class="dspValorPrecoComum" style="text-align: center; margin-top:20px; margin-bottom:15px; font-size: 14px; font-weight: 700;">',
'                        &P9_DSP_VALOR_COMUM.',
'                    </div>',
'                </td>',
'            </tr>',
'        </table>',
'',
'<script>',
'  function visualizarPreco(){',
'    ',
'    var divDado = document.getElementById("DIVValor");',
'    var divBotao = document.getElementById("DIVButton");',
'    divDado.style.display = "block";',
'    divBotao.style.display = "none";',
'    ',
'    //apex.submit(''capturarLEAD'');',
'     ',
'  }',
'  </script>',
' </body>',
'</html>'))
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(496887850841387026)
,p_plug_name=>'Botton'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(401049327609715723)
,p_plug_display_sequence=>20
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_display_point=>'REGION_POSITION_03'
,p_plug_display_condition_type=>'NEVER'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(390482858167363007)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(456075870103805309)
,p_button_name=>'btnVisualizarPreco'
,p_button_static_id=>'btnVisualizarPreco'
,p_button_action=>'REDIRECT_URL'
,p_button_template_options=>'#DEFAULT#:t-Button--large'
,p_button_template_id=>wwv_flow_imp.id(401137767114715783)
,p_button_image_alt=>unistr('Visualizar Pre\00E7o')
,p_button_position=>'BELOW_BOX'
,p_button_alignment=>'LEFT'
,p_button_redirect_url=>'javascript:fncReturnValue();'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(390485378149363010)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(496887850841387026)
,p_button_name=>'Voltar'
,p_button_action=>'DEFINED_BY_DA'
,p_button_template_options=>'#DEFAULT#:t-Button--large:t-Button--iconLeft:t-Button--hoverIconPush'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Voltar'
,p_button_position=>'BELOW_BOX'
,p_button_alignment=>'LEFT'
,p_warn_on_unsaved_changes=>null
,p_icon_css_classes=>'fa-arrow-left'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(390486231748363011)
,p_branch_name=>'openModal'
,p_branch_action=>'f?p=&APP_ID.:4:&SESSION.::&DEBUG.:RP,4:P4_ID_PRESTADOR,P4_ID_ESPECIALIDADE:&P9_ID_PRESTADOR.,&P9_ID_ESPECIALIDADE.&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>10
,p_branch_condition_type=>'REQUEST_EQUALS_CONDITION'
,p_branch_condition=>'openModal'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(390199957017342163)
,p_branch_name=>'BTN_NOVA_SOLICITACAO'
,p_branch_action=>'f?p=&APP_ID.:4:&SESSION.::&DEBUG.:4:P4_ID_PRESTADOR,P4_ID_PRESTADOR_ESPECIALIDADE:&P9_ID_PRESTADOR.,&P9_ID_PRESTADOR_ESPECIALIDADE.&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>20
,p_branch_condition_type=>'REQUEST_IN_CONDITION'
,p_branch_condition=>'requestSolicitacao'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(390198933274342153)
,p_name=>'P9_ID_PRESTADOR'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(445530499179444497)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(390199050995342154)
,p_name=>'P9_ID_PRESTADOR_ESPECIALIDADE'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(445530499179444497)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(390199620309342160)
,p_name=>'P9_ID_ESPECIALIDADE'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(445530499179444497)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(390199705501342161)
,p_name=>'P9_VALOR_REDEMAIS'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(445530499179444497)
,p_use_cache_before_default=>'NO'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT FNC_MASCARA_MONETARIA(VLR_CLINICA_REDEMAIS)',
'  FROM RMS_PRESTADOR_ESPECIALIDADE',
' WHERE ID = :P9_ID_PRESTADOR_ESPECIALIDADE'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(390199851552342162)
,p_name=>'P9_VALOR_CLINICA'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(445530499179444497)
,p_use_cache_before_default=>'NO'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT FNC_MASCARA_MONETARIA(VLR_CLINICA)',
'  FROM RMS_PRESTADOR_ESPECIALIDADE',
' WHERE ID = :P9_ID_PRESTADOR_ESPECIALIDADE'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(390478934332363004)
,p_name=>'P9_DSP_ESPECIALIDADE'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(456072358463805274)
,p_use_cache_before_default=>'NO'
,p_prompt=>'Especialidade'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT NOME',
'  FROM RMS_ESPECIALIDADE',
' WHERE ID = :P9_ID_ESPECIALIDADE'))
,p_source_type=>'QUERY'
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
 p_id=>wwv_flow_imp.id(390480193455363004)
,p_name=>'P9_DSP_RAZAO_SOCIAL'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(456072358463805274)
,p_use_cache_before_default=>'NO'
,p_prompt=>unistr('Raz\00E3o Social')
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT NVL(NOME_FANTASIA,RAZAO_SOCIAL)',
'  FROM RMS_PRESTADOR',
' WHERE ID = :P9_ID_PRESTADOR'))
,p_source_type=>'QUERY'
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
 p_id=>wwv_flow_imp.id(390480507173363005)
,p_name=>'P9_ENDERECO'
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(456072358463805274)
,p_use_cache_before_default=>'NO'
,p_prompt=>unistr('Endere\00E7o')
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT LOGRADOURO||'',''||NUMERO||'' ''||COMPLEMENTO||'' - ''||BAIRRO||'' - ''||CIDADE||'' - ''||UF endereco',
'  FROM RMS_PRESTADOR',
' WHERE ID = :P9_ID_PRESTADOR'))
,p_source_type=>'QUERY'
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
 p_id=>wwv_flow_imp.id(390480913875363005)
,p_name=>'P9_FORMA_PGTO'
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_imp.id(456072358463805274)
,p_prompt=>'Forma de Pagamento Aceita pelo Local'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT FORMA_PAGAMENTO',
'  FROM RMS_PRESTADOR',
' WHERE ID = :P9_ID_PRESTADOR'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_CHECKBOX'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT DESCRICAO, ID',
'  FROM RMS_FORMA_PAGAMENTO',
' WHERE STATUS = ''A'''))
,p_read_only_when_type=>'ALWAYS'
,p_field_template=>wwv_flow_imp.id(401136623207715780)
,p_item_template_options=>'#DEFAULT#:t-Form-fieldContainer--stretchInputs'
,p_lov_display_extra=>'YES'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_of_columns', '4')).to_clob
,p_multi_value_type=>'SEPARATED'
,p_multi_value_separator=>':'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(390481360676363005)
,p_name=>'P9_ACESSIBILIDADE'
,p_item_sequence=>90
,p_item_plug_id=>wwv_flow_imp.id(456072358463805274)
,p_use_cache_before_default=>'NO'
,p_prompt=>'Acessibilidade?'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT CASE WHEN PRES.ACESSIBILIDADE = ''S'' THEN ''Sim'' ELSE',
unistr('                                                ''N\00E3o'''),
'       END ',
'  FROM RMS_PRESTADOR PRES',
' WHERE ID = :P9_ID_PRESTADOR'))
,p_source_type=>'QUERY'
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
 p_id=>wwv_flow_imp.id(390481761275363006)
,p_name=>'P9_ESTACIONAMENTO'
,p_item_sequence=>100
,p_item_plug_id=>wwv_flow_imp.id(456072358463805274)
,p_use_cache_before_default=>'NO'
,p_prompt=>'Estacionamento?'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT CASE WHEN PRES.ESTACIONAMENTO = ''S'' THEN ''Sim'' ELSE',
unistr('                                                ''N\00E3o'''),
'       END ',
'  FROM RMS_PRESTADOR PRES',
' WHERE ID = :P9_ID_PRESTADOR'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(401136623207715780)
,p_item_template_options=>'#DEFAULT#'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'N',
  'show_line_breaks', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(390482126509363006)
,p_name=>'P9_REALIZA_EXAME'
,p_item_sequence=>110
,p_item_plug_id=>wwv_flow_imp.id(456072358463805274)
,p_use_cache_before_default=>'NO'
,p_prompt=>'Realiza Exames no Local?'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT CASE WHEN PRES.REALIZA_EXAME = ''S'' THEN ''Sim'' ELSE',
unistr('                                               ''N\00E3o'''),
'       END ',
'  FROM RMS_PRESTADOR PRES',
' WHERE ID = :P9_ID_PRESTADOR'))
,p_source_type=>'QUERY'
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
 p_id=>wwv_flow_imp.id(390651748665290614)
,p_name=>'P9_DSP_CATEGORIA_ESPECIALIDADE'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(445530499179444497)
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ESCA.DESCRICAO',
'  FROM RMS_ESPECIALIDADE           ESPE,',
'       RMS_ESPECIALIDADE_CATEGORIA ESCA',
' WHERE ESCA.ID = ESPE.ID_ESPECIALIDADE_CATEGORIA',
'   AND ESPE.ID = :P9_ID_ESPECIALIDADE'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(390199411740342158)
,p_name=>'BTN_VOLTAR'
,p_event_sequence=>10
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_imp.id(390485378149363010)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'click'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(390199520316342159)
,p_event_id=>wwv_flow_imp.id(390199411740342158)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_DIALOG_CLOSE'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(390485726204363010)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_CLOSE_WINDOW'
,p_process_name=>'PRC_CLOSE_DIALOG'
,p_attribute_02=>'N'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(403295402185737671)
,p_internal_uid=>271353293001320827
);
wwv_flow_imp.component_end;
end;
/
