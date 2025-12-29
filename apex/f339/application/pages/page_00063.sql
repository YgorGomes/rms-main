prompt --application/pages/page_00063
begin
--   Manifest
--     PAGE: 00063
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
 p_id=>63
,p_name=>'BKP_PAG_19'
,p_alias=>'BKP-PAG-19'
,p_step_title=>'BKP_PAG_19'
,p_allow_duplicate_submissions=>'N'
,p_warn_on_unsaved_changes=>'N'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>wwv_flow_imp.id(403879592100264662)
,p_page_template_options=>'#DEFAULT#'
,p_page_comment=>wwv_flow_string.join(wwv_flow_t_varchar2(
'.a-IRR *, .a-IRR-sortWidget * {',
'    color: #333333;',
'}',
'',
'.a-IRR {',
'    border-radius: 8px;',
'    border-color: rgba(0, 0, 0, 0.1);',
'    background-color: #ffffff;',
'}',
'',
'#RegionFarmacias_heading{',
'    color: #ce1d1d;',
'    font-size: 22px;',
'    font-weight: 600;',
'    margin-bottom: -15px;',
'    margin-left: 5px;',
'}',
'',
'#RegionFiltros_heading{',
'    color: #ce1d1d;',
'    font-size: 22px;',
'    font-weight: 600;',
'    margin-bottom: -15px;',
'    margin-left: 5px;',
'}',
'',
'.t-Form--large .t-Form-fieldContainer--floatingLabel .apex-item-select, .t-Form--large .t-Form-fieldContainer--floatingLabel .apex-item-text, .t-Form-fieldContainer--floatingLabel.t-Form-fieldContainer--large .apex-item-select, .t-Form-fieldContainer'
||'--floatingLabel.t-Form-fieldContainer--large .apex-item-text {',
'    font-size: 14px;',
'    background-color: #f2f2f2;',
'    border-radius: 8px;',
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
'}'))
,p_page_component_map=>'18'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(284020623553195293)
,p_plug_name=>'Escolha a busca'
,p_region_template_options=>'#DEFAULT#:t-Region--stacked:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>11
,p_include_in_reg_disp_sel_yn=>'Y'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(474166121089463463)
,p_plug_name=>unistr('Busca de farm\00E1cias')
,p_region_name=>'RegionFiltros'
,p_parent_plug_id=>wwv_flow_imp.id(284020623553195293)
,p_icon_css_classes=>'fa-search'
,p_region_template_options=>'#DEFAULT#:t-Region--textContent:t-Region--scrollBody:margin-top-lg'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>10
,p_plug_display_point=>'SUB_REGIONS'
,p_plug_display_condition_type=>'FUNCTION_BODY'
,p_plug_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'IF :P63_TIPO_DE_BUSCA = 1 THEN',
' RETURN TRUE;',
'END IF;'))
,p_plug_display_when_cond2=>'PLSQL'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(474640367711670460)
,p_plug_name=>unistr('Farm\00E1cias encontradas')
,p_region_name=>'RegionFarmacias'
,p_parent_plug_id=>wwv_flow_imp.id(284020623553195293)
,p_region_template_options=>'#DEFAULT#:t-Region--textContent:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>20
,p_plug_display_point=>'SUB_REGIONS'
,p_location=>'WEB_SOURCE'
,p_web_src_module_id=>wwv_flow_imp.id(410252045095417404)
,p_query_type=>'SQL'
,p_plug_source_type=>'NATIVE_IR'
,p_plug_display_condition_type=>'ITEM_IS_NOT_NULL'
,p_plug_display_when_condition=>'P63_ESTADO'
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
 p_id=>wwv_flow_imp.id(474640464293670460)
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
,p_internal_uid=>307183235689417036
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(231851748964476632)
,p_db_column_name=>'UF'
,p_display_order=>1
,p_column_identifier=>'A'
,p_column_label=>'UF'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(231852221272476633)
,p_db_column_name=>'CEP'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'CEP'
,p_column_type=>'NUMBER'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(231852627572476633)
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
 p_id=>wwv_flow_imp.id(231853005774476634)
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
 p_id=>wwv_flow_imp.id(231853366588476634)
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
 p_id=>wwv_flow_imp.id(231853793954476634)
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
 p_id=>wwv_flow_imp.id(231854219849476634)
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
 p_id=>wwv_flow_imp.id(231854566636476634)
,p_db_column_name=>'ENDERECO'
,p_display_order=>8
,p_column_identifier=>'H'
,p_column_label=>unistr('Endere\00E7o')
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(231854928920476635)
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
 p_id=>wwv_flow_imp.id(231855419254476635)
