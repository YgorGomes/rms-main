prompt --application/pages/page_00047
begin
--   Manifest
--     PAGE: 00047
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
 p_id=>47
,p_name=>'RMS-PORTAL-BENE-HISTORICO DE PAGAMENTOS ITENS'
,p_alias=>'BNF-PORTAL-BENE-HISTORICO-DE-PAGAMENTOS-ITENS'
,p_page_mode=>'MODAL'
,p_step_title=>'Detalhes'
,p_autocomplete_on_off=>'OFF'
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'#btnVoltar{',
'    width: 160px;',
'}',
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
'',
'#RegionHistoricoPagamentos_heading{',
'    font-size: 22px;',
'    font-weight: 600;',
'    margin-bottom: 10px;',
'    color: #333333;',
'}'))
,p_step_template=>wwv_flow_imp.id(251255879017003865)
,p_page_template_options=>'#DEFAULT#'
,p_page_component_map=>'18'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(286819281233897172)
,p_plug_name=>'Itens'
,p_region_name=>'RegionHistoricoPagamentosItens'
,p_region_template_options=>'#DEFAULT#:t-Region--removeHeader:t-Region--textContent:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>10
,p_plug_grid_column_span=>11
,p_location=>'WEB_SOURCE'
,p_web_src_module_id=>wwv_flow_imp.id(251822723124471375)
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select ITEM.ITENS_DESCRICAO,',
'       ITEM.ITENS_QUANTIDADE,',
'       ITEM.ITENS_VALOR/100  ITENS_VALOR',
'  from #APEX$SOURCE_DATA# DADOS,',
'       JSON_TABLE(''{"p_itens":''||DADOS.P_ITENS||''}'',''$.p_itens[*]''',
'         COLUMNS (ITENS_DESCRICAO     VARCHAR2(1000) path ''$.p_descricao'',',
'                  ITENS_QUANTIDADE    NUMBER(10,2)   path ''$.p_quantidade'',',
'                  ITENS_VALOR         NUMBER(10,2)   path ''$.p_preco_centavos'')) ITEM',
' where DADOS.P_CODIGO_FATURA = :P47_CODIGO_FATURA'))
,p_source_post_processing=>'SQL'
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header=>unistr('Hist\00F3rico de Pagamentos')
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(286819320934897172)
,p_name=>'BNF-PORTAL-BENE-HISTORICO DE PAGAMENTOS'
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'Nenhum pagamento foi realizado.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_show_search_bar=>'N'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'N'
,p_enable_mail_download=>'N'
,p_owner=>'RMSDEV_ADMIN'
,p_internal_uid=>67525871378912643
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(252632448806841167)
,p_db_column_name=>'ITENS_DESCRICAO'
,p_display_order=>10
,p_column_identifier=>'F'
,p_column_label=>unistr('Descri\00E7\00E3o')
,p_allow_sorting=>'N'
,p_allow_filtering=>'N'
,p_allow_highlighting=>'N'
,p_allow_ctrl_breaks=>'N'
,p_allow_aggregations=>'N'
,p_allow_computations=>'N'
,p_allow_charting=>'N'
,p_allow_group_by=>'N'
,p_allow_pivot=>'N'
,p_allow_hide=>'N'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(252632473901841168)
,p_db_column_name=>'ITENS_QUANTIDADE'
,p_display_order=>20
,p_column_identifier=>'G'
,p_column_label=>'Quantidade'
,p_allow_sorting=>'N'
,p_allow_filtering=>'N'
,p_allow_highlighting=>'N'
,p_allow_ctrl_breaks=>'N'
,p_allow_aggregations=>'N'
,p_allow_computations=>'N'
,p_allow_charting=>'N'
,p_allow_group_by=>'N'
,p_allow_pivot=>'N'
,p_allow_hide=>'N'
,p_column_type=>'NUMBER'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(252632657633841170)
,p_db_column_name=>'ITENS_VALOR'
,p_display_order=>30
,p_column_identifier=>'I'
,p_column_label=>'Valor Total'
,p_allow_sorting=>'N'
,p_allow_filtering=>'N'
,p_allow_highlighting=>'N'
,p_allow_ctrl_breaks=>'N'
,p_allow_computations=>'N'
,p_allow_charting=>'N'
,p_allow_group_by=>'N'
,p_allow_pivot=>'N'
,p_allow_hide=>'N'
,p_column_type=>'NUMBER'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'FML999G999G999G999G990D00'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(286826945903897612)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'337823'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'ITENS_DESCRICAO:ITENS_QUANTIDADE:ITENS_VALOR:'
,p_sum_columns_on_break=>'ITENS_VALOR'
);
wwv_flow_imp_shared.create_web_source_comp_param(
 p_id=>wwv_flow_imp.id(180779161073817148)
,p_page_id=>47
,p_web_src_param_id=>wwv_flow_imp.id(180778861921817141)
,p_page_plug_id=>wwv_flow_imp.id(286819281233897172)
,p_value_type=>'STATIC'
,p_value=>'v1oDnBW7Ei1kiCytiIbh456R2W97ufF58MLXyosi'
);
wwv_flow_imp_shared.create_web_source_comp_param(
 p_id=>wwv_flow_imp.id(253068336193989968)
,p_page_id=>47
,p_web_src_param_id=>wwv_flow_imp.id(252837967908323292)
,p_page_plug_id=>wwv_flow_imp.id(286819281233897172)
,p_value_type=>'STATIC'
,p_value=>'1'
);
wwv_flow_imp_shared.create_web_source_comp_param(
 p_id=>wwv_flow_imp.id(253068789676989969)
,p_page_id=>47
,p_web_src_param_id=>wwv_flow_imp.id(251838177461495081)
,p_page_plug_id=>wwv_flow_imp.id(286819281233897172)
,p_value_type=>'STATIC'
);
wwv_flow_imp_shared.create_web_source_comp_param(
 p_id=>wwv_flow_imp.id(253069272653989969)
,p_page_id=>47
,p_web_src_param_id=>wwv_flow_imp.id(251840289666499071)
,p_page_plug_id=>wwv_flow_imp.id(286819281233897172)
,p_value_type=>'STATIC'
);
wwv_flow_imp_shared.create_web_source_comp_param(
 p_id=>wwv_flow_imp.id(253069779009989970)
,p_page_id=>47
,p_web_src_param_id=>wwv_flow_imp.id(251839984035498648)
,p_page_plug_id=>wwv_flow_imp.id(286819281233897172)
,p_value_type=>'STATIC'
,p_value=>'05/05/2021T00:00:00-03:00'
);
wwv_flow_imp_shared.create_web_source_comp_param(
 p_id=>wwv_flow_imp.id(253070301837989970)
,p_page_id=>47
,p_web_src_param_id=>wwv_flow_imp.id(251839689908498129)
,p_page_plug_id=>wwv_flow_imp.id(286819281233897172)
,p_value_type=>'STATIC'
,p_value=>'05/05/2021T23:59:59-03:00'
);
wwv_flow_imp_shared.create_web_source_comp_param(
 p_id=>wwv_flow_imp.id(253070810026989970)
,p_page_id=>47
,p_web_src_param_id=>wwv_flow_imp.id(251838839487496195)
,p_page_plug_id=>wwv_flow_imp.id(286819281233897172)
,p_value_type=>'STATIC'
);
wwv_flow_imp_shared.create_web_source_comp_param(
 p_id=>wwv_flow_imp.id(253071292368989970)
,p_page_id=>47
,p_web_src_param_id=>wwv_flow_imp.id(251825113413480948)
,p_page_plug_id=>wwv_flow_imp.id(286819281233897172)
,p_value_type=>'STATIC'
,p_value=>'paid'
);
wwv_flow_imp_shared.create_web_source_comp_param(
 p_id=>wwv_flow_imp.id(253071752655989971)
,p_page_id=>47
,p_web_src_param_id=>wwv_flow_imp.id(251837866529494636)
,p_page_plug_id=>wwv_flow_imp.id(286819281233897172)
,p_value_type=>'STATIC'
,p_value=>'E39D186C1904492CB9BFFDFE3E925F34'
);
wwv_flow_imp_shared.create_web_source_comp_param(
 p_id=>wwv_flow_imp.id(253072296450989971)
,p_page_id=>47
,p_web_src_param_id=>wwv_flow_imp.id(251840596043499549)
,p_page_plug_id=>wwv_flow_imp.id(286819281233897172)
,p_value_type=>'STATIC'
);
wwv_flow_imp_shared.create_web_source_comp_param(
 p_id=>wwv_flow_imp.id(253072819972989971)
,p_page_id=>47
,p_web_src_param_id=>wwv_flow_imp.id(251839431062497509)
,p_page_plug_id=>wwv_flow_imp.id(286819281233897172)
,p_value_type=>'STATIC'
);
wwv_flow_imp_shared.create_web_source_comp_param(
 p_id=>wwv_flow_imp.id(253073250318989972)
,p_page_id=>47
,p_web_src_param_id=>wwv_flow_imp.id(251839051172496660)
,p_page_plug_id=>wwv_flow_imp.id(286819281233897172)
,p_value_type=>'STATIC'
);
wwv_flow_imp_shared.create_web_source_comp_param(
 p_id=>wwv_flow_imp.id(253073826505989972)
,p_page_id=>47
,p_web_src_param_id=>wwv_flow_imp.id(251838465102495639)
,p_page_plug_id=>wwv_flow_imp.id(286819281233897172)
,p_value_type=>'STATIC'
,p_value=>'QLSXDGGEJL'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(252632300323841166)
,p_name=>'P47_CODIGO_FATURA'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(286819281233897172)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp.component_end;
end;
/
