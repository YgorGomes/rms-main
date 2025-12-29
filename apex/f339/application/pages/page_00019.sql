prompt --application/pages/page_00019
begin
--   Manifest
--     PAGE: 00019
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
 p_id=>19
,p_name=>'RMS-FARMACIA'
,p_alias=>'PNB-FARMACIA'
,p_step_title=>unistr('Farm\00E1cias e Medicamentos')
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
 p_id=>wwv_flow_imp.id(219640127807972156)
,p_plug_name=>unistr('Descontos em medicamentos e farm\00E1cias')
,p_region_template_options=>'#DEFAULT#:t-Region--stacked:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>11
,p_include_in_reg_disp_sel_yn=>'Y'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(409785625344240326)
,p_plug_name=>unistr('Busca de farm\00E1cias')
,p_region_name=>'RegionFiltros'
,p_parent_plug_id=>wwv_flow_imp.id(219640127807972156)
,p_icon_css_classes=>'fa-search'
,p_region_template_options=>'#DEFAULT#:t-Region--textContent:t-Region--scrollBody:margin-top-lg'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>10
,p_plug_display_point=>'SUB_REGIONS'
,p_plug_display_condition_type=>'FUNCTION_BODY'
,p_plug_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'IF :P19_TIPO_DE_BUSCA = 1 THEN',
' RETURN TRUE;',
'END IF;'))
,p_plug_display_when_cond2=>'PLSQL'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(539214209159693605)
,p_plug_name=>unistr('Farm\00E1cias encontradas')
,p_region_name=>'RegionFarmacias'
,p_parent_plug_id=>wwv_flow_imp.id(409785625344240326)
,p_region_template_options=>'#DEFAULT#:t-Region--removeHeader:t-Region--textContent:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>10
,p_plug_display_point=>'SUB_REGIONS'
,p_location=>'WEB_SOURCE'
,p_web_src_module_id=>wwv_flow_imp.id(410252045095417404)
,p_query_type=>'SQL'
,p_plug_source_type=>'NATIVE_IR'
,p_plug_display_condition_type=>'FUNCTION_BODY'
,p_plug_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'IF :P19_TIPO_DE_BUSCA = 1 AND :P19_ESTADO IS NOT NULL',
'THEN',
'  RETURN TRUE;',
'END IF;'))
,p_plug_display_when_cond2=>'PLSQL'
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
 p_id=>wwv_flow_imp.id(539214305741693605)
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
,p_internal_uid=>371757077137440181
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(232033426184276571)
,p_db_column_name=>'UF'
,p_display_order=>1
,p_column_identifier=>'A'
,p_column_label=>'UF'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(232033813221276571)
,p_db_column_name=>'CEP'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'CEP'
,p_column_type=>'NUMBER'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(232034169263276572)
,p_db_column_name=>'LOJA'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Loja'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(232034593841276572)
,p_db_column_name=>'REDE'
,p_display_order=>4
,p_column_identifier=>'D'
,p_column_label=>'Rede'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(232034999769276572)
,p_db_column_name=>'BAIRRO'
,p_display_order=>5
,p_column_identifier=>'E'
,p_column_label=>'Bairro'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(232035403683276573)
,p_db_column_name=>'CIDADE'
,p_display_order=>6
,p_column_identifier=>'F'
,p_column_label=>'Cidade'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(232035757558276573)
,p_db_column_name=>'ESTADO'
,p_display_order=>7
,p_column_identifier=>'G'
,p_column_label=>'Estado'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(232036206440276573)
,p_db_column_name=>'ENDERECO'
,p_display_order=>8
,p_column_identifier=>'H'
,p_column_label=>unistr('Endere\00E7o')
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(232036535819276574)
,p_db_column_name=>'LATITUDE'
,p_display_order=>9
,p_column_identifier=>'I'
,p_column_label=>'Latitude'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(232036988400276574)
,p_db_column_name=>'TELEFONE'
,p_display_order=>10
,p_column_identifier=>'J'
,p_column_label=>'Telefone'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(232037334291276574)
,p_db_column_name=>'DISTANCIA'
,p_display_order=>11
,p_column_identifier=>'K'
,p_column_label=>'Distancia'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(232037766204276574)
,p_db_column_name=>'LONGITUDE'
,p_display_order=>12
,p_column_identifier=>'L'
,p_column_label=>'Longitude'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(232038179781276575)
,p_db_column_name=>'COMPLEMENTO'
,p_display_order=>13
,p_column_identifier=>'M'
,p_column_label=>'Complemento'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(232038594771276575)
,p_db_column_name=>'TIPOATENDIMENTO'
,p_display_order=>14
,p_column_identifier=>'N'
,p_column_label=>'Tipoatendimento'
,p_column_type=>'NUMBER'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(539222358410693924)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'645817'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'CEP:LOJA:REDE:ENDERECO:COMPLEMENTO:BAIRRO:CIDADE:ESTADO:TELEFONE:'
);
wwv_flow_imp_shared.create_web_source_comp_param(
 p_id=>wwv_flow_imp.id(232031431757276570)
,p_page_id=>19
,p_web_src_param_id=>wwv_flow_imp.id(410254183989417407)
,p_page_plug_id=>wwv_flow_imp.id(539214209159693605)
,p_value_type=>'ITEM'
,p_value=>'P19_BAIRRO'
);
wwv_flow_imp_shared.create_web_source_comp_param(
 p_id=>wwv_flow_imp.id(232031970973276570)
,p_page_id=>19
,p_web_src_param_id=>wwv_flow_imp.id(410253767514417407)
,p_page_plug_id=>wwv_flow_imp.id(539214209159693605)
,p_value_type=>'ITEM'
,p_value=>'P19_CIDADE'
);
wwv_flow_imp_shared.create_web_source_comp_param(
 p_id=>wwv_flow_imp.id(232032470616276571)
,p_page_id=>19
,p_web_src_param_id=>wwv_flow_imp.id(410253032780417407)
,p_page_plug_id=>wwv_flow_imp.id(539214209159693605)
,p_value_type=>'STATIC'
,p_value=>'60201'
);
wwv_flow_imp_shared.create_web_source_comp_param(
 p_id=>wwv_flow_imp.id(232033027631276571)
,p_page_id=>19
,p_web_src_param_id=>wwv_flow_imp.id(410253383740417407)
,p_page_plug_id=>wwv_flow_imp.id(539214209159693605)
,p_value_type=>'ITEM'
,p_value=>'P19_ESTADO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(462906244906040243)
,p_plug_name=>'Busca de medicamentos'
,p_region_name=>'RegionFiltros'
,p_parent_plug_id=>wwv_flow_imp.id(219640127807972156)
,p_region_template_options=>'#DEFAULT#:t-Region--textContent:t-Region--scrollBody:margin-top-lg'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>30
,p_plug_display_point=>'SUB_REGIONS'
,p_plug_display_condition_type=>'FUNCTION_BODY'
,p_plug_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'IF :P19_TIPO_DE_BUSCA = 2 THEN',
' RETURN TRUE;',
'END IF;'))
,p_plug_display_when_cond2=>'PLSQL'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(463180543415880553)
,p_plug_name=>'Medicamentos encontrados'
,p_region_name=>'RegionMedicamentos'
,p_parent_plug_id=>wwv_flow_imp.id(219640127807972156)
,p_region_template_options=>'#DEFAULT#:t-Region--removeHeader:t-Region--textContent:t-Region--scrollBody:margin-top-md'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>40
,p_plug_display_point=>'SUB_REGIONS'
,p_location=>'WEB_SOURCE'
,p_web_src_module_id=>wwv_flow_imp.id(409898577097018526)
,p_query_type=>'SQL'
,p_plug_source_type=>'NATIVE_IR'
,p_plug_display_condition_type=>'FUNCTION_BODY'
,p_plug_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'IF :P19_TIPO_DE_BUSCA = 2 AND :P19_NOME_MEDICAMENTO IS NOT NULL',
'THEN',
'  RETURN TRUE;',
'END IF;'))
,p_plug_display_when_cond2=>'PLSQL'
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
 p_id=>wwv_flow_imp.id(463180618013880553)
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
,p_internal_uid=>295723389409627129
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(220583032058054227)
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
 p_id=>wwv_flow_imp.id(220583430973054228)
