prompt --application/pages/page_00076
begin
--   Manifest
--     PAGE: 00076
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
 p_id=>76
,p_name=>'Sala atendimento'
,p_alias=>'SALA-ATENDIMENTO'
,p_step_title=>'Sala atendimento'
,p_autocomplete_on_off=>'OFF'
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'#framerms {',
'    position: relative;',
'    height: 100vh;',
'}',
'',
'iframe {',
'    width: 100%;',
'    height: 100%;',
'    border: none;',
'    margin: 0;',
'    padding: 0;',
'}',
'',
'#encerrarChamada {',
'    position: absolute;',
'    bottom: 150px;',
'    right:  20px;',
'    border-radius: 8px;',
'}',
'',
'#encerrarChamada1 {',
'    position: absolute;',
'    bottom: 150px;',
'    right:  20px;',
'    border-radius: 8px;',
'}',
'',
'.t-Header-branding {',
'    display: none;',
'}',
'',
'.t-Footer {',
'    display: none !important;',
'}',
'',
'#ICONE_PAGINA {',
'    max-width: 100px;',
'}'))
,p_step_template=>wwv_flow_imp.id(401033819537715709)
,p_page_css_classes=>'bottomright'
,p_page_is_public_y_n=>'Y'
,p_browser_cache=>'N'
,p_rejoin_existing_sessions=>'N'
,p_page_component_map=>'17'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(166619915027113691)
,p_plug_name=>'Sala encerrada'
,p_region_template_options=>'#DEFAULT#:t-Region--removeHeader:t-Region--noBorder:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>20
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_item_display_point=>'BELOW'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div align="center" >',
'    <img src="#WORKSPACE_FILES#icone_alerta.png" id="ICONE_PAGINA">',
unistr('    <p><h1>Esta sala n\00E3o est\00E1 mais dispon\00EDvel. </h1></p>'),
'</div>'))
,p_plug_display_condition_type=>'VAL_OF_ITEM_IN_COND_EQ_COND2'
,p_plug_display_when_condition=>'P76_STATUS'
,p_plug_display_when_cond2=>'E'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(282977018339032647)
,p_plug_name=>'Sala'
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--removeHeader js-removeLandmark:t-Region--noBorder:t-Region--scrollBody:margin-top-sm:margin-bottom-sm:margin-left-sm:margin-right-sm'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>10
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_item_display_point=>'BELOW'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div id="framerms">',
'  <iframe ',
'    src="&P76_URL."',
'    allow="camera; microphone; fullscreen; display-capture;"',
'    width="auto"',
'    height="auto"',
'    frameborder="0">',
'  </iframe>',
'</div>'))
,p_plug_display_condition_type=>'VAL_OF_ITEM_IN_COND_EQ_COND2'
,p_plug_display_when_condition=>'P76_STATUS'
,p_plug_display_when_cond2=>'A'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(166619206336113684)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(282977018339032647)
,p_button_name=>'Encerrar'
,p_button_static_id=>'encerrarChamada'
,p_button_action=>'REDIRECT_URL'
,p_button_template_options=>'#DEFAULT#:t-Button--large:t-Button--danger:t-Button--simple:t-Button--iconRight:t-Button--gapTop:t-Button--gapBottom'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'Finalizar Chamada'
,p_button_position=>'BELOW_BOX'
,p_button_alignment=>'RIGHT'
,p_button_redirect_url=>'javascript: self.close ();'
,p_button_execute_validations=>'N'
,p_button_condition=>'P76_CALLBACK'
,p_button_condition_type=>'ITEM_IS_NULL'
,p_icon_css_classes=>'fa-phone'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(166619373689113686)
,p_button_sequence=>50
,p_button_plug_id=>wwv_flow_imp.id(282977018339032647)
,p_button_name=>'Encerrar_CALLBACK'
,p_button_static_id=>'encerrarChamada'
,p_button_action=>'REDIRECT_URL'
,p_button_template_options=>'#DEFAULT#:t-Button--large:t-Button--danger:t-Button--simple:t-Button--iconRight:t-Button--gapTop:t-Button--gapBottom'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'Finalizar Chamada'
,p_button_position=>'BELOW_BOX'
,p_button_alignment=>'RIGHT'
,p_button_redirect_url=>'javascript: window.location.replace("&P76_CALLBACK.");'
,p_button_condition=>'P76_CALLBACK'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_icon_css_classes=>'fa-phone'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(166620017810113692)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(166619915027113691)
,p_button_name=>'Voltar_callback'
,p_button_action=>'REDIRECT_URL'
,p_button_template_options=>'#DEFAULT#:t-Button--large:t-Button--danger:t-Button--simple:t-Button--iconRight:t-Button--stretch:t-Button--gapTop:t-Button--gapBottom'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'Voltar'
,p_button_redirect_url=>'javascript: window.location.replace("&P76_CALLBACK.");'
,p_button_condition=>'P76_CALLBACK'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_icon_css_classes=>'fa-arrow-left'
,p_grid_new_row=>'Y'
,p_grid_column_span=>2
,p_grid_column=>6
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(166620254399113695)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(166619915027113691)
,p_button_name=>'voltar'
,p_button_action=>'REDIRECT_URL'
,p_button_template_options=>'#DEFAULT#:t-Button--large:t-Button--danger:t-Button--simple:t-Button--iconRight:t-Button--stretch:t-Button--gapTop:t-Button--gapBottom'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'Voltar'
,p_button_redirect_url=>'javascript: self.close ();'
,p_button_condition=>'P76_CALLBACK'
,p_button_condition_type=>'ITEM_IS_NULL'
,p_icon_css_classes=>'fa-arrow-left'
,p_grid_new_row=>'Y'
,p_grid_column_span=>2
,p_grid_column=>6
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(144477614655612809)
,p_name=>'P76_SALA'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(282977018339032647)
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(144477959686612820)
,p_name=>'P76_URL'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(282977018339032647)
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(166619280295113685)
,p_name=>'P76_CALLBACK'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(282977018339032647)
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(166619820666113690)
,p_name=>'P76_STATUS'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(282977018339032647)
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(144478393452612821)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'PRC_JOIN_SALA'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'--',
' IF :P76_CALLBACK IS NOT NULL',
'  THEN',
'    --',
'     :P76_CALLBACK := UTL_URL.UNESCAPE(:P76_CALLBACK);',
'    --',
' END IF; ',
'--',
'SELECT SALA.URL,',
'   CASE WHEN (SYSDATE-3/24) > (SALA.DATA+20/1440) ',
'            THEN',
'             ''E''',
'            ELSE',
'             ''A'' END AS STATUS',
'  INTO :P76_URL',
'    ,  :P76_STATUS',
'  FROM RMS_FILA_SALA_TELEORIENTACAO SALA',
' WHERE SALA.ID = :P76_SALA;',
'--',
'UPDATE RMS_FILA_SALA_TELEORIENTACAO SALA',
'   SET SALA.STATUS   = ''E''',
'   ,   SALA.MENSAGEM = ''DATA ENTRADA: '' || TO_CHAR(LOCALTIMESTAMP, ''DD/MM/YYYY HH24:MI:SS'')',
' WHERE SALA.ID       = :P76_SALA',
'   AND SALA.MENSAGEM IS NULL;'))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>25345960249570638
);
wwv_flow_imp.component_end;
end;
/