,p_db_column_name=>'TELEFONE'
,p_display_order=>10
,p_column_identifier=>'J'
,p_column_label=>'Telefone'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(231855748679476635)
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
 p_id=>wwv_flow_imp.id(231856211703476635)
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
 p_id=>wwv_flow_imp.id(231856619012476636)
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
 p_id=>wwv_flow_imp.id(231857014935476636)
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
 p_id=>wwv_flow_imp.id(474648516962670779)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'644001'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'CEP:LOJA:REDE:ENDERECO:COMPLEMENTO:BAIRRO:CIDADE:ESTADO:TELEFONE:'
);
wwv_flow_imp_shared.create_web_source_comp_param(
 p_id=>wwv_flow_imp.id(231849862679476631)
,p_page_id=>63
,p_web_src_param_id=>wwv_flow_imp.id(410254183989417407)
,p_page_plug_id=>wwv_flow_imp.id(474640367711670460)
,p_value_type=>'ITEM'
,p_value=>'P19_BAIRRO'
);
wwv_flow_imp_shared.create_web_source_comp_param(
 p_id=>wwv_flow_imp.id(231850343718476632)
,p_page_id=>63
,p_web_src_param_id=>wwv_flow_imp.id(410253767514417407)
,p_page_plug_id=>wwv_flow_imp.id(474640367711670460)
,p_value_type=>'ITEM'
,p_value=>'P19_CIDADE'
);
wwv_flow_imp_shared.create_web_source_comp_param(
 p_id=>wwv_flow_imp.id(231850879087476632)
,p_page_id=>63
,p_web_src_param_id=>wwv_flow_imp.id(410253032780417407)
,p_page_plug_id=>wwv_flow_imp.id(474640367711670460)
,p_value_type=>'STATIC'
,p_value=>'60201'
);
wwv_flow_imp_shared.create_web_source_comp_param(
 p_id=>wwv_flow_imp.id(231851348761476632)
,p_page_id=>63
,p_web_src_param_id=>wwv_flow_imp.id(410253383740417407)
,p_page_plug_id=>wwv_flow_imp.id(474640367711670460)
,p_value_type=>'ITEM'
,p_value=>'P19_ESTADO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(527286740651263380)
,p_plug_name=>'Busca de medicamentos'
,p_region_name=>'RegionFiltros'
,p_parent_plug_id=>wwv_flow_imp.id(284020623553195293)
,p_region_template_options=>'#DEFAULT#:t-Region--textContent:t-Region--scrollBody:margin-top-lg'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>30
,p_plug_display_point=>'SUB_REGIONS'
,p_plug_display_condition_type=>'FUNCTION_BODY'
,p_plug_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'IF :P63_TIPO_DE_BUSCA = 2 THEN',
' RETURN TRUE;',
'END IF;'))
,p_plug_display_when_cond2=>'PLSQL'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(527561039161103690)
,p_plug_name=>'Medicamentos encontrados'
,p_region_name=>'RegionMedicamentos'
,p_parent_plug_id=>wwv_flow_imp.id(284020623553195293)
,p_region_template_options=>'#DEFAULT#:t-Region--textContent:t-Region--scrollBody:margin-top-md'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>40
,p_plug_display_point=>'SUB_REGIONS'
,p_location=>'WEB_SOURCE'
,p_web_src_module_id=>wwv_flow_imp.id(409898577097018526)
,p_query_type=>'SQL'
,p_plug_source_type=>'NATIVE_IR'
,p_plug_display_condition_type=>'ITEM_IS_NOT_NULL'
,p_plug_display_when_condition=>'P63_NOME_MEDICAMENTO'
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
 p_id=>wwv_flow_imp.id(527561113759103690)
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
,p_internal_uid=>360103885154850266
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(231840881763476612)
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
 p_id=>wwv_flow_imp.id(231841253390476616)
