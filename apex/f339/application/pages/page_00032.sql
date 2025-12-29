prompt --application/pages/page_00032
begin
--   Manifest
--     PAGE: 00032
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
 p_id=>32
,p_name=>'PASSWORD STRENGHT'
,p_alias=>'PASSWORD-STRENGHT'
,p_step_title=>'PASSWORD STRENGHT'
,p_autocomplete_on_off=>'OFF'
,p_javascript_code=>wwv_flow_string.join(wwv_flow_t_varchar2(
'function runPassword(strPassword, strFieldID) {',
'',
'    var ctlBar = document.getElementById(strFieldID + "_bar"); ',
'    var ctlText = document.getElementById(strFieldID + "_text");',
'        ',
'        var strText = "Very Strong";',
'        var strColor = "#008000";',
'',
'    ctlBar.style.backgroundColor = strColor;',
'    ctlText.innerHTML            =  strText;',
'        ',
'}'))
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'.progress-bar{',
'    position: relative;',
'    width: 100%;',
'    height: 3px;',
'    margin-top: 2px;',
'    background-color: lightgray;',
'    order:4;',
'',
'}',
'.grid{',
'  display:grid !important;',
'}',
'',
'.passstrenght_text{',
'  font-family:Arial;',
'  font-size: 10px;',
'  color:black;',
'  font-weight: 700;',
'  text-align: center;',
'  order:5;',
'}',
'',
'.progress-bar::after {',
'    content: '''';',
'    width: 0%;',
'    transition: width 1s;',
'    position: absolute;',
'    height: 3px;',
'    ',
'}',
'',
'.progress-bar.red::after {',
'    background-color: red;',
'    width:20%;',
'}',
'',
'.progress-bar.orange::after {',
'    content: '''';',
'    background-color: #EC644B;',
'    width:40%;',
' }',
'',
' .progress-bar.yellow::after {',
'    content: '''';',
'    background-color:#FFB600;',
'    width:60%;',
' }',
'',
' .progress-bar.lightgreen::after {',
'    content: '''';',
'    background-color: #A6FF00;',
'    width:80%;',
'}',
'',
'.progress-bar.green::after {',
'    content: '''';',
'    background-color: #42A72A;',
'    width:100%;',
'}',
'',
''))
,p_page_template_options=>'#DEFAULT#'
,p_page_component_map=>'17'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(428970523126322602)
,p_plug_name=>'Alterar Senha'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>20
,p_include_in_reg_disp_sel_yn=>'Y'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(368016366270889321)
,p_name=>'P32_NEW'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(428970523126322602)
,p_placeholder=>'Digite sua senha'
,p_display_as=>'NATIVE_PASSWORD'
,p_cSize=>30
,p_colspan=>7
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_template_options=>'#DEFAULT#'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'submit_when_enter_pressed', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(368016815708889324)
,p_name=>'P32_NEW_RETORNO'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(428970523126322602)
,p_prompt=>'New'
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
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(368017170053889338)
,p_name=>'New'
,p_event_sequence=>10
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'ready'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(368017657454889340)
,p_event_id=>wwv_flow_imp.id(368017170053889338)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'PLUGIN_COM.BLOGSPOT.NHASKO.PASSWORDSTRENGTH'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P32_NEW'
);
wwv_flow_imp.component_end;
end;
/
