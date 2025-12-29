prompt --application/pages/page_00017
begin
--   Manifest
--     PAGE: 00017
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
 p_id=>17
,p_name=>'RMS-PORTAL-BENE-SALA TELEMEDICINA DOUTOR24HR'
,p_alias=>'PNB-PORTAL-BENE-SALA-TELEMEDICINA-DOUTOR24HR'
,p_step_title=>unistr('Portal do Benefici\00E1rio - Telemedicina Dr.24hr')
,p_autocomplete_on_off=>'OFF'
,p_javascript_code=>wwv_flow_string.join(wwv_flow_t_varchar2(
'function testando(){',
'',
' var strWindowFeatures = "location=yes,height=800,width=1200,scrollbars=yes,status=yes";',
'var URL = "https://consulta.doutor24.com/86b70ee";',
'var win = window.open(URL, "_blank", strWindowFeatures);',
'',
'}',
'',
'function fncRefresh(){',
'        ',
'        setTimeout(function(){',
'                       apex.submit(''GERASALA'');',
'                                 },5000);',
'}',
'',
'function fncDialog(){',
'       Swal.fire({',
'                  icon:              ''success'',',
unistr('                  title:             ''Em alguns segundos estaremos conectando voc\00EA em nosso consult\00F3rio virtual. <br><br> Nessa primeira etapa, o atendimento ser\00E1 feito por um de nossos enfermeiros que ir\00E1 fazer uma avalia\00E7\00E3o inicial e poder\00E1 encamin')
||unistr('har para um m\00E9dico de plant\00E3o se necess\00E1rio. <br><br> Para uma boa experi\00EAncia no atendimento da Telemedicina segue algumas dicas abaixo: <br> &#149;&nbsp;Feche outros programas e aplicativos que estejam usando a internet. <br> &#149;&nbsp;Procure, n')
||unistr('a medida do poss\00EDvel, um ambiente calmo e silencioso. <br> &#149;&nbsp;Procure ambientes iluminados por uma fonte de luz artificial ou natural. <br> &#149;&nbsp;Procure nivelar a c\00E2mera com a altura dos seus olhos. <br><br> Sua sa\00FAde \00E9 muito importe ')
||unistr('para n\00F3s! Tenha uma boa consulta ;)'','),
'                  showConfirmButton: false',
'                })',
'}',
'',
'function fncGeraSala(){',
'        ',
'    var envioJson           = document.getElementById(''P11_JSON_ENVIO'').value;        ',
'    var retorno             = document.getElementById(''P11_RETORNO'').value;',
'    var verificaSalaWhereby = document.getElementById(''P11_ID_REUNIAO_WHEREBY'').value;',
'    var verificaSalaTopMed  = document.getElementById(''P11_ID_USUARIO_TOPMED'').value;',
'    var url                 = document.getElementById(''P0_URL_SALA'').value;',
'    var key                 = document.getElementById(''P0_KEY_SALA'').value;',
'        ',
'    if (verificaSalaWhereby == '''' && verificaSalaTopMed == '''' && retorno == '''' && envioJson != '''') {',
'',
'        var xhr          = new XMLHttpRequest();',
'        xhr.open("POST", url, true);',
'        xhr.setRequestHeader("Content-Type", "application/json");',
'        xhr.setRequestHeader(''x-api-key'', key);',
'        xhr.onreadystatechange = function () {',
'                                                if (xhr.readyState === 4 && xhr.status === 200) {',
'                                                    var json = JSON.parse(xhr.responseText);',
'                                                     document.getElementById(''P11_JSON_RETORNO'').value          = xhr.responseText;',
'                                                     document.getElementById(''P11_URL_SALA'').value              = json.urlSalaReuniao;',
'                                                     document.getElementById(''P11_ID_REUNIAO_WHEREBY'').value    = json.idReuniao;',
'                                                     document.getElementById(''P11_ID_USUARIO_TOPMED'').value     = json.idUsuario;',
'                                                }',
'                                             };',
'            ',
'      var data = JSON.stringify(JSON.parse(envioJson));',
'      xhr.send(data);',
'            ',
'    }',
'',
'}',
''))
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'#frameWhereby{',
'    border: 1px solid #e2e2e2;',
'    border-radius: 8px;',
'    width: 100%;',
'    height: 78vh;',
'}',
'',
'.iframe-container {',
'  overflow: hidden;',
'  /* 16:9 aspect ratio */',
'  padding-top: 56.25%;',
'  position: relative;',
'}',
'',
'.iframe-container iframe {',
'   border: 0;',
'   height: 100%;',
'   left: 0;',
'   position: absolute;',
'   top: 0;',
'   width: 100%;',
'}',
'',
'.t-Button--gapTop {',
'    margin-top: -9.1rem!important;',
'    margin-right: 15px!important;',
'}',
'',
'.regionPai{',
'    background-color: #f2f2f2;',
'    width: 50%;',
'    margin-left: 25%;',
'    margin-right: 25%;',
'    margin-top: 5%;',
'}',
'',
'.informativo{',
'    color: #1d3c85;',
'    font-size: 22px;',
'    font-weight: 600;',
'    padding: 35px;',
'    padding-bottom: 0px;',
'}',
'',
'.textoInformativo{',
'    color: #1d3c85;',
'    font-size: 15px;',
'    font-weight: 600;',
'    padding: 35px;',
'}',
'',
'',
'',
'.swal2-popup {',
'    flex-direction: column;',
'    width: 65%!important;',
'    height: 80%!important;',
'    justify-content: initial!important;',
'}',
'',
'.swal2-title{',
'    text-align: justify!important;',
'}',
'',
'#encerrarChamada{',
'    width: 185px;',
'}',
'',
'.apex-side-nav.js-navCollapsed--hidden .t-Body-nav, .apex-side-nav.js-navCollapsed--hidden .t-Body-nav .t-TreeNav {',
'    width: 240px;',
'    display: none;',
'}',
'',
'.t-Body {',
'   margin-right: 0px;',
'}',
'',
'.t-Body-contentInner {',
'    margin-left: 50px;',
'    margin-right: 50px;',
'    max-width: 100%;',
'    padding: 0px;',
'	width: auto;',
'}'))
,p_step_template=>wwv_flow_imp.id(403879592100264662)
,p_page_template_options=>'#DEFAULT#'
,p_page_comment=>wwv_flow_string.join(wwv_flow_t_varchar2(
',',
'                  timer:             20000,'))
,p_page_component_map=>'17'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(452960500697627809)
,p_plug_name=>'iFrameWhereby'
,p_region_template_options=>'#DEFAULT#:t-Region--removeHeader:t-Region--noUI:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>50
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<iframe src="&P17_URL_SALA." allow="camera; microphone; fullscreen; ',
'speaker" id="frameWhereby">',
'</iframe>'))
,p_plug_display_condition_type=>'ITEM_IS_NOT_NULL'
,p_plug_display_when_condition=>'P17_URL_SALA'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(390143165237007608)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(452960500697627809)
,p_button_name=>'ENCERRAR_CHAMADA'
,p_button_static_id=>'encerrarChamada'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--large:t-Button--danger:t-Button--gapLeft:t-Button--gapTop'
,p_button_template_id=>wwv_flow_imp.id(401137767114715783)
,p_button_image_alt=>'Encerrar Chamada'
,p_button_position=>'BELOW_BOX'
,p_button_alignment=>'RIGHT'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(390153038842007641)
,p_branch_name=>'BTN_ENCERRAR'
,p_branch_action=>'f?p=&APP_ID.:6:&SESSION.::&DEBUG.:6::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_when_button_id=>wwv_flow_imp.id(390143165237007608)
,p_branch_sequence=>10
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(390145060668007617)
,p_name=>'P17_URL_SALA'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(448419884746949256)
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT URL_CONSULTA',
'  FROM CRM_PROTOCOLO_TELEMEDICINA',
' WHERE ID_PROTOCOLO = :P17_ID'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(390146634015007618)
,p_name=>'P17_ID'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(448419884746949256)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp.component_end;
end;
/
