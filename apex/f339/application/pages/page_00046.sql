prompt --application/pages/page_00046
begin
--   Manifest
--     PAGE: 00046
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
 p_id=>46
,p_name=>'RMS-PORTAL-BENE-HISTORICO DE PAGAMENTOS'
,p_alias=>'BNF-PORTAL-BENE-HISTORICO-DE-PAGAMENTOS'
,p_step_title=>unistr('Hist\00F3rico de pagamentos')
,p_autocomplete_on_off=>'OFF'
,p_javascript_code=>wwv_flow_string.join(wwv_flow_t_varchar2(
'function fncDownload(){',
'',
'  var url = document.getElementById(''P46_URL'').value + ''.pdf'';',
'',
'  window.open(url);',
'  ',
'}'))
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'#RegionHistoricoPagamentos_heading{',
'    font-size: 22px;',
'    font-weight: 600;',
'    margin-bottom: 10px;',
'    color: #CE1D1D;',
'}'))
,p_step_template=>wwv_flow_imp.id(403879592100264662)
,p_page_template_options=>'#DEFAULT#'
,p_page_component_map=>'18'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(180768420095689633)
,p_plug_name=>unistr('Produto Indispon\00EDvel')
,p_region_template_options=>'#DEFAULT#:t-Region--textContent:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>20
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
unistr('<h1 align="center"> Voc\00EA n\00E3o tem permiss\00E3o para acessar este servi\00E7o. </h1>'),
'<h2 align="center"> Entre em contato com nossa central: &GLOBAL_TELEFONE_CENTRAL.. </h2>'))
,p_plug_display_condition_type=>'EXISTS'
,p_plug_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT 1 FROM DUAL',
'WHERE :GLOBAL_GATEWAY_PAGTO = 0'))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(180768607703689635)
,p_plug_name=>unistr('Bot\00E3o')
,p_parent_plug_id=>wwv_flow_imp.id(180768420095689633)
,p_region_template_options=>'#DEFAULT#:t-Region--removeHeader:t-Region--noBorder:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>10
,p_plug_display_point=>'SUB_REGIONS'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(253045142599891748)
,p_plug_name=>unistr('Hist\00F3rico de pagamentos')
,p_region_name=>'RegionHistoricoPagamentos'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>10
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT REPLACE(IUFA.URL,''https://faturas.iugu.com/'')                                                        FATURA,',
'       ''<a href="#" alt="''||IUFA.URL||''" class="downloadFatura"> <span class="fa fa-download"></span> </a>'' DOWNLOAD,',
'       CASE WHEN IUFA.STATUS = ''paid'' THEN ''Pago''',
'                                      ELSE IUFA.STATUS',
'       END STATUS,',
'       TO_TIMESTAMP(SUBSTR(REPLACE(IUFA.DATA_PAGAMENTO,''T'','' ''),1,19) , ''YYYY-MM-DD HH24:MI:SS'')            DATA_PAGAMENTO,',
'       IUFA.VALOR_TOTAL,',
'       IUFA.CARTAO_MASCARADO                        CARTAO',
'  FROM TABLE(PKG_INTEGRACOES_IUGU_V2.FNC_LISTAR_FATURAS(P_ID_EMPRESA           => 10,',
'                                                        P_ID_BENEFICIARIO_IUGU => :GLOBAL_ID_BENEFICIARIO_IUGU)) IUFA'))
,p_plug_source_type=>'NATIVE_IR'
,p_plug_display_condition_type=>'EXISTS'
,p_plug_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT 1 FROM DUAL',
'WHERE :GLOBAL_GATEWAY_PAGTO = 1'))
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'MILLIMETERS'
,p_prn_paper_size=>'A4'
,p_prn_width=>297
,p_prn_height=>210
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header=>unistr('Hist\00F3rico de pagamentos')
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
,p_plug_comment=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT REPLACE(URL_FATURA,''https://faturas.iugu.com/'') FATURA',
'    ,    ',
'    ,    DECODE(STATUS, ''paid'', ''PAGO'') STATUS',
'    ,    DATA_PAGAMENTO',
'    ,    VALOR_TOTAL',
'    ,    CARTAO',
'    FROM TABLE (PKG_INTEGRACOES_IUGU.FNC_LISTA_FATURAS_BENEFICIARIO(P_ID_BENEFICIARIO_IUGU => :GLOBAL_ID_BENEFICIARIO_IUGU',
'                                                                    ,P_ID_CLIENTE          => :GLOBAL_ID_CLIENTE))'))
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(180767631089689626)
,p_max_row_count=>'1000000'
,p_no_data_found_message=>'Nenhum pagamento encontrado.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_show_search_bar=>'N'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'N'
,p_enable_mail_download=>'Y'
,p_owner=>'AGOBI'
,p_internal_uid=>13310402485436202
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(180767743826689627)
,p_db_column_name=>'FATURA'
,p_display_order=>10
,p_column_identifier=>'A'
,p_column_label=>'Visualizar fatura'
,p_column_link=>'f?p=&APP_ID.:49:&SESSION.::&DEBUG.::P49_URL:#FATURA#'
,p_column_linktext=>'<span class="fa fa-eye"></span>'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(180767902448689628)
,p_db_column_name=>'DOWNLOAD'
,p_display_order=>20
,p_column_identifier=>'B'
,p_column_label=>'Download'
,p_column_type=>'STRING'
,p_display_text_as=>'WITHOUT_MODIFICATION'
,p_column_alignment=>'CENTER'
,p_format_mask=>'PCT_GRAPH:::'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(180767990315689629)
,p_db_column_name=>'STATUS'
,p_display_order=>30
,p_column_identifier=>'C'
,p_column_label=>unistr('Situa\00E7\00E3o')
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(180768237481689632)
,p_db_column_name=>'CARTAO'
,p_display_order=>60
,p_column_identifier=>'F'
,p_column_label=>unistr('Cart\00E3o')
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(145410767964705923)
,p_db_column_name=>'DATA_PAGAMENTO'
,p_display_order=>70
,p_column_identifier=>'I'
,p_column_label=>'Data Pagamento'
,p_column_type=>'DATE'
,p_column_alignment=>'CENTER'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(145410896025705924)
,p_db_column_name=>'VALOR_TOTAL'
,p_display_order=>80
,p_column_identifier=>'J'
,p_column_label=>'Valor Total'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(180941623263428404)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'134844'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'FATURA:CARTAO:STATUS:DOWNLOAD'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(220036547342169984)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(253045142599891748)
,p_button_name=>'CANCEL'
,p_button_static_id=>'btnVoltar'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--mobileHideLabel:t-Button--danger:t-Button--simple:t-Button--iconLeft:t-Button--hoverIconPush:t-Button--gapTop'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'Voltar'
,p_button_position=>'BELOW_BOX'
,p_button_alignment=>'LEFT'
,p_button_redirect_url=>'f?p=&APP_ID.:6:&SESSION.::&DEBUG.:6::'
,p_icon_css_classes=>'fa-arrow-left'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(180953739752734891)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(180768607703689635)
,p_button_name=>'Home'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--large:t-Button--danger:t-Button--stretch:t-Button--gapTop:t-Button--gapBottom'
,p_button_template_id=>wwv_flow_imp.id(401137767114715783)
,p_button_image_alt=>'Voltar'
,p_button_alignment=>'RIGHT'
,p_button_redirect_url=>'f?p=&APP_ID.:6:&SESSION.::&DEBUG.:::'
,p_grid_new_row=>'Y'
,p_grid_column_span=>2
,p_grid_column=>6
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(251248815420907034)
,p_name=>'P46_URL'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(253045142599891748)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(251248898287907035)
,p_name=>'AD_DOWNLOAD_FATURA'
,p_event_sequence=>10
,p_triggering_element_type=>'JQUERY_SELECTOR'
,p_triggering_element=>'.downloadFatura'
,p_bind_type=>'live'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'click'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(251248955829907036)
,p_event_id=>wwv_flow_imp.id(251248898287907035)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attribute_01=>'$("#P46_URL").val($(this.triggeringElement).attr(''alt''));'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(251249064985907037)
,p_event_id=>wwv_flow_imp.id(251248898287907035)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P46_URL'
,p_attribute_01=>'N'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(251249152216907038)
,p_event_id=>wwv_flow_imp.id(251248898287907035)
,p_event_result=>'TRUE'
,p_action_sequence=>30
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attribute_01=>'fncDownload();'
);
wwv_flow_imp.component_end;
end;
/
