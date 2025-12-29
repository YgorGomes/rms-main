prompt --application/pages/page_00013
begin
--   Manifest
--     PAGE: 00013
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
 p_id=>13
,p_name=>'RMS-MEDICAMENTOS E FARMACIAS'
,p_alias=>'PNB-MEDICAMENTOS-E-FARMACIAS'
,p_step_title=>'Desconto em Medicamentos'
,p_autocomplete_on_off=>'OFF'
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'.t-Region--stacked:first-child {',
'    text-align: center;',
'}',
'',
'#buscarFarmacias{',
'    width: 100px;',
'    margin-bottom: 10px;      ',
'}',
'',
'#buscarMedicamentos{',
'    width: 100px;',
'    margin-bottom: 10px;     ',
'}',
'',
'.Title {',
'    color: #ce1d1d;',
'    font-size: 22px;',
'    font-weight: 600;',
'    margin-bottom: 20px;',
'}',
'',
'.Subtitle {',
'    color: #3f3f40;',
'    font-size: 15px;',
'    font-weight: 600;',
'    margin-bottom: 30px;',
'    line-height: 30px;',
'}',
'',
'#textoMedicamentos{',
'    font-size: 15px;',
'    font-weight: 600;',
'    color: #3f3f40;',
'}',
'',
'#textoFarmacias{',
'    font-size: 15px;',
'    font-weight: 600;',
'    color: #3f3f40;',
'}',
'',
'#BTNMedicamentos{',
'	background-color: transparent;',
'	border: none;',
'}',
'',
'#BTNFarmacias{',
'	background-color: transparent;',
'	border: none;',
'}'))
,p_step_template=>wwv_flow_imp.id(403879592100264662)
,p_page_template_options=>'#DEFAULT#'
,p_page_component_map=>'18'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(272843651898090119)
,p_plug_name=>'Escolha a Busca'
,p_region_template_options=>'#DEFAULT#:t-Region--stacked:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>30
,p_include_in_reg_disp_sel_yn=>'Y'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(462989486358360330)
,p_plug_name=>unistr('Busca de Farm\00E1cias')
,p_region_name=>'RegionFiltros'
,p_parent_plug_id=>wwv_flow_imp.id(272843651898090119)
,p_icon_css_classes=>'fa-search'
,p_region_template_options=>'#DEFAULT#:t-Region--textContent:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>10
,p_plug_display_point=>'SUB_REGIONS'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(463466405930568111)
,p_plug_name=>unistr('Farm\00E1cias Encontradas')
,p_region_name=>'RegionFarmacias'
,p_parent_plug_id=>wwv_flow_imp.id(272843651898090119)
,p_region_template_options=>'#DEFAULT#:t-Region--textContent:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>20
,p_plug_display_point=>'SUB_REGIONS'
,p_location=>'WEB_SOURCE'
,p_web_src_module_id=>wwv_flow_imp.id(410252045095417404)
,p_query_type=>'SQL'
,p_plug_source_type=>'NATIVE_IR'
,p_plug_display_condition_type=>'ITEM_IS_NOT_NULL'
,p_plug_display_when_condition=>'P13_ESTADO'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header=>unistr('Consulta de Farm\00E1cias')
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
 p_id=>wwv_flow_imp.id(463466502512568111)