,p_db_column_name=>'PMC'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Valor'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(231841710052476616)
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
 p_id=>wwv_flow_imp.id(231842128456476616)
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
 p_id=>wwv_flow_imp.id(231842486259476617)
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
 p_id=>wwv_flow_imp.id(231842881145476617)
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
 p_id=>wwv_flow_imp.id(231843302102476617)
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
 p_id=>wwv_flow_imp.id(231843652155476617)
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
 p_id=>wwv_flow_imp.id(527566407374104171)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'643868'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'PRINCIPIOATIVO:APRESENTACAO:DESCONTO:TIPO:LABORATORIO:'
);
wwv_flow_imp_shared.create_web_source_comp_param(
 p_id=>wwv_flow_imp.id(231839480675476603)
,p_page_id=>63
,p_web_src_param_id=>wwv_flow_imp.id(409899216452018534)
,p_page_plug_id=>wwv_flow_imp.id(527561039161103690)
,p_value_type=>'STATIC'
,p_value=>'WFZxCLMipX5a1CwqbywRr4ey4GQvOhDi7nLxc6Kw'
);
wwv_flow_imp_shared.create_web_source_comp_param(
 p_id=>wwv_flow_imp.id(231839995241476605)
,p_page_id=>63
,p_web_src_param_id=>wwv_flow_imp.id(409899969893018535)
,p_page_plug_id=>wwv_flow_imp.id(527561039161103690)
,p_value_type=>'SQL_QUERY'
,p_value=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT REPLACE(REPLACE(:APP_USER,''-''),''.'')',
'  FROM DUAL;'))
);
wwv_flow_imp_shared.create_web_source_comp_param(
 p_id=>wwv_flow_imp.id(231840488782476605)
,p_page_id=>63
,p_web_src_param_id=>wwv_flow_imp.id(410103423144802415)
,p_page_plug_id=>wwv_flow_imp.id(527561039161103690)
,p_value_type=>'ITEM'
,p_value=>'P19_NOME_MEDICAMENTO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(231844794314476624)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(527286740651263380)
,p_button_name=>'BTN_LIMPAR_PESQUISA_MEDICAMENTOS'
,p_button_static_id=>'btnLimparPesquisa'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--mobileHideLabel:t-Button--danger:t-Button--simple:t-Button--iconLeft:t-Button--gapRight:t-Button--gapTop'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'Limpar pesquisa'
,p_button_position=>'BELOW_BOX'
,p_button_alignment=>'RIGHT'
,p_icon_css_classes=>'fa-trash-o'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(231847459386476629)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(474166121089463463)
,p_button_name=>'BTN_LIMPAR_PESQUISA_FARMACIA'
,p_button_static_id=>'btnLimparPesquisa'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--mobileHideLabel:t-Button--danger:t-Button--simple:t-Button--iconLeft:t-Button--gapRight:t-Button--gapTop'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'Limpar pesquisa'
,p_button_position=>'BELOW_BOX'
,p_button_alignment=>'RIGHT'
,p_icon_css_classes=>'fa-trash-o'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(231845175702476626)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(527286740651263380)
,p_button_name=>'BTN_PESQUISAR_MEDICAMENTOS'
,p_button_action=>'DEFINED_BY_DA'
,p_button_template_options=>'#DEFAULT#:t-Button--mobileHideLabel:t-Button--danger:t-Button--iconLeft:t-Button--gapTop'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'Pesquisar'
,p_button_position=>'BELOW_BOX'
,p_button_alignment=>'RIGHT'
,p_warn_on_unsaved_changes=>null
,p_icon_css_classes=>'fa-search'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(231847923288476629)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(474166121089463463)
,p_button_name=>'BTN_PESQUISAR_FARMACIA'
,p_button_action=>'DEFINED_BY_DA'
,p_button_template_options=>'#DEFAULT#:t-Button--mobileHideLabel:t-Button--danger:t-Button--iconLeft:t-Button--gapTop'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'Pesquisar'
,p_button_position=>'BELOW_BOX'
,p_button_alignment=>'RIGHT'
,p_warn_on_unsaved_changes=>null
,p_icon_css_classes=>'fa-search'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(231838319460476587)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(284020623553195293)
,p_button_name=>'BTN_VOLTAR_HOME'
,p_button_static_id=>'btnVoltarHome'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--mobileHideLabel:t-Button--danger:t-Button--simple:t-Button--iconLeft:t-Button--hoverIconPush:t-Button--gapRight:t-Button--gapTop'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'Voltar'
,p_button_position=>'BOTTOM'
,p_button_alignment=>'LEFT'
,p_button_redirect_url=>'f?p=&APP_ID.:6:&SESSION.::&DEBUG.:6::'
,p_icon_css_classes=>'fa-arrow-left'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(231862503266476662)
,p_branch_name=>'BTN_PESQUISAR_FARMACIA'
,p_branch_action=>'f?p=&APP_ID.:63:&SESSION.::&DEBUG.:63:P63_ESTADO,P63_CIDADE,P63_BAIRRO,P63_TIPO_DE_BUSCA:&P63_ESTADO.,&P63_CIDADE.,&P63_BAIRRO.,&P63_TIPO_DE_BUSCA.&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>10
,p_branch_condition_type=>'REQUEST_IN_CONDITION'
,p_branch_condition=>'REFRESH_FARMACIA'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(231862038082476662)
,p_branch_name=>'BTN_PESQUISAR_MEDICAMENTOS'
,p_branch_action=>'f?p=&APP_ID.:63:&SESSION.::&DEBUG.:63:P63_NOME_MEDICAMENTO,P63_TIPO_DE_BUSCA:&P63_NOME_MEDICAMENTO.,&P63_TIPO_DE_BUSCA.&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>20
,p_branch_condition_type=>'REQUEST_IN_CONDITION'
,p_branch_condition=>'REFRESH_MEDICAMENTOS'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(231861636601476658)
,p_branch_name=>'BTN_SUBMIT'
,p_branch_action=>'f?p=&APP_ID.:63:&SESSION.::&DEBUG.:63:P63_TIPO_DE_BUSCA:&P63_TIPO_DE_BUSCA.&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>30
,p_branch_condition_type=>'REQUEST_IN_CONDITION'
,p_branch_condition=>'SUBMIT'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(231838685994476592)
,p_name=>'P63_TIPO_DE_BUSCA'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(284020623553195293)
,p_prompt=>'Selecione a busca'
,p_display_as=>'NATIVE_RADIOGROUP'
,p_lov=>unistr('STATIC:Buscar por farm\00E1cias;1,Buscar por medicamentos;2')
,p_colspan=>6
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_template_options=>'#DEFAULT#:t-Form-fieldContainer--xlarge'
,p_lov_display_extra=>'NO'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_of_columns', '2',
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(231845609121476626)
,p_name=>'P63_ID_BENEFICIARIO'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(527286740651263380)
,p_source=>'21173854002'
,p_source_type=>'STATIC'
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(231846024611476627)
,p_name=>'P63_ID_PLANO'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(527286740651263380)
,p_item_default=>'60201'
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(231846409632476627)
,p_name=>'P63_NOME_MEDICAMENTO'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(527286740651263380)
,p_prompt=>'Buscar pelo medicamento'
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
,p_item_comment=>unistr('por Laborat\00F3rio , Princ\00EDpio Ativo ou')
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(231846755986476628)
,p_name=>'P63_RETORNA'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(527286740651263380)
,p_use_cache_before_default=>'NO'
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(231848260496476630)
,p_name=>'P63_ESTADO'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(474166121089463463)
,p_use_cache_before_default=>'NO'
,p_prompt=>'Estado'
,p_placeholder=>'- Selecione o Estado -'
,p_display_as=>'NATIVE_POPUP_LOV'
,p_named_lov=>'LOV_ESTADO'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT DISTINCT NOME_UF,',
'       SIGLA_UF',
'  FROM RMS_IBGE_UF',
'ORDER BY SIGLA_UF'))
,p_lov_display_null=>'YES'
,p_lov_null_text=>'- Selecione o Estado -'
,p_cSize=>30
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_icon_css_classes=>'fa-search'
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
 p_id=>wwv_flow_imp.id(231848723231476630)
