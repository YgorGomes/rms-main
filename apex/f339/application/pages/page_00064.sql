prompt --application/pages/page_00064
begin
--   Manifest
--     PAGE: 00064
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
 p_id=>64
,p_name=>'Novo Agendamento'
,p_alias=>'NOVO-AGENDAMENTO'
,p_page_mode=>'MODAL'
,p_step_title=>'Novo agendamento'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>wwv_flow_imp.id(251255879017003865)
,p_page_template_options=>'#DEFAULT#'
,p_page_comment=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT :APP_IMAGES || file_name as IMAGEM,',
'       ',
'       CASE APPLICATION_FILE_ID WHEN 51984605781385601 THEN ''Agendamento de consultas''',
'                                WHEN 51986850087442785 THEN ''Agendamento de exames''',
'                                ',
'       END TEXTO,',
'       ',
'       CASE APPLICATION_FILE_ID WHEN 51984605781385601 THEN APEX_PAGE.GET_URL (P_APPLICATION => :APP_ID',
'                                                                              ,P_PAGE        => 50',
'                                                                              ,P_ITEMS       => ''P50_TIPO,P50_ESPECIALIDADE,P50_CEP,P50_IBGE,P50_ESTADO,P50_CIDADE,P50_TIPOBUSCA,P50_MOBILE,P50_LONGITUDE,P50_LATITUDE,P50_RETORNO_QUERY''',
'                                                                              ,P_VALUES      => ''1,,,,,,,,,,'')',
'                                WHEN 51986850087442785 THEN APEX_PAGE.GET_URL (P_APPLICATION => :APP_ID',
'                                                                              ,P_PAGE        => 50',
'                                                                              ,P_ITEMS       => ''P50_TIPO,P50_ESPECIALIDADE,P50_CEP,P50_IBGE,P50_ESTADO,P50_CIDADE,P50_TIPOBUSCA,P50_MOBILE,P50_LONGITUDE,P50_LATITUDE,P50_RETORNO_QUERY''',
'                                                                              ,P_VALUES      => ''2,,,,,,,,,,'')',
'                                ',
'       END LINK      ',
'  FROM apex_application_static_files',
' WHERE application_file_id in (51984605781385601, 51986850087442785)',
'ORDER BY APPLICATION_FILE_ID'))
,p_page_component_map=>'23'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(231931543254189831)
,p_plug_name=>'New'
,p_region_template_options=>'#DEFAULT#:t-Region--removeHeader:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>20
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_display_condition_type=>'FUNCTION_BODY'
,p_plug_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'IF 1 = 1',
' THEN',
'  RETURN FALSE;',
'END IF;'))
,p_plug_display_when_cond2=>'PLSQL'
,p_plug_read_only_when_type=>'ALWAYS'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(268948121096241473)
,p_plug_name=>unistr('Acesso r\00E1pido')
,p_region_name=>'RegionFarmacias'
,p_region_template_options=>'#DEFAULT#:t-Region--removeHeader:t-Region--noBorder:t-Region--scrollBody:margin-top-md'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>30
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_grid_column_span=>12
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ''https://imagens-portais.s3.amazonaws.com/portal-rms/icon-agendamento-consultas.svg'' AS IMAGEM,',
'       ''Agendamento de consultas'' AS TEXTO,',
'       APEX_PAGE.GET_URL (P_APPLICATION => :APP_ID',
'                                                                              ,P_PAGE        => 50',
'                                                                              ,P_ITEMS       => ''P50_TIPO,P50_ESPECIALIDADE,P50_CEP,P50_IBGE,P50_ESTADO,P50_CIDADE,P50_TIPOBUSCA,P50_MOBILE,P50_LONGITUDE,P50_LATITUDE,P50_RETORNO_QUERY''',
'                                                                              ,P_VALUES      => ''1,,,,,,,,,,'') AS LINK',
'',
'FROM DUAL',
'WHERE    PKG_RMS_COPART.FNC_REDE_CREDENCIADA(:GLOBAL_ID_CONTRATO_PLANO) = 1 ',
' UNION ALL',
' SELECT ''https://imagens-portais.s3.amazonaws.com/portal-rms/icon-agendamento-exames.svg'' AS IMAGEM,',
'       ''Agendamento de exames'' AS TEXTO,',
'       APEX_PAGE.GET_URL (P_APPLICATION => :APP_ID',
'                                                                              ,P_PAGE        => 50',
'                                                                              ,P_ITEMS       => ''P50_TIPO,P50_ESPECIALIDADE,P50_CEP,P50_IBGE,P50_ESTADO,P50_CIDADE,P50_TIPOBUSCA,P50_MOBILE,P50_LONGITUDE,P50_LATITUDE,P50_RETORNO_QUERY''',
'                                                                              ,P_VALUES      => ''2,,,,,,,,,,'') AS LINK',
'',
'FROM DUAL',
'WHERE    PKG_RMS_COPART.FNC_REDE_CREDENCIADA(:GLOBAL_ID_CONTRATO_PLANO) = 1 ',
'',
'/*',
'SELECT :APP_IMAGES || file_name as IMAGEM,',
'       ',
'       CASE APPLICATION_FILE_ID WHEN 51984605781385601 THEN ''Agendamento de consultas''',
'                                WHEN 51986850087442785 THEN ''Agendamento de exames''',
'                                ',
'       END TEXTO,',
'       ',
'       CASE APPLICATION_FILE_ID WHEN 51984605781385601 THEN APEX_PAGE.GET_URL (P_APPLICATION => :APP_ID',
'                                                                              ,P_PAGE        => 50',
'                                                                              ,P_ITEMS       => ''P50_TIPO,P50_ESPECIALIDADE,P50_CEP,P50_IBGE,P50_ESTADO,P50_CIDADE,P50_TIPOBUSCA,P50_MOBILE,P50_LONGITUDE,P50_LATITUDE,P50_RETORNO_QUERY''',
'                                                                              ,P_VALUES      => ''1,,,,,,,,,,'')',
'                                WHEN 51986850087442785 THEN APEX_PAGE.GET_URL (P_APPLICATION => :APP_ID',
'                                                                              ,P_PAGE        => 50',
'                                                                              ,P_ITEMS       => ''P50_TIPO,P50_ESPECIALIDADE,P50_CEP,P50_IBGE,P50_ESTADO,P50_CIDADE,P50_TIPOBUSCA,P50_MOBILE,P50_LONGITUDE,P50_LATITUDE,P50_RETORNO_QUERY''',
'                                                                              ,P_VALUES      => ''2,,,,,,,,,,'')',
'                                ',
'       END LINK      ',
'  FROM apex_application_static_files',
' WHERE application_file_id in (51984605781385601, 51986850087442785)',
'ORDER BY APPLICATION_FILE_ID*/'))
,p_lazy_loading=>false
,p_plug_source_type=>'NATIVE_CARDS'
,p_plug_query_num_rows_type=>'SCROLL'
,p_show_total_row_count=>false
,p_plug_comment=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT :APP_IMAGES || file_name as IMAGEM,',
'       ',
'       CASE APPLICATION_FILE_ID WHEN 51984605781385601 THEN ''Agendamento de consultas''',
'                                WHEN 51986850087442785 THEN ''Agendamento de exames''',
'                                ',
'       END TEXTO,',
'       ',
'       CASE APPLICATION_FILE_ID WHEN 51984605781385601 THEN APEX_PAGE.GET_URL (P_APPLICATION => :APP_ID',
'                                                                              ,P_PAGE        => 50',
'                                                                              ,P_ITEMS       => ''P50_TIPO,P50_ESPECIALIDADE,P50_CEP,P50_IBGE,P50_ESTADO,P50_CIDADE,P50_TIPOBUSCA,P50_MOBILE,P50_LONGITUDE,P50_LATITUDE,P50_RETORNO_QUERY''',
'                                                                              ,P_VALUES      => ''1,,,,,,,,,,'')',
'                                WHEN 51986850087442785 THEN APEX_PAGE.GET_URL (P_APPLICATION => :APP_ID',
'                                                                              ,P_PAGE        => 50',
'                                                                              ,P_ITEMS       => ''P50_TIPO,P50_ESPECIALIDADE,P50_CEP,P50_IBGE,P50_ESTADO,P50_CIDADE,P50_TIPOBUSCA,P50_MOBILE,P50_LONGITUDE,P50_LATITUDE,P50_RETORNO_QUERY''',
'                                                                              ,P_VALUES      => ''2,,,,,,,,,,'')',
'                                ',
'       END LINK      ',
'  FROM apex_application_static_files',
' WHERE application_file_id in (51984605781385601, 51986850087442785)',
'ORDER BY APPLICATION_FILE_ID'))
);
wwv_flow_imp_page.create_card(
 p_id=>wwv_flow_imp.id(232052799019520832)
,p_region_id=>wwv_flow_imp.id(268948121096241473)
,p_layout_type=>'GRID'
,p_grid_column_count=>4
,p_title_adv_formatting=>false
,p_title_column_name=>'TEXTO'
,p_sub_title_adv_formatting=>false
,p_body_adv_formatting=>false
,p_second_body_adv_formatting=>false
,p_icon_source_type=>'URL'
,p_icon_image_url=>'&IMAGEM.'
,p_icon_position=>'START'
,p_media_adv_formatting=>false
);
wwv_flow_imp_page.create_card_action(
 p_id=>wwv_flow_imp.id(232053266869520834)
,p_card_id=>wwv_flow_imp.id(232052799019520832)
,p_action_type=>'FULL_CARD'
,p_display_sequence=>10
,p_link_target_type=>'REDIRECT_URL'
,p_link_target=>'&LINK.'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(231931644272189832)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(231931543254189831)
,p_button_name=>'BTN_CONSULTA'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--large:t-Button--danger:t-Button--stretch:t-Button--gapTop:t-Button--gapBottom'
,p_button_template_id=>wwv_flow_imp.id(401137767114715783)
,p_button_image_alt=>'Agendamento de consulta'
,p_button_alignment=>'RIGHT'
,p_button_redirect_url=>'f?p=&APP_ID.:50:&SESSION.::&DEBUG.::P50_TIPO,P50_ESPECIALIDADE,P50_CEP,P50_IBGE,P50_ESTADO,P50_CIDADE,P50_TIPOBUSCA,P50_MOBILE,P50_LATITUDE,P50_LONGITUDE,P50_RETORNO_QUERY:1,,,,,,,,,,'
,p_grid_new_row=>'Y'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(231931931383189835)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(231931543254189831)
,p_button_name=>'BTN_EXAME'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--large:t-Button--danger:t-Button--stretch:t-Button--gapTop:t-Button--gapBottom'
,p_button_template_id=>wwv_flow_imp.id(401137767114715783)
,p_button_image_alt=>'Agendamento de exame'
,p_button_alignment=>'RIGHT'
,p_button_redirect_url=>'f?p=&APP_ID.:50:&SESSION.::&DEBUG.::P50_TIPO,P50_ESPECIALIDADE,P50_CEP,P50_IBGE,P50_ESTADO,P50_CIDADE,P50_TIPOBUSCA,P50_MOBILE,P50_LATITUDE,P50_LONGITUDE,P50_RETORNO_QUERY:2,,,,,,,,,,'
,p_grid_new_row=>'Y'
);
wwv_flow_imp.component_end;
end;
/
