prompt --application/pages/page_00096
begin
--   Manifest
--     PAGE: 00096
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
 p_id=>96
,p_name=>'CONDICOES_GERAIS'
,p_alias=>'CONDICOES-GERAIS'
,p_step_title=>'CONDICOES_GERAIS'
,p_autocomplete_on_off=>'OFF'
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'#t_Header, .t-Footer{',
'    display: none;',
'}',
'.t-Body-main{',
'    margin-top: 0px!important;',
'}',
'',
'@media (max-width: 601px){',
'#pdf {',
'    display: none;',
'    font-size: 14px;',
'    font-weight: 700;',
'}',
'}',
'',
'@media (min-width: 601px){',
'#text {',
'    display: none;',
'}',
'}',
''))
,p_step_template=>wwv_flow_imp.id(401033819537715709)
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'17'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(252299588042130413)
,p_plug_name=>'PDF Viewer'
,p_region_template_options=>'#DEFAULT#:t-Region--removeHeader:t-Region--noBorder:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>20
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<!DOCTYPE html>',
'<html>',
'<head>',
unistr('<title>Condi\00E7\00F5es Gerais</title>'),
'</head>',
'<body>',
'<object id="pdf" data="&P96_LINK_CONDICOES." width="100%" height="610px" type="application/pdf">',
unistr('        Seu navegador n\00E3o suporta a visualiza\00E7\00E3o de PDFs. Voc\00EA pode fazer o download do arquivo <a href="&P96_LINK_CONDICOES.">aqui</a>.'),
'</object>',
'</body>',
'</html>'))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(252300229610130420)
,p_plug_name=>unistr('Bot\00F5es')
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(401049327609715723)
,p_plug_display_sequence=>40
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(252300734828130425)
,p_plug_name=>'PDF'
,p_region_template_options=>'#DEFAULT#:t-Region--removeHeader:t-Region--noUI:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>30
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_source=>unistr('<div id="text"> Seu navegador n\00E3o suporta a visualiza\00E7\00E3o de PDFs. Voc\00EA pode fazer o download do arquivo </div>')
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(142404960529147586)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(252300229610130420)
,p_button_name=>'Imprimir'
,p_button_action=>'DEFINED_BY_DA'
,p_button_template_options=>'#DEFAULT#:t-Button--iconRight'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'Baixar Arquivo'
,p_warn_on_unsaved_changes=>null
,p_icon_css_classes=>'fa-download'
,p_grid_new_row=>'Y'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(200785910633800816)
,p_name=>'P96_LINK_CONDICOES'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(252299588042130413)
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(142407050749147588)
,p_name=>'PDFViewer'
,p_event_sequence=>10
,p_triggering_element_type=>'JAVASCRIPT_EXPRESSION'
,p_triggering_element=>'https://z8u0zwbfqujqnz6-rmsdbdev01.adb.sa-saopaulo-1.oraclecloudapps.com/ords/rmsown/rmsUtil/downloadblob?PID=33&PTIPO=CONDICOESGERAIS'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'custom'
,p_bind_event_type_custom=>'PDFViewer'
,p_display_when_type=>'NEVER'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(142407557686147589)
,p_event_id=>wwv_flow_imp.id(142407050749147588)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attribute_01=>wwv_flow_string.join(wwv_flow_t_varchar2(
'let id = this.data.id;async function getData(){',
'let afetch = await fetch(''PLACEHOLDER'' = id);',
'let blob = await afetch.blob();',
'let blobUrl = URL.createobjectUrl(blob);',
'let pdfContainer = document.getElementById(''pdfViewer'');',
'',
'pdfContainer.getElementsByTagName(''iframe'')[0].src = blobUrl;}',
'',
'getData();'))
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(142407940955147589)
,p_name=>'Baixar'
,p_event_sequence=>20
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_imp.id(142404960529147586)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'click'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(142408476031147589)
,p_event_id=>wwv_flow_imp.id(142407940955147589)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attribute_01=>'window.open(''&P96_LINK_CONDICOES.'');'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(142406705585147588)
,p_process_sequence=>10
,p_process_point=>'AFTER_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'PROC_CARREGA_LINK'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
' SELECT PKG_RMS_UTIL.FNC_RETORNA_URL_CONDICOES_GERAIS (ID_CONTRATO_PLANO)',
'   INTO :P96_LINK_CONDICOES',
'   FROM VW_BENEFICIARIO_PORTAL',
'  WHERE ID = :GLOBAL_ID_CLIENTE_BENEFICIARIO;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>23274272382105405
);
wwv_flow_imp.component_end;
end;
/
