prompt --application/pages/page_00018
begin
--   Manifest
--     PAGE: 00018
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
 p_id=>18
,p_name=>'RMS-MEDICAMENTOS-EPHARMA'
,p_step_title=>'Consulta de Medicamentos'
,p_autocomplete_on_off=>'OFF'
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'.t-Form--large .t-Form-fieldContainer--floatingLabel .apex-item-select, .t-Form--large .t-Form-fieldContainer--floatingLabel .apex-item-text, .t-Form-fieldContainer--floatingLabel.t-Form-fieldContainer--large .apex-item-select, .t-Form-fieldContainer'
||'--floatingLabel.t-Form-fieldContainer--large .apex-item-text {',
'    font-size: 14px;',
'    background-color: #f2f2f2;',
'    border-radius: 8px;',
'}',
'',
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
'#RegionMedicamentos_heading{',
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
'#RegionFiltros_heading{',
'    color: #ce1d1d;',
'    font-size: 22px;',
'    font-weight: 600;',
'    margin-bottom: -15px;',
'    margin-left: 5px;',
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
,p_step_template=>wwv_flow_imp.id(403879592100264662)
,p_page_template_options=>'#DEFAULT#'
,p_page_component_map=>'18'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(409785323923240323)
,p_plug_name=>'Busca de Medicamentos'
,p_region_name=>'RegionFiltros'
,p_region_template_options=>'#DEFAULT#:t-Region--textContent:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>20
,p_include_in_reg_disp_sel_yn=>'Y'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(410056451227079752)
,p_plug_name=>'Medicamentos Encontrados'
,p_region_name=>'RegionMedicamentos'
,p_region_template_options=>'#DEFAULT#:t-Region--textContent:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>30
,p_location=>'WEB_SOURCE'
,p_web_src_module_id=>wwv_flow_imp.id(409898577097018526)
,p_query_type=>'SQL'
,p_plug_source_type=>'NATIVE_IR'
,p_plug_display_condition_type=>'VAL_OF_ITEM_IN_COND_EQ_COND2'
,p_plug_display_when_condition=>'P18_RETORNA'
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
 p_id=>wwv_flow_imp.id(410056525825079752)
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
,p_internal_uid=>20538973150764842
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(410056864593079758)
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
 p_id=>wwv_flow_imp.id(410057319505079761)