,p_db_column_name=>'PMC'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Valor'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(220583910477054228)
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
 p_id=>wwv_flow_imp.id(220584244724054228)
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
 p_id=>wwv_flow_imp.id(220584686605054228)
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
 p_id=>wwv_flow_imp.id(220585030768054229)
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
 p_id=>wwv_flow_imp.id(220585496125054229)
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
 p_id=>wwv_flow_imp.id(220585844912054229)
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
 p_id=>wwv_flow_imp.id(463185911628881034)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'531290'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'PRINCIPIOATIVO:APRESENTACAO:DESCONTO:TIPO:LABORATORIO:'
);
wwv_flow_imp_shared.create_web_source_comp_param(
 p_id=>wwv_flow_imp.id(220581644529054226)
,p_page_id=>19
,p_web_src_param_id=>wwv_flow_imp.id(409899216452018534)
,p_page_plug_id=>wwv_flow_imp.id(463180543415880553)
,p_value_type=>'STATIC'
,p_value=>'WFZxCLMipX5a1CwqbywRr4ey4GQvOhDi7nLxc6Kw'
);
wwv_flow_imp_shared.create_web_source_comp_param(
 p_id=>wwv_flow_imp.id(220582142124054226)
,p_page_id=>19
,p_web_src_param_id=>wwv_flow_imp.id(409899969893018535)
,p_page_plug_id=>wwv_flow_imp.id(463180543415880553)
,p_value_type=>'SQL_QUERY'
,p_value=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT REPLACE(REPLACE(:APP_USER,''-''),''.'')',
'  FROM DUAL;'))
);
wwv_flow_imp_shared.create_web_source_comp_param(
 p_id=>wwv_flow_imp.id(220582631582054226)
,p_page_id=>19
,p_web_src_param_id=>wwv_flow_imp.id(410103423144802415)
,p_page_plug_id=>wwv_flow_imp.id(463180543415880553)
,p_value_type=>'ITEM'
,p_value=>'P19_NOME_MEDICAMENTO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(231562690807477028)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(219640127807972156)
,p_button_name=>'farmacia'
,p_button_action=>'DEFINED_BY_DA'
,p_button_template_options=>'#DEFAULT#:t-Button--large:t-Button--danger:t-Button--simple:t-Button--iconRight:t-Button--stretch:t-Button--gapTop:t-Button--gapBottom'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>unistr('Buscar por farm\00E1cias')
,p_button_alignment=>'RIGHT'
,p_warn_on_unsaved_changes=>null
,p_icon_css_classes=>'fa-hospital-o'
,p_grid_new_row=>'Y'
,p_grid_column_span=>6
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(231562762983477029)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(219640127807972156)
,p_button_name=>'medicamento'
,p_button_action=>'DEFINED_BY_DA'
,p_button_template_options=>'#DEFAULT#:t-Button--large:t-Button--danger:t-Button--simple:t-Button--iconRight:t-Button--stretch:t-Button--gapTop:t-Button--gapBottom'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'Buscar por medicamentos'
,p_button_alignment=>'RIGHT'
,p_warn_on_unsaved_changes=>null
,p_icon_css_classes=>'fa-medkit'
,p_grid_new_row=>'N'
,p_grid_new_column=>'Y'
,p_grid_column_span=>6
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(220578912572053346)
,p_button_sequence=>50
,p_button_plug_id=>wwv_flow_imp.id(462906244906040243)
,p_button_name=>'BTN_LIMPAR_PESQUISA_MEDICAMENTOS'
,p_button_static_id=>'btnLimparPesquisa'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--large:t-Button--danger:t-Button--simple:t-Button--stretch:t-Button--gapTop:t-Button--gapBottom'
,p_button_template_id=>wwv_flow_imp.id(401137767114715783)
,p_button_image_alt=>'Limpar pesquisa'
,p_button_alignment=>'RIGHT'
,p_icon_css_classes=>'fa-trash-o'
,p_grid_new_row=>'N'
,p_grid_new_column=>'Y'
,p_grid_column_span=>2
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(220579258029053346)
,p_button_sequence=>60
,p_button_plug_id=>wwv_flow_imp.id(462906244906040243)
,p_button_name=>'BTN_PESQUISAR_MEDICAMENTOS'
,p_button_action=>'DEFINED_BY_DA'
,p_button_template_options=>'#DEFAULT#:t-Button--large:t-Button--danger:t-Button--stretch:t-Button--gapTop:t-Button--gapBottom'
,p_button_template_id=>wwv_flow_imp.id(401137767114715783)
,p_button_image_alt=>'Pesquisar'
,p_button_alignment=>'RIGHT'
,p_warn_on_unsaved_changes=>null
,p_icon_css_classes=>'fa-search'
,p_grid_new_row=>'N'
,p_grid_new_column=>'Y'
,p_grid_column_span=>2
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(410698641118259737)
,p_button_sequence=>60
,p_button_plug_id=>wwv_flow_imp.id(409785625344240326)
,p_button_name=>'BTN_LIMPAR_PESQUISA_FARMACIA'
,p_button_static_id=>'btnLimparPesquisa'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--large:t-Button--danger:t-Button--simple:t-Button--stretch:t-Button--gapTop:t-Button--gapBottom'
,p_button_template_id=>wwv_flow_imp.id(401137767114715783)
,p_button_image_alt=>'Limpar pesquisa'
,p_button_alignment=>'RIGHT'
,p_grid_new_row=>'Y'
,p_grid_column_span=>2
,p_grid_column=>9
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(410356762691007133)
,p_button_sequence=>70
,p_button_plug_id=>wwv_flow_imp.id(409785625344240326)
,p_button_name=>'BTN_PESQUISAR_FARMACIA'
,p_button_action=>'DEFINED_BY_DA'
,p_button_template_options=>'#DEFAULT#:t-Button--large:t-Button--danger:t-Button--stretch:t-Button--gapTop:t-Button--gapBottom'
,p_button_template_id=>wwv_flow_imp.id(401137767114715783)
,p_button_image_alt=>'Pesquisar'
,p_button_alignment=>'RIGHT'
,p_warn_on_unsaved_changes=>null
,p_icon_css_classes=>'fa-search'
,p_grid_new_row=>'N'
,p_grid_new_column=>'Y'
,p_grid_column_span=>2
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(410698544988259736)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(219640127807972156)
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
 p_id=>wwv_flow_imp.id(409787244112240342)
,p_branch_name=>'BTN_PESQUISAR_FARMACIA'
,p_branch_action=>'f?p=&APP_ID.:19:&SESSION.::&DEBUG.:19:P19_ESTADO,P19_CIDADE,P19_BAIRRO,P19_TIPO_DE_BUSCA:&P19_ESTADO.,&P19_CIDADE.,&P19_BAIRRO.,&P19_TIPO_DE_BUSCA.&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>10
,p_branch_condition_type=>'REQUEST_IN_CONDITION'
,p_branch_condition=>'REFRESH_FARMACIA'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(220675729000384634)
,p_branch_name=>'BTN_PESQUISAR_MEDICAMENTOS'
,p_branch_action=>'f?p=&APP_ID.:19:&SESSION.::&DEBUG.:19:P19_NOME_MEDICAMENTO,P19_TIPO_DE_BUSCA:&P19_NOME_MEDICAMENTO.,&P19_TIPO_DE_BUSCA.&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>20
,p_branch_condition_type=>'REQUEST_IN_CONDITION'
,p_branch_condition=>'REFRESH_MEDICAMENTOS'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(220675683329384633)
,p_branch_name=>'BTN_SUBMIT'
,p_branch_action=>'f?p=&APP_ID.:19:&SESSION.::&DEBUG.:19:P19_TIPO_DE_BUSCA:&P19_TIPO_DE_BUSCA.&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>30
,p_branch_condition_type=>'REQUEST_IN_CONDITION'
,p_branch_condition=>'SUBMIT'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(219640156266972157)
,p_name=>'P19_TIPO_DE_BUSCA'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(219640127807972156)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(220579701713053346)
,p_name=>'P19_ID_BENEFICIARIO'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(462906244906040243)
,p_source=>'21173854002'
,p_source_type=>'STATIC'
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(220580117376053347)
,p_name=>'P19_ID_PLANO'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(462906244906040243)
,p_item_default=>'60201'
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(220580503679053347)
,p_name=>'P19_NOME_MEDICAMENTO'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(462906244906040243)
,p_prompt=>'Buscar pelo medicamento'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_colspan=>6
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_icon_css_classes=>'fa-search'
,p_item_template_options=>'#DEFAULT#'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'Y',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_item_comment=>unistr('por Laborat\00F3rio , Princ\00EDpio Ativo ou')
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(220580918977053348)
,p_name=>'P19_RETORNA'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(462906244906040243)
,p_use_cache_before_default=>'NO'
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(409785654750240327)
,p_name=>'P19_CIDADE'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(409785625344240326)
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
,p_lov_cascade_parent_items=>'P19_ESTADO'
,p_ajax_items_to_submit=>'P19_ESTADO'
,p_ajax_optimize_refresh=>'Y'
,p_cSize=>30
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_icon_css_classes=>'fa-search'
,p_item_template_options=>'#DEFAULT#'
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
 p_id=>wwv_flow_imp.id(409785786406240328)
,p_name=>'P19_BAIRRO'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(409785625344240326)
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
,p_lov_cascade_parent_items=>'P19_ESTADO,P19_CIDADE'
,p_ajax_optimize_refresh=>'Y'
,p_cSize=>30
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_icon_css_classes=>'fa-search'
,p_item_template_options=>'#DEFAULT#'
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
 p_id=>wwv_flow_imp.id(409786013237240330)
,p_name=>'P19_ESTADO'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(409785625344240326)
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
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(409787033388240340)
,p_validation_name=>'VLD_ESTADO'
,p_validation_sequence=>10
,p_validation=>'P19_ESTADO'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>'Favor preencher o Estado.'
,p_always_execute=>'Y'
,p_validation_condition=>'REFRESH_FARMACIA'
,p_validation_condition_type=>'REQUEST_EQUALS_CONDITION'
,p_associated_item=>wwv_flow_imp.id(409786013237240330)
,p_error_display_location=>'INLINE_WITH_FIELD'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(409787075415240341)
,p_validation_name=>'VLD_CIDADE'
,p_validation_sequence=>20
,p_validation=>'P19_CIDADE'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>'Favor preencher a Cidade.'
,p_always_execute=>'Y'
,p_validation_condition=>'REFRESH_FARMACIA'
,p_validation_condition_type=>'REQUEST_EQUALS_CONDITION'
,p_associated_item=>wwv_flow_imp.id(409785654750240327)
,p_error_display_location=>'INLINE_WITH_FIELD'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(220676915885384645)
,p_validation_name=>'VLD_NOME_MEDICAMENTO'
,p_validation_sequence=>30
,p_validation=>'P19_NOME_MEDICAMENTO'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>'Favor preencher o Campo.'
,p_always_execute=>'Y'
,p_validation_condition=>'REFRESH_MEDICAMENTOS'
,p_validation_condition_type=>'REQUEST_EQUALS_CONDITION'
,p_associated_item=>wwv_flow_imp.id(220580503679053347)
,p_error_display_location=>'INLINE_WITH_FIELD'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(410699746037259748)
,p_name=>'AD_PESQUISAR_FARMACIA'
,p_event_sequence=>20
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_imp.id(410356762691007133)
,p_bind_type=>'live'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'click'
,p_display_when_type=>'VAL_OF_ITEM_IN_COND_EQ_COND2'
,p_display_when_cond=>'P19_TIPO_DE_BUSCA'
,p_display_when_cond2=>'1'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(410699842781259749)
,p_event_id=>wwv_flow_imp.id(410699746037259748)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_SUBMIT_PAGE'
,p_attribute_01=>'REFRESH_FARMACIA'
,p_attribute_02=>'Y'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(220677266608384649)
,p_name=>'AD_PESQUISAR_MEDICAMENTO'
,p_event_sequence=>50
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_imp.id(220579258029053346)
,p_bind_type=>'live'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'click'
,p_display_when_type=>'VAL_OF_ITEM_IN_COND_EQ_COND2'
,p_display_when_cond=>'P19_TIPO_DE_BUSCA'
,p_display_when_cond2=>'2'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(220677411896384650)
,p_event_id=>wwv_flow_imp.id(220677266608384649)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_SUBMIT_PAGE'
,p_attribute_01=>'REFRESH_MEDICAMENTOS'
,p_attribute_02=>'Y'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(231562874927477030)
,p_name=>'AD_FARMACIA'
,p_event_sequence=>60
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_imp.id(231562690807477028)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'click'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(231563017903477031)
,p_event_id=>wwv_flow_imp.id(231562874927477030)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_SET_VALUE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P19_TIPO_DE_BUSCA'
,p_attribute_01=>'STATIC_ASSIGNMENT'
,p_attribute_02=>'1'
,p_attribute_09=>'N'
,p_wait_for_result=>'Y'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(231563756151477039)
,p_event_id=>wwv_flow_imp.id(231562874927477030)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_SET_VALUE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P19_NOME_MEDICAMENTO'
,p_attribute_01=>'STATIC_ASSIGNMENT'
,p_attribute_09=>'N'
,p_wait_for_result=>'Y'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(231563041299477032)
,p_event_id=>wwv_flow_imp.id(231562874927477030)
,p_event_result=>'TRUE'
,p_action_sequence=>30
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_SUBMIT_PAGE'
,p_attribute_02=>'Y'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(231563177295477033)
,p_name=>'AD_MEDICAMENTO'
,p_event_sequence=>70
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_imp.id(231562762983477029)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'click'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(231563294209477034)
,p_event_id=>wwv_flow_imp.id(231563177295477033)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_SET_VALUE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P19_TIPO_DE_BUSCA'
,p_attribute_01=>'STATIC_ASSIGNMENT'
,p_attribute_02=>'2'
,p_attribute_09=>'N'
,p_wait_for_result=>'Y'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(231563369041477035)
,p_event_id=>wwv_flow_imp.id(231563177295477033)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_SUBMIT_PAGE'
,p_attribute_02=>'Y'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(231563647862477038)
,p_event_id=>wwv_flow_imp.id(231563177295477033)
,p_event_result=>'TRUE'
,p_action_sequence=>30
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_SET_FOCUS'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P19_NOME_MEDICAMENTO'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(231565421049477055)
,p_name=>unistr('AD_ACAO_BOT\00D5ES_1')
,p_event_sequence=>80
,p_condition_element=>'P19_TIPO_DE_BUSCA'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'1'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'ready'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(231564929953477051)
,p_event_id=>wwv_flow_imp.id(231565421049477055)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_REMOVE_CLASS'
,p_affected_elements_type=>'BUTTON'
,p_affected_button_id=>wwv_flow_imp.id(231562690807477028)
,p_attribute_01=>'t-Button--simple'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(231565049402477052)
,p_event_id=>wwv_flow_imp.id(231565421049477055)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_REMOVE_CLASS'
,p_affected_elements_type=>'BUTTON'
,p_affected_button_id=>wwv_flow_imp.id(231562762983477029)
,p_attribute_01=>'t-Button--default'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(231565194353477053)
,p_event_id=>wwv_flow_imp.id(231565421049477055)
,p_event_result=>'TRUE'
,p_action_sequence=>30
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_ADD_CLASS'
,p_affected_elements_type=>'BUTTON'
,p_affected_button_id=>wwv_flow_imp.id(231562690807477028)
,p_attribute_01=>'t-Button--default'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(231565271434477054)
,p_event_id=>wwv_flow_imp.id(231565421049477055)
,p_event_result=>'TRUE'
,p_action_sequence=>40
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_ADD_CLASS'
,p_affected_elements_type=>'BUTTON'
,p_affected_button_id=>wwv_flow_imp.id(231562762983477029)
,p_attribute_01=>'t-Button--simple'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(231565540998477057)
,p_name=>unistr('AD_ACAO_BOT\00D5ES_2')
,p_event_sequence=>90
,p_condition_element=>'P19_TIPO_DE_BUSCA'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'2'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'ready'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(231565692654477058)
,p_event_id=>wwv_flow_imp.id(231565540998477057)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_ADD_CLASS'
,p_affected_elements_type=>'BUTTON'
,p_affected_button_id=>wwv_flow_imp.id(231562762983477029)
,p_attribute_01=>'t-Button--default'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(231565791371477059)
,p_event_id=>wwv_flow_imp.id(231565540998477057)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_REMOVE_CLASS'
,p_affected_elements_type=>'BUTTON'
,p_affected_button_id=>wwv_flow_imp.id(231562762983477029)
,p_attribute_01=>'t-Button--simple'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(231565905988477060)
,p_event_id=>wwv_flow_imp.id(231565540998477057)
,p_event_result=>'TRUE'
,p_action_sequence=>30
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_REMOVE_CLASS'
,p_affected_elements_type=>'BUTTON'
,p_affected_button_id=>wwv_flow_imp.id(231562690807477028)
,p_attribute_01=>'t-Button--default'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(231565989887477061)
,p_event_id=>wwv_flow_imp.id(231565540998477057)
,p_event_result=>'TRUE'
,p_action_sequence=>40
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_ADD_CLASS'
,p_affected_elements_type=>'BUTTON'
,p_affected_button_id=>wwv_flow_imp.id(231562690807477028)
,p_attribute_01=>'t-Button--simple'
);
wwv_flow_imp.component_end;
end;
/