,p_name=>'PNB-FARMACIA'
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_show_search_bar=>'N'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'N'
,p_enable_mail_download=>'N'
,p_owner=>'CONSULTOR.RHANIEL'
,p_internal_uid=>296009273908314687
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(220666045484374221)
,p_db_column_name=>'UF'
,p_display_order=>1
,p_column_identifier=>'A'
,p_column_label=>'UF'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(220666524858374222)
,p_db_column_name=>'CEP'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'CEP'
,p_column_type=>'NUMBER'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(220666875932374222)
,p_db_column_name=>'LOJA'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Loja'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(220667230431374223)
,p_db_column_name=>'REDE'
,p_display_order=>4
,p_column_identifier=>'D'
,p_column_label=>'Rede'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(220667633551374223)
,p_db_column_name=>'BAIRRO'
,p_display_order=>5
,p_column_identifier=>'E'
,p_column_label=>'Bairro'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(220668033121374223)
,p_db_column_name=>'CIDADE'
,p_display_order=>6
,p_column_identifier=>'F'
,p_column_label=>'Cidade'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(220668459493374223)
,p_db_column_name=>'ESTADO'
,p_display_order=>7
,p_column_identifier=>'G'
,p_column_label=>'Estado'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(220668869207374223)
,p_db_column_name=>'ENDERECO'
,p_display_order=>8
,p_column_identifier=>'H'
,p_column_label=>unistr('Endere\00E7o')
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(220669264938374223)
,p_db_column_name=>'LATITUDE'
,p_display_order=>9
,p_column_identifier=>'I'
,p_column_label=>'Latitude'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(220669708421374224)
,p_db_column_name=>'TELEFONE'
,p_display_order=>10
,p_column_identifier=>'J'
,p_column_label=>'Telefone'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(220670057625374224)
,p_db_column_name=>'DISTANCIA'
,p_display_order=>11
,p_column_identifier=>'K'
,p_column_label=>'Distancia'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(220670465861374224)
,p_db_column_name=>'LONGITUDE'
,p_display_order=>12
,p_column_identifier=>'L'
,p_column_label=>'Longitude'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(220670900227374224)
,p_db_column_name=>'COMPLEMENTO'
,p_display_order=>13
,p_column_identifier=>'M'
,p_column_label=>'Complemento'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(220671251235374225)
,p_db_column_name=>'TIPOATENDIMENTO'
,p_display_order=>14
,p_column_identifier=>'N'
,p_column_label=>'Tipoatendimento'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(463474555181568430)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'532144'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'CEP:LOJA:REDE:ENDERECO:COMPLEMENTO:BAIRRO:CIDADE:ESTADO:TELEFONE:'
);
wwv_flow_imp_shared.create_web_source_comp_param(
 p_id=>wwv_flow_imp.id(220664133355374214)
,p_page_id=>13
,p_web_src_param_id=>wwv_flow_imp.id(410254183989417407)
,p_page_plug_id=>wwv_flow_imp.id(463466405930568111)
,p_value_type=>'ITEM'
,p_value=>'P19_BAIRRO'
);
wwv_flow_imp_shared.create_web_source_comp_param(
 p_id=>wwv_flow_imp.id(220664684341374215)
,p_page_id=>13
,p_web_src_param_id=>wwv_flow_imp.id(410253767514417407)
,p_page_plug_id=>wwv_flow_imp.id(463466405930568111)
,p_value_type=>'ITEM'
,p_value=>'P19_CIDADE'
);
wwv_flow_imp_shared.create_web_source_comp_param(
 p_id=>wwv_flow_imp.id(220665166761374215)
,p_page_id=>13
,p_web_src_param_id=>wwv_flow_imp.id(410253032780417407)
,p_page_plug_id=>wwv_flow_imp.id(463466405930568111)
,p_value_type=>'STATIC'
,p_value=>'60201'
);
wwv_flow_imp_shared.create_web_source_comp_param(
 p_id=>wwv_flow_imp.id(220665683255374216)
,p_page_id=>13
,p_web_src_param_id=>wwv_flow_imp.id(410253383740417407)
,p_page_plug_id=>wwv_flow_imp.id(463466405930568111)
,p_value_type=>'ITEM'
,p_value=>'P19_ESTADO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(516407819055027910)
,p_plug_name=>'Medicamentos Encontrados'
,p_region_name=>'RegionMedicamentos'
,p_parent_plug_id=>wwv_flow_imp.id(272843651898090119)
,p_region_template_options=>'#DEFAULT#:t-Region--textContent:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>40
,p_plug_display_point=>'SUB_REGIONS'
,p_location=>'WEB_SOURCE'
,p_web_src_module_id=>wwv_flow_imp.id(409898577097018526)
,p_query_type=>'SQL'
,p_plug_source_type=>'NATIVE_IR'
,p_plug_display_condition_type=>'VAL_OF_ITEM_IN_COND_EQ_COND2'
,p_plug_display_when_condition=>'P13_RETORNA'
,p_plug_display_when_cond2=>'1'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header=>'Consulta de Medicamentos'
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
 p_id=>wwv_flow_imp.id(516407893653027910)
,p_name=>'teste'
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>unistr('N\00E3o encontramos medicamentos com esse filtro informado.')
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_show_search_bar=>'N'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'N'
,p_enable_mail_download=>'N'
,p_owner=>'CONSULTOR.RHANIEL'
,p_internal_uid=>348950665048774486
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(220686250977400789)
,p_db_column_name=>'ID'
,p_display_order=>1
,p_column_identifier=>'A'
,p_column_label=>'Id'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(220686721978400792)
,p_db_column_name=>'PMC'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Valor'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(220687033177400792)
,p_db_column_name=>'TIPO'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Tipo'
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
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(220687461228400793)
,p_db_column_name=>'DESCONTO'
,p_display_order=>4
,p_column_identifier=>'D'
,p_column_label=>'Desconto %'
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
,p_display_text_as=>'WITHOUT_MODIFICATION'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'PCT_GRAPH:::'
,p_rpt_show_filter_lov=>'N'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(220687885338400793)
,p_db_column_name=>'SUBSIDIO'
,p_display_order=>5
,p_column_identifier=>'E'
,p_column_label=>'Subsidio'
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
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(220688230042400793)
,p_db_column_name=>'LABORATORIO'
,p_display_order=>6
,p_column_identifier=>'F'
,p_column_label=>unistr('Laborat\00F3rio')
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
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(220688675924400793)
,p_db_column_name=>'APRESENTACAO'
,p_display_order=>7
,p_column_identifier=>'G'
,p_column_label=>'Medicamentos'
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
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(220689070151400794)
,p_db_column_name=>'PRINCIPIOATIVO'
,p_display_order=>8
,p_column_identifier=>'H'
,p_column_label=>unistr('Princ\00EDpio Ativo')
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
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(516413187268028391)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'532322'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'LABORATORIO:TIPO:PRINCIPIOATIVO:APRESENTACAO:DESCONTO:'
);
wwv_flow_imp_shared.create_web_source_comp_param(
 p_id=>wwv_flow_imp.id(220684883035400784)
,p_page_id=>13
,p_web_src_param_id=>wwv_flow_imp.id(409899216452018534)
,p_page_plug_id=>wwv_flow_imp.id(516407819055027910)
,p_value_type=>'STATIC'
,p_value=>'WFZxCLMipX5a1CwqbywRr4ey4GQvOhDi7nLxc6Kw'
);
wwv_flow_imp_shared.create_web_source_comp_param(
 p_id=>wwv_flow_imp.id(220685428201400785)
,p_page_id=>13
,p_web_src_param_id=>wwv_flow_imp.id(409899969893018535)
,p_page_plug_id=>wwv_flow_imp.id(516407819055027910)
,p_value_type=>'SQL_QUERY'
,p_value=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT REPLACE(REPLACE(:APP_USER,''-''),''.'')',
'  FROM DUAL;'))
);
wwv_flow_imp_shared.create_web_source_comp_param(
 p_id=>wwv_flow_imp.id(220685870517400785)
,p_page_id=>13
,p_web_src_param_id=>wwv_flow_imp.id(410103423144802415)
,p_page_plug_id=>wwv_flow_imp.id(516407819055027910)
,p_value_type=>'ITEM'
,p_value=>'P18_NOME_MEDICAMNETO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(408409765027314711)
,p_plug_name=>'New'
,p_region_template_options=>'#DEFAULT#:t-Region--removeHeader:t-Region--stacked:t-Region--scrollBody:margin-top-md'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>20
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
unistr('<div class="Title"> Medicamentos e Farm\00E1cias </div>'),
'',
unistr('<div class="Subtitle"> Com a Rede Mais Sa\00FAde Voc\00EA t\00EAm acesso a sua<br>Carteirinha Digital e descontos de 75% nas principais <br>redes farmac\00EAuticas do Brasil. </div>'),
'',
'<div class="BotoesMedicamentos">',
unistr(' <span> <button id="BTNMedicamentos" type="button" onclick="apex.submit({request:''MEDICAMENTOS'',validate:true});"> <img id="buscarMedicamentos" src="#APP_IMAGES#rem\00E9dios.png"> </img> <br> <span id="textoMedicamentos"> Buscar Medicamentos </span> </bu')
||'tton> </span>',
'',
unistr(' <span> <button id="BTNFarmacias" type="button" onclick="apex.submit({request:''FARMACIAS'',validate:true});"> <img id="buscarFarmacias" src="#APP_IMAGES#farm\00E1cias.png"> </img> <br> <span id="textoFarmacias"> Buscar Farm\00E1cias </span> </button> </span>'),
'',
'</div>',
'',
'<div class="BotoesFarmacia">  ',
'</div>'))
,p_plug_display_condition_type=>'NEVER'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(516130376293186738)
,p_plug_name=>'Busca de Medicamentos'
,p_region_name=>'RegionFiltros'
,p_region_template_options=>'#DEFAULT#:t-Region--textContent:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>40
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(220662227501373431)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(462989486358360330)
,p_button_name=>'BTN_PESQUISAR'
,p_button_static_id=>'btnPesquisar'
,p_button_action=>'DEFINED_BY_DA'
,p_button_template_options=>'#DEFAULT#:t-Button--mobileHideLabel:t-Button--iconLeft:t-Button--gapTop'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'Pesquisar'
,p_button_position=>'BELOW_BOX'
,p_button_alignment=>'RIGHT'
,p_warn_on_unsaved_changes=>null
,p_icon_css_classes=>'fa-search'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(220682451654399924)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(516130376293186738)
,p_button_name=>'BTN_PESQUISAR'
,p_button_static_id=>'btnPesquisar'
,p_button_action=>'DEFINED_BY_DA'
,p_button_template_options=>'#DEFAULT#:t-Button--mobileHideLabel:t-Button--iconLeft:t-Button--gapTop'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'Pesquisar'
,p_button_position=>'BELOW_BOX'
,p_button_alignment=>'RIGHT'
,p_warn_on_unsaved_changes=>null
,p_icon_css_classes=>'fa-search'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(220661363412373429)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(462989486358360330)
,p_button_name=>'BTN_VOLTAR_HOME'
,p_button_static_id=>'btnVoltarHome'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--mobileHideLabel:t-Button--primary:t-Button--iconLeft:t-Button--hoverIconPush:t-Button--gapRight:t-Button--gapTop'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'Voltar'
,p_button_position=>'BELOW_BOX'
,p_button_alignment=>'LEFT'
,p_button_redirect_url=>'f?p=&APP_ID.:13:&SESSION.::&DEBUG.:13::'
,p_icon_css_classes=>'fa-arrow-left'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(220681724878399921)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(516130376293186738)
,p_button_name=>'BTN_VOLTAR'
,p_button_static_id=>'btnVoltarHome'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--mobileHideLabel:t-Button--primary:t-Button--iconLeft:t-Button--hoverIconPush:t-Button--gapRight:t-Button--gapTop'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'Voltar'
,p_button_position=>'BELOW_BOX'
,p_button_alignment=>'LEFT'
,p_button_redirect_url=>'f?p=&APP_ID.:13:&SESSION.::&DEBUG.:13::'
,p_icon_css_classes=>'fa-arrow-left'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(220661818004373430)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(462989486358360330)
,p_button_name=>'BTN_LIMPAR_PESQUISA'
,p_button_static_id=>'btnLimparPesquisa'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--mobileHideLabel:t-Button--iconLeft:t-Button--gapTop'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'Limpar Pesquisa'
,p_button_position=>'BELOW_BOX'
,p_button_alignment=>'LEFT'
,p_icon_css_classes=>'fa-trash-o'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(220682097736399924)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(516130376293186738)
,p_button_name=>'BTN_LIMPAR_PESQUISA'
,p_button_static_id=>'btnLimparPesquisa'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--mobileHideLabel:t-Button--iconLeft:t-Button--gapTop'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'Limpar Pesquisa'
,p_button_position=>'BELOW_BOX'
,p_button_alignment=>'LEFT'
,p_icon_css_classes=>'fa-trash-o'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(409785186817240322)
,p_branch_name=>'MEDICAMENTOS'
,p_branch_action=>'f?p=&APP_ID.:18:&SESSION.::&DEBUG.:18::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'BEFORE_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>10
,p_branch_condition_type=>'REQUEST_IN_CONDITION'
,p_branch_condition=>'MEDICAMENTOS'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(409786111976240331)
,p_branch_name=>'FARMACIAS'
,p_branch_action=>'f?p=&APP_ID.:19:&SESSION.::&DEBUG.:19::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'BEFORE_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>20
,p_branch_condition_type=>'REQUEST_IN_CONDITION'
,p_branch_condition=>'FARMACIAS'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(220662616245373434)
,p_name=>'P13_ESTADO'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(462989486358360330)
,p_use_cache_before_default=>'NO'
,p_prompt=>'Estado'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_named_lov=>'LOV_ESTADO'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT DISTINCT NOME_UF,',
'       SIGLA_UF',
'  FROM RMS_IBGE_UF',
'ORDER BY SIGLA_UF'))
,p_lov_display_null=>'YES'
,p_lov_null_text=>'- Selecione o Estado -'
,p_cHeight=>1
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_icon_css_classes=>'fa-search'
,p_item_template_options=>'#DEFAULT#:t-Form-fieldContainer--large'
,p_lov_display_extra=>'YES'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(220662935594373436)
,p_name=>'P13_CIDADE'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(462989486358360330)
,p_use_cache_before_default=>'NO'
,p_prompt=>'Cidade'
,p_display_as=>'NATIVE_POPUP_LOV'
,p_named_lov=>'LOV_EPHARMA_CIDADE'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select NOME DISPLAY,',
'       NOME RETURN',
'  from #APEX$SOURCE_DATA#',
'ORDER BY NOME'))
,p_lov_display_null=>'YES'
,p_lov_cascade_parent_items=>'P13_ESTADO'
,p_ajax_optimize_refresh=>'Y'
,p_cSize=>30
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_template_options=>'#DEFAULT#:t-Form-fieldContainer--large'
,p_lov_display_extra=>'YES'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'case_sensitive', 'N',
  'display_as', 'POPUP',
  'fetch_on_search', 'N',
  'initial_fetch', 'FIRST_ROWSET',
  'manual_entry', 'N',
  'match_type', 'CONTAINS',
  'min_chars', '0')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(220663351914373437)