,p_db_column_name=>'PMC'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Valor'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(410057700341079762)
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
 p_id=>wwv_flow_imp.id(410058072597079762)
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
 p_id=>wwv_flow_imp.id(410058524059079762)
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
 p_id=>wwv_flow_imp.id(410058931891079763)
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
 p_id=>wwv_flow_imp.id(410059341218079763)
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
 p_id=>wwv_flow_imp.id(410059661827079763)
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
 p_id=>wwv_flow_imp.id(410061819440080233)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'205443'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'LABORATORIO:TIPO:PRINCIPIOATIVO:APRESENTACAO:DESCONTO:'
);
wwv_flow_imp_shared.create_web_source_comp_param(
 p_id=>wwv_flow_imp.id(410060240232079765)
,p_page_id=>18
,p_web_src_param_id=>wwv_flow_imp.id(409899216452018534)
,p_page_plug_id=>wwv_flow_imp.id(410056451227079752)
,p_value_type=>'STATIC'
,p_value=>'WFZxCLMipX5a1CwqbywRr4ey4GQvOhDi7nLxc6Kw'
);
wwv_flow_imp_shared.create_web_source_comp_param(
 p_id=>wwv_flow_imp.id(410061241648079766)
,p_page_id=>18
,p_web_src_param_id=>wwv_flow_imp.id(409899969893018535)
,p_page_plug_id=>wwv_flow_imp.id(410056451227079752)
,p_value_type=>'SQL_QUERY'
,p_value=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT REPLACE(REPLACE(:APP_USER,''-''),''.'')',
'  FROM DUAL;'))
);
wwv_flow_imp_shared.create_web_source_comp_param(
 p_id=>wwv_flow_imp.id(410103672715802423)
,p_page_id=>18
,p_web_src_param_id=>wwv_flow_imp.id(410103423144802415)
,p_page_plug_id=>wwv_flow_imp.id(410056451227079752)
,p_value_type=>'ITEM'
,p_value=>'P18_NOME_MEDICAMNETO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(410698246738259733)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(409785323923240323)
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
 p_id=>wwv_flow_imp.id(410698294278259734)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(409785323923240323)
,p_button_name=>'BTN_VOLTAR'
,p_button_static_id=>'btnVoltarHome'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--mobileHideLabel:t-Button--primary:t-Button--iconLeft:t-Button--hoverIconPush:t-Button--gapRight:t-Button--gapTop'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'Voltar'
,p_button_position=>'BELOW_BOX'
,p_button_alignment=>'LEFT'
,p_button_redirect_url=>'f?p=&APP_ID.:13:&SESSION.::&DEBUG.:18::'
,p_icon_css_classes=>'fa-arrow-left'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(410698361421259735)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(409785323923240323)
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
 p_id=>wwv_flow_imp.id(409784963431240320)
,p_branch_name=>'BTN_REFRESH'
,p_branch_action=>'f?p=&APP_ID.:18:&SESSION.::&DEBUG.:18:P18_ID_PLANO,P18_ID_BENEFICIARIO:&P18_ID_PLANO.,&P18_ID_BENEFICIARIO.'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_when_button_id=>wwv_flow_imp.id(410698361421259735)
,p_branch_sequence=>10
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(390652109159290618)
,p_branch_name=>'BTN_PESQUISAR'
,p_branch_action=>'f?p=&APP_ID.:18:&SESSION.::&DEBUG.:18:P18_NOME_MEDICAMNETO,P18_RETORNA:&P18_NOME_MEDICAMNETO.,1&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>20
,p_branch_condition_type=>'REQUEST_IN_CONDITION'
,p_branch_condition=>'BTN_PESQUISAR'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(390652467245290621)
,p_name=>'P18_RETORNA'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(409785323923240323)
,p_use_cache_before_default=>'NO'
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(406262056949426831)
,p_name=>'P18_NOME_MEDICAMNETO'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(409785323923240323)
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
 p_id=>wwv_flow_imp.id(409784641662240316)
,p_name=>'P18_ID_BENEFICIARIO'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(409785323923240323)
,p_source=>'21173854002'
,p_source_type=>'STATIC'
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(409784695858240317)
,p_name=>'P18_ID_PLANO'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(409785323923240323)
,p_item_default=>'60201'
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(406263268001426843)
,p_validation_name=>'P18_UF'
,p_validation_sequence=>10
,p_validation=>'P18_UF'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>unistr('Obrigat\00F3rio preencher o Estado!')
,p_validation_condition_type=>'NEVER'
,p_when_button_pressed=>wwv_flow_imp.id(410698246738259733)
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(409784774015240318)
,p_name=>'AD_FILTROS'
,p_event_sequence=>10
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P18_UF'
,p_bind_type=>'live'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
,p_display_when_type=>'NEVER'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(409785522298240325)
,p_event_id=>wwv_flow_imp.id(409784774015240318)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_SUBMIT_PAGE'
,p_attribute_01=>'REFRESH'
,p_attribute_02=>'Y'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(390652233224290619)
,p_name=>'AD_BTN_PESQUISAR'
,p_event_sequence=>20
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_imp.id(410698246738259733)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'click'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(390652340522290620)
,p_event_id=>wwv_flow_imp.id(390652233224290619)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_SUBMIT_PAGE'
,p_attribute_01=>'BTN_PESQUISAR'
,p_attribute_02=>'Y'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(409785380942240324)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'TESTE'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
' RAISE_APPLICATION_ERROR(-20001,:P18_UF);',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_type=>'NEVER'
,p_internal_uid=>290652947739198141
);
wwv_flow_imp.component_end;
end;
/
