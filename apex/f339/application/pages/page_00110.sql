prompt --application/pages/page_00110
begin
--   Manifest
--     PAGE: 00110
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
 p_id=>110
,p_name=>'PORTAL-BENEF-RMS-AJUDA'
,p_alias=>'PORTAL-BENEF-RMS-AJUDA'
,p_step_title=>'PORTAL-BENEF-RMS-AJUDA'
,p_autocomplete_on_off=>'OFF'
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'.t-Region-title {',
'    color: #000000!important;',
'}',
'',
'#t_Header, .t-Footer{',
'    display: none;',
'}',
'',
'.t-Body-main{',
'    margin-top: 0px!important;   ',
'}',
'',
'/*Fundo em Cinza*/',
'.t-Region-bodyWrap {',
'    background-color: #f2f2f2!important;',
'}',
'',
'/*Fundo do Collapse em branco*/',
'.t-Region--hideShow.is-expanded>.t-Region-bodyWrap {',
'    display: block;',
'    height: auto;',
'    background-color: #0000!important;',
'}',
'',
'/*Title da region da collapse*/',
'.t-Region--hideShow>.t-Region-header .t-Region-headerItems--title {',
'    padding-left: .8rem;',
'    color: #333333!important;',
'    font-size: 15px;',
'    font-weight: 600;',
'}',
'',
'#RegionAjuda_heading{',
'    font-size: 25px;',
'    font-weight: 600;',
'    margin-bottom: 10px;',
'    color: #CF1D1D;',
'}',
'',
'.t-Region-title a-Collapsible-heading{',
'    color: #333333!important;',
'}',
'',
'#customers th {',
'    background-color: #ffffff!important;',
'    color: #212121!important;',
'}',
'',
'',
'',
'.card-title {',
'    color: #CF1D1D;',
'    text-transform: uppercase;',
'    font-size: 20px;',
'    font-weight: bold;',
'}',
'.card-subtitle {',
'    color: #000000;',
'    font-size: 16px;',
'    text-transform: uppercase;',
'    font-weight: bold;',
'}',
'',
'.card-body {',
'    color: #282828;',
'    font-size: 14px;',
'    background: #e7e7e7;',
'    font-style: italic;',
'}',
'',
'.card-hr {',
'    border: 0;',
'    height: 2px;',
'    background-color: #c7c7c7;',
'}',
''))
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_comment=>wwv_flow_string.join(wwv_flow_t_varchar2(
'#btnVoltar{',
'     width: 160px;',
'}'))
,p_page_component_map=>'22'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(449605898415250210)
,p_plug_name=>'Busca'
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--removeHeader:t-Region--noBorder:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>40
,p_location=>null
,p_ai_enabled=>false
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(561677910656194137)
,p_plug_name=>'Search Results'
,p_parent_plug_id=>wwv_flow_imp.id(449605898415250210)
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(401048498139715723)
,p_plug_display_sequence=>20
,p_plug_new_grid_row=>false
,p_plug_display_point=>'SUB_REGIONS'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT TOPI.*, TOIT.ID TOPICO_ITEM, TOIT.DESCRICAO_TOPICO_ITEM, TIDE.DESCRICAO_TOPICO_DETALHE ',
'  FROM RMS_TOPICO TOPI',
'       ,RMS_TOPICO_ITEM TOIT',
'       ,RMS_TOPICO_ITEM_DETALHE TIDE',
' WHERE TOIT.ID_TOPICO            = TOPI.ID',
'   AND TIDE.ID_TOPICO_ITEM       = TOIT.ID',
'   AND TOPI.ID_CLIENTE           = :GLOBAL_ID_CLIENTE ',
'   AND  TOPI.ID_CLIENTE_CONTRATO = :GLOBAL_ID_CLIENTE_CONTRATO',
'   AND TOPI.STATUS               = ''A''',
'   AND (TOPI.ID_CONTRATO_PLANO   = :GLOBAL_ID_CONTRATO_PLANO OR TOPI.ID_CONTRATO_PLANO IS NULL)',
'ORDER BY TOPI.ORDEM'))
,p_lazy_loading=>false
,p_plug_source_type=>'NATIVE_CARDS'
,p_plug_query_num_rows_type=>'SCROLL'
,p_show_total_row_count=>false
,p_ai_enabled=>false
);
wwv_flow_imp_page.create_card(
 p_id=>wwv_flow_imp.id(230366432314685714)
,p_region_id=>wwv_flow_imp.id(561677910656194137)
,p_layout_type=>'ROW'
,p_title_adv_formatting=>true
,p_title_html_expr=>'<p class="card-title">&DESCRICAO_TOPICO.</p>'
,p_sub_title_adv_formatting=>false
,p_body_adv_formatting=>true
,p_body_html_expr=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p class="card-subtitle">&DESCRICAO_TOPICO_ITEM.</p>',
'<hr class="card-hr">',
'<p class="card-body">&DESCRICAO_TOPICO_DETALHE.</p>',
''))
,p_second_body_adv_formatting=>false
,p_media_adv_formatting=>false
,p_pk1_column_name=>'ID'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(561678001353194137)
,p_plug_name=>'Search'
,p_parent_plug_id=>wwv_flow_imp.id(449605898415250210)
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--hideHeader:t-Region--scrollBody:t-Form--large'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>10
,p_plug_grid_column_span=>4
,p_plug_display_point=>'SUB_REGIONS'
,p_location=>null
,p_plug_source_type=>'NATIVE_FACETED_SEARCH'
,p_filtered_region_id=>wwv_flow_imp.id(561677910656194137)
,p_ai_enabled=>false
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'batch_facet_search', 'N',
  'compact_numbers_threshold', '10000',
  'current_facets_selector', '#active_facets',
  'display_chart_for_top_n_values', '10',
  'show_charts', 'Y',
  'show_current_facets', 'E',
  'show_total_row_count', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(561680734452194149)