,p_name=>'P13_BAIRRO'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(462989486358360330)
,p_use_cache_before_default=>'NO'
,p_prompt=>'Bairro'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_named_lov=>'LOV_EPHARMA_BAIRRO'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select NOME DISPLAY,',
'       NOME RETURN',
'  from #APEX$SOURCE_DATA#',
'ORDER BY NOME'))
,p_lov_display_null=>'YES'
,p_lov_null_text=>'- Selecione o Bairro -'
,p_lov_cascade_parent_items=>'P13_ESTADO,P13_CIDADE'
,p_ajax_optimize_refresh=>'Y'
,p_cHeight=>1
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_icon_css_classes=>'fa-search'
,p_item_template_options=>'#DEFAULT#:t-Form-fieldContainer--large'
,p_lov_display_extra=>'YES'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(220674668701379542)
,p_name=>'P13_TIPO_DE_BUSCA'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(272843651898090119)
,p_prompt=>'Tipo de Busca'
,p_placeholder=>'- Selecione -'
,p_display_as=>'NATIVE_POPUP_LOV'
,p_lov=>unistr('STATIC:Buscar por Farm\00E1cias;1,Buscar por Medicamentos;2')
,p_lov_display_null=>'YES'
,p_lov_null_text=>'- Selecione -'
,p_cSize=>30
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'case_sensitive', 'N',
  'display_as', 'POPUP',
  'fetch_on_search', 'N',
  'initial_fetch', 'FIRST_ROWSET',
  'manual_entry', 'N',
  'match_type', 'CONTAINS',
  'min_chars', '0')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(220682833191399927)
,p_name=>'P13_ID_BENEFICIARIO'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(516130376293186738)
,p_source=>'21173854002'
,p_source_type=>'STATIC'
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(220683268567399929)
,p_name=>'P13_ID_PLANO'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(516130376293186738)
,p_item_default=>'60201'
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(220683642256399930)
,p_name=>'P13_NOME_MEDICAMNETO'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(516130376293186738)
,p_prompt=>unistr('Buscar por Laborat\00F3rio , Princ\00EDpio Ativo ou Medicamentos')
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_begin_on_new_line=>'N'
,p_colspan=>6
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_icon_css_classes=>'fa-search'
,p_item_template_options=>'#DEFAULT#:t-Form-fieldContainer--large'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'Y',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(220684032009399930)
,p_name=>'P13_RETORNA'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(516130376293186738)
,p_use_cache_before_default=>'NO'
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp.component_end;
end;
/
