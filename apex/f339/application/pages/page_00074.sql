prompt --application/pages/page_00074
begin
--   Manifest
--     PAGE: 00074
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
 p_id=>74
,p_name=>'Sala de espera'
,p_alias=>'SALA-DE-ESPERA'
,p_page_mode=>'MODAL'
,p_step_title=>'Sala de espera'
,p_autocomplete_on_off=>'OFF'
,p_javascript_code=>wwv_flow_string.join(wwv_flow_t_varchar2(
'"use strict";',
'',
'let hour = 0;',
'let minute = 0;',
'let second = 0;',
'let millisecond = 0;',
'',
'let cron;',
'',
'function start() {',
'  pause();',
'  cron = setInterval(() => { timer(); }, 10);',
'}',
'',
'',
'function pause() {',
'  clearInterval(cron);',
'}',
'',
'function reset() {',
'  hour = 0;',
'  minute = 0;',
'  second = 0;',
'  millisecond = 0;',
'  document.getElementById(''hour'').innerText = ''00'';',
'  document.getElementById(''minute'').innerText = ''00'';',
'  document.getElementById(''second'').innerText = ''00'';',
'  document.getElementById(''millisecond'').innerText = ''000'';',
'}',
'',
'function timer() {',
'  if ((millisecond += 10) == 1000) {',
'    millisecond = 0;',
'    second++;',
'  }',
'  if (second == 60) {',
'    second = 0;',
'    minute++;',
'  }',
'  if (minute == 60) {',
'    minute = 0;',
'    hour++;',
'  }',
'  //document.getElementById(''hour'').innerText = returnData(hour);',
'  document.getElementById(''minute'').innerText = returnData(minute);',
'  document.getElementById(''second'').innerText = returnData(second);',
'  //document.getElementById(''millisecond'').innerText = returnData(millisecond);',
'}',
'',
'function returnData(input) {',
'  return input > 10 ? input : `0${input}`',
'}',
unistr('// FAZ A CONSULTA DO STATUS DA SALA E A POSI\00C7\00C3O QUANDO A P\00C1GINA CARREGAR'),
'apex.server.process("PRC_STATUS_SALA", {/*Sem parametros para enviar*/},',
'            {',
'            success: function (pData) {',
'                if (pData.success === true) {',
'                    let status = pData.status_sala;',
'                    let posicao = pData.posicao;',
'                    document.getElementById(''posicao'').innerText = posicao;',
'            }},',
'            error: function (request, status, error) {',
'                console.log(error);',
'            }',
'        });',
'',
'',
'',
'// Monitora o status da Sala',
'    setInterval(function () {',
'        apex.server.process("PRC_STATUS_SALA", {/*Sem parametros para enviar*/},',
'            {',
'            success: function (pData) {',
'                if (pData.success === true) {',
'                    let status = pData.status_sala;',
'                    let posicao = pData.posicao;',
'                    document.getElementById(''posicao'').innerText = posicao;',
'                    console.log(status);',
'                    //ADICIONAR O CODIGO DE SUBMIT DA PAGINA QUANDO STATUS FOR A',
'                     if (status === ''B'') {',
'                          apex.submit(''INICIAR_SALA'');   ',
'                     } else if (status === ''E'') {',
'                          apex.submit(''ENCERRAR_SALA'');  ',
'                     }',
'                } else {',
'                    console.log(pData.message);',
'                }',
'            },',
'            error: function (request, status, error) {',
'                console.log(error);',
'            }',
'        })',
'    }',
'    , 10 * 1000); ',
''))
,p_javascript_code_onload=>'start();'
,p_page_template_options=>'#DEFAULT#'
,p_page_component_map=>'17'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(302308571201383964)
,p_plug_name=>unistr('Posi\00E7\00E3o')
,p_region_template_options=>'#DEFAULT#:t-Region--removeHeader:t-Region--noBorder:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>20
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
unistr('<h2 align="center"> Por favor aguarde um momento, voc\00EA logo ser\00E1 atendido. </h2>'),
unistr('<h3 align="center"> Voc\00EA \00E9 o  <span id="posicao">0</span>\00BA na fila. </h3>')))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(161253102819174812)
,p_plug_name=>'Alerta'
,p_parent_plug_id=>wwv_flow_imp.id(302308571201383964)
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
 p_id=>wwv_flow_imp.id(302308711798383965)
,p_plug_name=>'Cronometro'
,p_region_template_options=>'#DEFAULT#:t-Region--removeHeader:t-Region--noBorder:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>30
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div name="form_main">',
'  <div>',
'    <h4 align="center"> Tempo de espera </h4> ',
'    <h3 align="center"> <span id="minute">00</span>:<span id="second">00</span> </h3>',
'  </div>'))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(201143245039828428)
,p_branch_name=>'Go To Page 75'
,p_branch_action=>'f?p=&APP_ID.:75:&SESSION.::&DEBUG.::P75_ID_VIDEO:&P74_ID_VIDEO.&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>10
,p_branch_condition_type=>'REQUEST_EQUALS_CONDITION'
,p_branch_condition=>'INICIAR_SALA'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(201142038982828427)
,p_name=>'P74_ID_VIDEO'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(302308571201383964)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(201142764838828428)
,p_process_sequence=>10
,p_process_point=>'ON_DEMAND'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'PRC_STATUS_SALA'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'V_STATUS VARCHAR2(1);',
'V_POSICAO   NUMBER;',
'--',
'BEGIN',
'   --',
'    V_STATUS := PKG_TELECONSULTA.FNC_RETORNA_STATUS_SALA (:P_URL_SALA);',
'   --',
'   SELECT NVL(',
'   (SELECT FITE.POSICAO ',
'     FROM VW_FILA_TELETRIAGEM_BENEFICIARIO FITE',
'    WHERE FITE.NOME_SALA = :P_URL_SALA), 0) INTO V_POSICAO',
'     FROM DUAL;',
'   --',
'    APEX_JSON.OPEN_OBJECT;',
'        APEX_JSON.WRITE(''success'', true);',
'        APEX_JSON.WRITE(''status_sala'', V_STATUS);',
'        APEX_JSON.WRITE(''posicao'', V_POSICAO);',
'    APEX_JSON.CLOSE_OBJECT;    ',
'   --',
'    EXCEPTION',
'        WHEN OTHERS THEN',
'          APEX_JSON.OPEN_OBJECT;',
'            APEX_JSON.WRITE(''success'', false);',
'            APEX_JSON.WRITE(''message'', SQLERRM);',
'          APEX_JSON.CLOSE_OBJECT;      ',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>82010331635786245
);
wwv_flow_imp.component_end;
end;
/
