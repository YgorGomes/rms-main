prompt --application/pages/page_00071
begin
--   Manifest
--     PAGE: 00071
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
 p_id=>71
,p_name=>unistr('Teste Cronom\00EAtro')
,p_alias=>unistr('TESTE-CRONOM\00CATRO')
,p_step_title=>unistr('Teste Cronom\00EAtro')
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
'  document.getElementById(''hour'').innerText = returnData(hour);',
'  document.getElementById(''minute'').innerText = returnData(minute);',
'  document.getElementById(''second'').innerText = returnData(second);',
'  document.getElementById(''millisecond'').innerText = returnData(millisecond);',
'}',
'',
'function returnData(input) {',
'  return input > 10 ? input : `0${input}`',
'}',
''))
,p_javascript_code_onload=>'start();'
,p_page_template_options=>'#DEFAULT#'
,p_page_component_map=>'11'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(181332208500493538)
,p_plug_name=>'Cronometro'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>20
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div name="form_main">',
'  <div>',
'    <span id="hour">00</span>:<span id="minute">00</span>:<span id="second">00</span>:<span id="millisecond">000</span>',
'  </div>',
'',
'  <br />',
'',
'  <button type="button" name="iniciar"   onclick="start();">iniciar</button>',
'  <button type="button" name="pausar"    onclick="pause();">pausar</button>',
'  <button type="button" name="reiniciar" onclick="reset();">reiniciar</button>',
'</div>'))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp.component_end;
end;
/