,p_name=>'P63_CIDADE'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(474166121089463463)
,p_use_cache_before_default=>'NO'
,p_prompt=>'Cidade'
,p_placeholder=>'- Selecione a Cidade -'
,p_display_as=>'NATIVE_POPUP_LOV'
,p_named_lov=>'LOV_EPHARMA_CIDADE'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select NOME DISPLAY,',
'       NOME RETURN',
'  from #APEX$SOURCE_DATA#',
'ORDER BY NOME'))
,p_lov_display_null=>'YES'
,p_lov_null_text=>'- Selecione a Cidade -'
,p_lov_cascade_parent_items=>'P63_ESTADO'
,p_ajax_items_to_submit=>'P63_ESTADO'
,p_ajax_optimize_refresh=>'Y'
,p_cSize=>30
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_icon_css_classes=>'fa-search'
,p_item_template_options=>'#DEFAULT#:t-Form-fieldContainer--large'
,p_lov_display_extra=>'YES'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'case_sensitive', 'N',
  'display_as', 'POPUP',
  'fetch_on_search', 'Y',
  'initial_fetch', 'FIRST_ROWSET',
  'manual_entry', 'N',
  'match_type', 'CONTAINS',
  'min_chars', '0')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(231849107556476630)
,p_name=>'P63_BAIRRO'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(474166121089463463)
,p_use_cache_before_default=>'NO'
,p_prompt=>'Bairro'
,p_placeholder=>'- Selecione o Bairro -'
,p_display_as=>'NATIVE_POPUP_LOV'
,p_named_lov=>'LOV_EPHARMA_BAIRRO'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select NOME DISPLAY,',
'       NOME RETURN',
'  from #APEX$SOURCE_DATA#',
'ORDER BY NOME'))
,p_lov_display_null=>'YES'
,p_lov_null_text=>'- Selecione o Bairro -'
,p_lov_cascade_parent_items=>'P63_ESTADO,P63_CIDADE'
,p_ajax_optimize_refresh=>'Y'
,p_cSize=>30
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_icon_css_classes=>'fa-search'
,p_item_template_options=>'#DEFAULT#:t-Form-fieldContainer--large'
,p_lov_display_extra=>'YES'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'case_sensitive', 'N',
  'display_as', 'POPUP',
  'fetch_on_search', 'Y',
  'initial_fetch', 'FIRST_ROWSET',
  'manual_entry', 'N',
  'match_type', 'CONTAINS',
  'min_chars', '0')).to_clob
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(231858177051476651)
,p_validation_name=>'VLD_ESTADO'
,p_validation_sequence=>10
,p_validation=>'P63_ESTADO'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>'Favor preencher o Estado.'
,p_always_execute=>'Y'
,p_validation_condition=>'REFRESH_FARMACIA'
,p_validation_condition_type=>'REQUEST_EQUALS_CONDITION'
,p_associated_item=>wwv_flow_imp.id(231848260496476630)
,p_error_display_location=>'INLINE_WITH_FIELD'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(231858567420476651)
,p_validation_name=>'VLD_CIDADE'
,p_validation_sequence=>20
,p_validation=>'P63_CIDADE'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>'Favor preencher a Cidade.'
,p_always_execute=>'Y'
,p_validation_condition=>'REFRESH_FARMACIA'
,p_validation_condition_type=>'REQUEST_EQUALS_CONDITION'
,p_associated_item=>wwv_flow_imp.id(231848723231476630)
,p_error_display_location=>'INLINE_WITH_FIELD'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(231857850206476651)
,p_validation_name=>'VLD_NOME_MEDICAMENTO'
,p_validation_sequence=>30
,p_validation=>'P63_NOME_MEDICAMENTO'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>'Favor preencher o Campo.'
,p_always_execute=>'Y'
,p_validation_condition=>'REFRESH_MEDICAMENTOS'
,p_validation_condition_type=>'REQUEST_EQUALS_CONDITION'
,p_associated_item=>wwv_flow_imp.id(231846409632476627)
,p_error_display_location=>'INLINE_WITH_FIELD'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(231858879115476652)
,p_name=>'AD_PESQUISAR_FARMACIA'
,p_event_sequence=>20
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_imp.id(231847923288476629)
,p_bind_type=>'live'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'click'
,p_display_when_type=>'VAL_OF_ITEM_IN_COND_EQ_COND2'
,p_display_when_cond=>'P63_TIPO_DE_BUSCA'
,p_display_when_cond2=>'1'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(231859335564476655)
,p_event_id=>wwv_flow_imp.id(231858879115476652)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_SUBMIT_PAGE'
,p_attribute_01=>'REFRESH_FARMACIA'
,p_attribute_02=>'Y'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(231860646034476656)
,p_name=>'AD_TIPO_DE_BUSCA'
,p_event_sequence=>40
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P63_TIPO_DE_BUSCA'
,p_bind_type=>'live'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(231861170476476657)
,p_event_id=>wwv_flow_imp.id(231860646034476656)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_SUBMIT_PAGE'
,p_attribute_01=>'SUBMIT'
,p_attribute_02=>'Y'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(231859767576476656)
,p_name=>'AD_PESQUISAR_MEDICAMENTO'
,p_event_sequence=>50
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_imp.id(231845175702476626)
,p_bind_type=>'live'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'click'
,p_display_when_type=>'VAL_OF_ITEM_IN_COND_EQ_COND2'
,p_display_when_cond=>'P63_TIPO_DE_BUSCA'
,p_display_when_cond2=>'2'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(231860315056476656)
,p_event_id=>wwv_flow_imp.id(231859767576476656)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_SUBMIT_PAGE'
,p_attribute_01=>'REFRESH_MEDICAMENTOS'
,p_attribute_02=>'Y'
);
wwv_flow_imp.component_end;
end;
/