,p_plug_name=>'Button Bar'
,p_region_template_options=>'#DEFAULT#:t-ButtonRegion--noPadding:t-ButtonRegion--noUI'
,p_plug_template=>wwv_flow_imp.id(401049327609715723)
,p_plug_display_sequence=>30
,p_location=>null
,p_plug_source=>'<div id="active_facets"></div>'
,p_plug_query_num_rows=>15
,p_plug_display_condition_type=>'NEVER'
,p_ai_enabled=>false
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(230365221833685712)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(561680734452194149)
,p_button_name=>'RESET'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--noUI:t-Button--iconLeft'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'Reset'
,p_button_position=>'NEXT'
,p_button_redirect_url=>'f?p=&APP_ID.:110:&APP_SESSION.::&DEBUG.:RR,105::'
,p_icon_css_classes=>'fa-undo'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(561684434054194159)
,p_name=>'P110_SEARCH'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(561678001353194137)
,p_prompt=>'Search'
,p_source=>'DESCRICAO_TOPICO,USUARIO_INCLUSAO,USUARIO_ALTERACAO,DESCRICAO_TOPICO_ITEM,DESCRICAO_TOPICO_DETALHE'
,p_source_type=>'FACET_COLUMN'
,p_display_as=>'NATIVE_SEARCH'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'collapsed_search_field', 'N',
  'input_field', 'FACET',
  'search_type', 'ROW')).to_clob
,p_fc_collapsible=>false
,p_fc_initial_collapsed=>false
,p_fc_show_chart=>false
,p_ai_enabled=>false
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(561684803139194162)
,p_name=>'P110_DESCRICAO_TOPICO'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(561678001353194137)
,p_prompt=>unistr('Descri\00E7\00E3o T\00F3pico')
,p_source=>'DESCRICAO_TOPICO'
,p_source_type=>'FACET_COLUMN'
,p_display_as=>'NATIVE_CHECKBOX'
,p_lov_sort_direction=>'ASC'
,p_fc_show_label=>true
,p_fc_collapsible=>false
,p_fc_compute_counts=>true
,p_fc_show_counts=>true
,p_fc_zero_count_entries=>'H'
,p_fc_show_more_count=>7
,p_fc_filter_values=>false
,p_fc_sort_by_top_counts=>true
,p_fc_show_selected_first=>false
,p_fc_show_chart=>true
,p_fc_initial_chart=>false
,p_fc_actions_filter=>true
,p_fc_display_as=>'INLINE'
,p_ai_enabled=>false
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(561686450433194164)
,p_name=>'P110_DESCRICAO_TOPICO_ITEM'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(561678001353194137)
,p_prompt=>'Descricao Topico Item'
,p_source=>'DESCRICAO_TOPICO_ITEM'
,p_source_type=>'FACET_COLUMN'
,p_display_as=>'NATIVE_CHECKBOX'
,p_lov_sort_direction=>'ASC'
,p_display_when_type=>'NEVER'
,p_fc_show_label=>true
,p_fc_collapsible=>false
,p_fc_compute_counts=>true
,p_fc_show_counts=>true
,p_fc_zero_count_entries=>'H'
,p_fc_show_more_count=>7
,p_fc_filter_values=>false
,p_fc_sort_by_top_counts=>true
,p_fc_show_selected_first=>false
,p_fc_show_chart=>true
,p_fc_initial_chart=>false
,p_fc_actions_filter=>true
,p_fc_display_as=>'INLINE'
,p_ai_enabled=>false
);
wwv_flow_imp.component_end;
end;
/
