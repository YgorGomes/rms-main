prompt --application/pages/page_00083
begin
--   Manifest
--     PAGE: 00083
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
 p_id=>83
,p_name=>unistr('Assist\00EAncia Fitness')
,p_alias=>unistr('ASSIST\00CANCIA-FITNESS')
,p_page_mode=>'MODAL'
,p_step_title=>unistr('Assist\00EAncia Fitness')
,p_autocomplete_on_off=>'OFF'
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'.t-Region--noUI>.t-Region-bodyWrap>.t-Region-body {',
'    text-align: -webkit-center;',
'}'))
,p_step_template=>wwv_flow_imp.id(401043125721715713)
,p_page_template_options=>'#DEFAULT#'
,p_dialog_height=>'650'
,p_dialog_width=>'785'
,p_page_component_map=>'10'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(155896162931904600)
,p_plug_name=>'IMG'
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--removeHeader:t-Region--noUI:t-Region--scrollBody:margin-left-md:margin-right-sm'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>40
,p_include_in_reg_disp_sel_yn=>'Y'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'if :GLOBAL_ID_CLIENTE_CONTRATO in (100577963,100577957) then',
'  htp.p(''<a href="tel:08000001765"><img src="https://imagens-portais.s3.us-east-1.amazonaws.com/portal-rms/assistencia-fitness-mobile.jpg" style="height: 53rem;"> </a>'');',
'else',
'  htp.p(''<a href="tel:08006661009"><img src="https://imagens-portais.s3.us-east-1.amazonaws.com/portal-rms/assistencia-fitness-mobile.jpg" style="height: 53rem;"> </a>'');',
'end if;'))
,p_plug_source_type=>'NATIVE_PLSQL'
,p_plug_comment=>'Em atendimento ao chamado 16083 foi colocada de forma fixa para os contratos listados.'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(382459286902606748)
,p_plug_name=>'IMG'
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--removeHeader:t-Region--noUI:t-Region--scrollBody:margin-left-md:margin-right-sm'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>30
,p_include_in_reg_disp_sel_yn=>'Y'
,p_location=>null
,p_plug_source=>'<a href="tel:08006661009"><img src="&P0_LINK_IMG.banner-assist-fitness.png" style="height: 53rem;"> </a>'
,p_plug_display_condition_type=>'NEVER'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp.component_end;
end;
/
