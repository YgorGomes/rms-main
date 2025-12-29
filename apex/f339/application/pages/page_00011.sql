prompt --application/pages/page_00011
begin
--   Manifest
--     PAGE: 00011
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
 p_id=>11
,p_name=>'RMS-PORTAL-BENE-SALA TELECONSULTA'
,p_alias=>'PNB-PORTAL-BENE-SALA-TELECONSULTA'
,p_step_title=>unistr('Portal do Benefici\00E1rio - Telemedicina')
,p_autocomplete_on_off=>'OFF'
,p_javascript_code=>wwv_flow_string.join(wwv_flow_t_varchar2(
unistr('// Vari\00E1vel para controlar o loop'),
'var shouldContinue = true;',
'',
'// Monitora o status da Sala',
'setInterval(function () {',
'    if (shouldContinue) {',
'        apex.server.process("PRC_TELECONSULTA", {},',
'            {',
'                success: function (pData) {',
'                    if (pData.resultado === ''ENTRAR_SALA'') {',
'                        console.log(pData.message);',
'                        window.location.reload(true);',
unistr('                        // Interrompe o pr\00F3ximo loop'),
'                        shouldContinue = false;',
'                    } else {',
'                        //console.log(pData.message);',
'                        console.log(pData.resultado);',
'                    }',
'                },',
'                error: function (request, status, error) {',
'                    console.log(''erro'');',
'                    console.log(error);',
'                }',
'            });',
'    }',
'}, 30 * 1000);'))
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'.regionGIF{',
'    text-align: -webkit-center;',
'}',
'',
'@media (max-width: 900px){',
'',
'#imagemBanner{',
'    display:none!important;',
'}',
'',
'.loader{',
'    display:none!important;',
'}',
'',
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
'.t-Body-contentInner {',
'    margin-left: 25px!important;',
'    margin-right: 25px!important;',
'}',
'',
'}',
'',
'.TextoInformativo{',
'    display:none;',
'}',
'',
'#frameWhereby{',
'    border: 1px solid #e2e2e2;',
'    border-radius: 8px;',
'    width: 100%;',
'    height: 78vh;',
'}',
'',
'#Spinning{',
'    margin-top: -27%;',
'    margin-left: 45%;',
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
'    margin-top: -9.8rem!important;',
'    margin-right: 2%!important;',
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
'}',
'',
'.t-Region{',
'    margin-bottom: 0px;',
'}',
'',
'',
'.content1 {',
'  text-align: left;',
'}',
'',
'.cont1{',
'     display: flex;',
'    justify-content: center;',
'}',
''))
,p_step_template=>wwv_flow_imp.id(403879592100264662)
,p_page_template_options=>'#DEFAULT#'
,p_page_comment=>wwv_flow_string.join(wwv_flow_t_varchar2(
',',
'                  timer:             20000,'))
,p_page_component_map=>'17'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(161252619999174807)
,p_plug_name=>'Itens'
,p_region_template_options=>'#DEFAULT#:t-Region--removeHeader:t-Region--noBorder:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>20
,p_include_in_reg_disp_sel_yn=>'Y'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(200493500303207784)
,p_plug_name=>'Spinning2'
,p_region_name=>'Spinning2'
,p_region_template_options=>'#DEFAULT#:t-Region--removeHeader:t-Region--textContent:t-Region--hiddenOverflow'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>160
,p_include_in_reg_disp_sel_yn=>'Y'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<!DOCTYPE html>',
'<html>',
'<head>',
'<meta name="viewport" content="width=device-width, initial-scale=1">',
'',
'<div class="regionGIF">',
' <img src="https://imagens-portais.s3.amazonaws.com/portal-rms/gif-aguardando-telemedicina.gif" id="gifAguardando">',
'</div>',
'',
'</body>',
'</html>',
''))
,p_plug_display_condition_type=>'FUNCTION_BODY'
,p_plug_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'IF :P11_TRIAGEM_NOME_ENFERMEIRO IS NULL AND  :P11_URL_SALA IS NOT NULL THEN',
' RETURN FALSE;--true',
'ELSE',
' RETURN FALSE;',
'END IF;'))
,p_plug_display_when_cond2=>'PLSQL'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_plug_comment=>wwv_flow_string.join(wwv_flow_t_varchar2(
'IF :P11_TRIAGEM_NOME_ENFERMEIRO IS NULL AND  :P11_URL_SALA IS NOT NULL THEN',
' RETURN TRUE;',
'ELSE',
' RETURN FALSE;',
'END IF;'))
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(364261251252017451)
,p_plug_name=>'RegionImagem'
,p_region_name=>'regiaoImagem'
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--removeHeader:t-Region--noUI:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>140
,p_include_in_reg_disp_sel_yn=>'Y'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div align="center">',
'    <script src="https://cdn.lordicon.com/pzdvqjsp.js"></script>',
'    <lord-icon',
'    src="https://cdn.lordicon.com/zvffqrdd.json"',
'    trigger="loop"',
'    colors="primary:#CE1D1D,secondary:#000000"',
'    style="width:250px;height:250px">',
'</lord-icon>',
'</div>',
unistr('<h2 align="center"> Por favor aguarde um momento, voc\00EA logo ser\00E1 atendido. </h2>')))
,p_plug_display_condition_type=>'ITEM_IS_NULL'
,p_plug_display_when_condition=>'P11_URL_SALA'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(161252753507174809)
,p_plug_name=>'Recado'
,p_parent_plug_id=>wwv_flow_imp.id(364261251252017451)
,p_region_template_options=>'#DEFAULT#:t-Region--removeHeader:t-Region--noBorder:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>10
,p_plug_display_point=>'SUB_REGIONS'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="cont1">',
'   <div class="content1">',
'    <h3><img src="#WORKSPACE_FILES#721-hand-with-phone.svg" width="50px" height="50px" alt="tett"> Feche outros Aplicativos</h3>',
'    <h3> <lord-icon',
'    src="https://cdn.lordicon.com/unttrjwk.json"',
'    trigger="loop"',
'    delay="2000"',
'    colors="primary:#ebe6ef,secondary:#ffc738,tertiary:#b26836"',
'    style="width:50px;height:50px">',
'</lord-icon> Procure um local com boa luminosidade</h3>',
'    <h3> <script src="https://cdn.lordicon.com/bhenfmcm.js"></script>',
'<lord-icon',
'    src="https://cdn.lordicon.com/yovumtbq.json"',
'    trigger="loop"',
'    delay="2000"',
'    colors="primary:#121331,secondary:#2ca58d,tertiary:#ebe6ef"',
'    style="width:50px;height:50px">',
unistr('</lord-icon> Certifique-se que sua conex\00E3o esteja est\00E1vel</h3>'),
'    <h3> <script src="https://cdn.lordicon.com/bhenfmcm.js"></script>',
'<lord-icon',
'    src="https://cdn.lordicon.com/cjyxqyly.json"',
'    trigger="loop"',
'    delay="2000"',
'    colors="primary:#b26836,secondary:#4bb3fd,tertiary:#f9c9c0"',
'    style="width:50px;height:50px">',
unistr('</lord-icon> Mantenha a c\00E2mera na altura dos olhos</h3>'),
'   </div> ',
'</div>'))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(430262820684173335)
,p_plug_name=>'iFrameWhereby'
,p_region_template_options=>'#DEFAULT#:t-Region--removeHeader:t-Region--noUI:t-Region--scrollBody:margin-top-lg'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>170
,p_include_in_reg_disp_sel_yn=>'Y'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<iframe src="&P11_URL_SALA." allow="camera; microphone; fullscreen; ',
'speaker" id="frameWhereby">',
'</iframe>'))
,p_plug_display_condition_type=>'FUNCTION_BODY'
,p_plug_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'IF /*:P11_TRIAGEM_NOME_ENFERMEIRO IS NOT NULL AND*/ :P11_URL_SALA IS NOT NULL THEN',
' RETURN TRUE;',
'ELSE',
' RETURN FALSE;',
'END IF;'))
,p_plug_display_when_cond2=>'PLSQL'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(409788523874240355)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(430262820684173335)
,p_button_name=>'ENCERRAR_CHAMADA'
,p_button_static_id=>'encerrarChamada'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--large:t-Button--danger:t-Button--gapLeft:t-Button--gapTop'
,p_button_template_id=>wwv_flow_imp.id(401137767114715783)
,p_button_image_alt=>'Encerrar Chamada'
,p_button_position=>'BOTTOM'
,p_button_alignment=>'RIGHT'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(410697008744259721)
,p_branch_name=>'BTN_ENCERRAR'
,p_branch_action=>'f?p=&APP_ID.:16:&SESSION.::&DEBUG.:16,11:P16_ID_AGENDAMENTO_TELECONSULTA:&P11_ID.&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_when_button_id=>wwv_flow_imp.id(409788523874240355)
,p_branch_sequence=>10
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(200493547748207785)
,p_name=>'P11_TRIAGEM_NOME_ENFERMEIRO'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(161252619999174807)
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT TRIAGEM_NOME_ENFERMEIRO',
'  FROM CRM_AGENDAMENTO_TELECONSULTA',
' WHERE ID = :P11_ID'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(240136115669694166)
,p_name=>'P11_IDSALA'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(161252619999174807)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(240136156622694167)
,p_name=>'P11_ID'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(161252619999174807)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(364260308636017441)
,p_name=>'P11_CPF_BENEFICIARIO'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(161252619999174807)
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT CLBE.CPF',
'  FROM RMS_CLIENTE_BENEFICIARIO CLBE',
' WHERE CLBE.ID = :P11_ID_CLIENTE_BENEFICIARIO'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(364260470702017443)
,p_name=>'P11_ID_CLIENTE_BENEFICIARIO'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(161252619999174807)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(405451509534589252)
,p_name=>'P11_RETORNO'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(161252619999174807)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(409755375467424038)
,p_name=>'P11_JSON_RETORNO'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(161252619999174807)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(409755709925426141)
,p_name=>'P11_JSON_ENVIO'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(161252619999174807)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(409756029660429779)
,p_name=>'P11_URL_SALA'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(161252619999174807)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(409756255419433719)
,p_name=>'P11_ID_REUNIAO_WHEREBY'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(161252619999174807)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(409756556795435525)
,p_name=>'P11_ID_USUARIO_TOPMED'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(161252619999174807)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(161252677490174808)
,p_process_sequence=>10
,p_process_point=>'ON_DEMAND'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'PRC_TELECONSULTA'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
' V_STATUS     NUMBER;',
'BEGIN',
'   --',
'    IF :P11_URL_SALA IS NULL',
'     THEN',
'       --',
'        PKG_INTEGRACOES_TOPMED.PRC_GERAR_SALA_TOPMED (P_CPF          => :GLOBAL_CPF_MASCARA',
'                                                     ,PO_URL_SALA    => :P11_URL_SALA',
'                                                     ,PO_ID_USUARIO  => :P11_ID_USUARIO_TOPMED',
'                                                     ,PO_ID_SALA     => :P11_IDSALA',
'                                                     ,PO_STATUS_CODE => V_STATUS);',
'        --',
'        BEGIN',
'           INSERT INTO RMS_LOG_SALA_TOPMED(USUARIO, DATA, SESSAO, ID_ATENDIMENTO, URL) ',
'                VALUES (:GLOBAL_ID_CLIENTE_BENEFICIARIO, LOCALTIMESTAMP, :APP_SESSION, :P11_IDSALA, :P11_URL_SALA);',
'           COMMIT;',
'        END;',
'        --',
'         IF V_STATUS = 200 AND :P11_URL_SALA IS NOT NULL',
'          THEN ',
'            --',
'             PKG_TELECONSULTA.PRC_ATUALIZA_TELECONSULTA(:P11_ID,',
'                                                       ''enviado via procedure PRC_GERAR_SALA_TOPMED '' || :GLOBAL_CPF_MASCARA,',
'                                                       V_STATUS,',
'                                                       :P11_URL_SALA,',
'                                                       :P11_ID_USUARIO_TOPMED,',
'                                                       :P11_IDSALA);',
'            --',
'             APEX_JSON.OPEN_OBJECT;',
'             APEX_JSON.WRITE(''success'', true);',
'             APEX_JSON.WRITE(''resultado'', ''ENTRAR_SALA'');',
'             APEX_JSON.WRITE(''message'', ''STATUS CODE: '' || V_STATUS);',
'             APEX_JSON.CLOSE_OBJECT;',
'            --',
'          ELSE',
'            --',
'             APEX_JSON.OPEN_OBJECT;',
'             APEX_JSON.WRITE(''success'', false);',
'             APEX_JSON.WRITE(''resultado'', ''ERRO_API'');',
'             APEX_JSON.WRITE(''message'', ''STATUS CODE: '' || V_STATUS);',
'             APEX_JSON.CLOSE_OBJECT;',
'            --',
'         END IF;',
'       --',
'     ELSE',
'       --',
'        APEX_JSON.OPEN_OBJECT;',
'        APEX_JSON.WRITE(''success'', true);',
'        APEX_JSON.WRITE(''resultado'', ''SALA_EM_ANDAMENTO'');',
'        APEX_JSON.WRITE(''message'', ''SALA EM ANDAMENTO'');',
'        APEX_JSON.CLOSE_OBJECT;',
'       --',
'    END IF;',
'   --',
'    EXCEPTION',
'      WHEN OTHERS THEN',
'       -- ',
'        APEX_JSON.OPEN_OBJECT;',
'        APEX_JSON.WRITE(''success'', false);',
'        APEX_JSON.WRITE(''resultado'', ''ERRO_SQL'');',
'        APEX_JSON.WRITE(''message'', ''ERRO: '' || SQLERRM);',
'        APEX_JSON.CLOSE_OBJECT; ',
'   --',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>42120244287132625
);
wwv_flow_imp.component_end;
end;
/
