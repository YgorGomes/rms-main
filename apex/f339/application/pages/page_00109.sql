prompt --application/pages/page_00109
begin
--   Manifest
--     PAGE: 00109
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
 p_id=>109
,p_name=>'COPART_INFORMACAO_PAGAMENTO'
,p_alias=>'COPART-INFORMACAO-PAGAMENTO'
,p_page_mode=>'MODAL'
,p_step_title=>unistr('Pre\00E7o Fixo')
,p_autocomplete_on_off=>'OFF'
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'18'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(245548009636218015)
,p_plug_name=>'TITULO'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(401048254937715723)
,p_plug_display_sequence=>20
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<br>',
'<h2 align="center">',
unistr('    Pagamentos de Pre\00E7o Fixo'),
'</h2>',
'<br>',
'<br>'))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(245548091524218016)
,p_plug_name=>'FORM'
,p_region_template_options=>'#DEFAULT#'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(401073818017715736)
,p_plug_display_sequence=>30
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT PROT.NUMERO_PROTOCOLO',
'  ,    FAT.DATA_PAGAMENTO',
'  ,    FAT.VALOR_TOTAL/100 VALOR_TOTAL',
'  ,    ''<a href="''|| FAT.URL_FATURA || ''" target="_blank"><i class="fa fa-download" aria-hidden="true"></i></a>'' FATURA',
'  FROM RMS_COPART_PAGAMENTO_PROTOCOLO CPP',
'  ,    RMS_IUGU_FATURA FAT',
'  ,    CRM_PROTOCOLO   PROT',
' WHERE CPP.ID_PROTOCOLO             = PROT.ID_PROTOCOLO',
'   AND CPP.ID_IUGU_FATURA           = FAT.ID',
'   AND CPP.ID_CLIENTE_BENEFICIARIO  = :GLOBAL_ID_CLIENTE_BENEFICIARIO',
' ORDER BY FAT.DATA_PAGAMENTO DESC'))
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'MILLIMETERS'
,p_prn_paper_size=>'A4'
,p_prn_width=>297
,p_prn_height=>210
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header=>'FORM'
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
 p_id=>wwv_flow_imp.id(245548147252218017)
,p_max_row_count=>'1000000'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_show_search_bar=>'N'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'N'
,p_enable_mail_download=>'Y'
,p_owner=>'RMSOWN'
,p_internal_uid=>126415714049175834
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(245548302900218018)
,p_db_column_name=>'NUMERO_PROTOCOLO'
,p_display_order=>10
,p_column_identifier=>'A'
,p_column_label=>'Protocolo'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(245548382846218019)
,p_db_column_name=>'DATA_PAGAMENTO'
,p_display_order=>20
,p_column_identifier=>'B'
,p_column_label=>'Data do Pagamento'
,p_column_type=>'DATE'
,p_column_alignment=>'CENTER'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(245548444574218020)
,p_db_column_name=>'VALOR_TOTAL'
,p_display_order=>30
,p_column_identifier=>'C'
,p_column_label=>'Valor Total'
,p_column_type=>'NUMBER'
,p_column_alignment=>'CENTER'
,p_format_mask=>'FML999G999G999G999G990D00'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(245548581547218021)
,p_db_column_name=>'FATURA'
,p_display_order=>40
,p_column_identifier=>'D'
,p_column_label=>'Fatura'
,p_column_type=>'STRING'
,p_display_text_as=>'WITHOUT_MODIFICATION'
,p_column_alignment=>'CENTER'
,p_format_mask=>'PCT_GRAPH:::'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(246952997468797273)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'1278206'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'NUMERO_PROTOCOLO:DATA_PAGAMENTO:VALOR_TOTAL:FATURA'
);
wwv_flow_imp.component_end;
end;
/
