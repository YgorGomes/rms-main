prompt --application/pages/page_00036
begin
--   Manifest
--     PAGE: 00036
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
 p_id=>36
,p_name=>'RMS-PRESCRICAO PROTOCOLO'
,p_alias=>'BBR-PRESCRICAO-PROTOCOLO'
,p_page_mode=>'MODAL'
,p_step_title=>unistr('Prescri\00E7\00F5es')
,p_autocomplete_on_off=>'OFF'
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'.nodatafound {',
'    display: block;',
'    padding: 12px;',
'    font-size: 14px;',
'    margin-left: 100px;',
'}',
'',
'#report_table_regionPrescricao{',
'   width: 300px;',
'   margin-left: 100px;',
'}'))
,p_step_template=>wwv_flow_imp.id(401043125721715713)
,p_page_template_options=>'#DEFAULT#'
,p_page_component_map=>'03'
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(370009729605340335)
,p_name=>'Report 1'
,p_region_name=>'regionPrescricao'
,p_template=>wwv_flow_imp.id(401075721993715737)
,p_display_sequence=>10
,p_region_template_options=>'#DEFAULT#:t-Region--removeHeader:t-Region--noUI:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-Report--altRowsDefault:t-Report--rowHighlight'
,p_display_column=>5
,p_source_type=>'NATIVE_SQL_REPORT'
,p_location=>'WEB_SOURCE'
,p_web_src_module_id=>wwv_flow_imp.id(370008195986327313)
,p_query_type=>'SQL'
,p_ajax_enabled=>'Y'
,p_lazy_loading=>false
,p_query_row_template=>wwv_flow_imp.id(401104597576715756)
,p_query_num_rows=>15
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_no_data_found=>unistr('N\00E3o existe Prescri\00E7\00E3o para este Agendamento.')
,p_query_num_rows_type=>'NEXT_PREVIOUS_LINKS'
,p_query_row_count_max=>500
,p_pagination_display_position=>'BOTTOM_RIGHT'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_prn_format=>'PDF'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(370010039291340343)
,p_query_column_id=>1
,p_column_alias=>'URLPRESCRICAO'
,p_column_display_sequence=>1
,p_column_heading=>'Clique para Visualizar'
,p_column_link=>'javascript:var x=window.open(''#URLPRESCRICAO#'',''_blank'');'
,p_column_linktext=>'<span class="fa fa-download"></span>'
,p_column_alignment=>'CENTER'
,p_default_sort_column_sequence=>1
,p_derived_column=>'N'
,p_include_in_export=>'N'
);
wwv_flow_imp_shared.create_web_source_comp_param(
 p_id=>wwv_flow_imp.id(370011751319340353)
,p_page_id=>36
,p_web_src_param_id=>wwv_flow_imp.id(370008742295327333)
,p_page_plug_id=>wwv_flow_imp.id(370009729605340335)
,p_value_type=>'ITEM'
,p_value=>'P36_ID_CONSULTA'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(369711216434142543)
,p_name=>'P36_ID_CONSULTA'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(370009729605340335)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp.component_end;
end;
/
