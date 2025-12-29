prompt --application/pages/page_00095
begin
--   Manifest
--     PAGE: 00095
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
 p_id=>95
,p_name=>'Subsidio em Medicamento'
,p_alias=>'SUBSIDIO-EM-MEDICAMENTO'
,p_page_mode=>'MODAL'
,p_step_title=>unistr('Subs\00EDdio de Medicamentos')
,p_autocomplete_on_off=>'OFF'
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'.t-Region--noUI>.t-Region-bodyWrap>.t-Region-body {',
'    text-align: -webkit-center;',
'}',
'',
't-Form-fieldContainer--radioButtonGroup .apex-item-group--rc input + label, .apex-button-group input + label, .t-Button:not(.t-Button--simple), .ui-button, .a-Button, .a-Button.a-Button--popupLOV, .a-IG-button.a-IG-button--controls {',
'    color: #404040;',
'}'))
,p_step_template=>wwv_flow_imp.id(251255879017003865)
,p_page_template_options=>'#DEFAULT#'
,p_page_component_map=>'11'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(830928380223303430)
,p_plug_name=>'IMG'
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--removeHeader js-removeLandmark:t-Region--noUI:t-Region--scrollBody:margin-left-md:margin-right-sm'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>20
,p_include_in_reg_disp_sel_yn=>'Y'
,p_location=>null
,p_plug_source=>'<a href="tel:&GLOBAL_TELEFONE_CENTRAL."><img src="https://imagens-portais.s3.us-east-1.amazonaws.com/portal-rms/subsidio-medicamento-mobile.png" style="height: 53rem;"> </a>'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_plug_comment=>'<a href="tel:&GLOBAL_TELEFONE_CENTRAL."><img src="https://imagens-portais.s3.amazonaws.com/portal-bp-familia/banner-assit-medicamentos.png" style="height: 53rem;"> </a>'
);
wwv_flow_imp.component_end;
end;
/
