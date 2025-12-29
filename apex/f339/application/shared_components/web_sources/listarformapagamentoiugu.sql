prompt --application/shared_components/web_sources/listarformapagamentoiugu
begin
--   Manifest
--     WEB SOURCE: listarFormaPagamentoIUGU
--   Manifest End
wwv_flow_imp.component_begin (
 p_version_yyyy_mm_dd=>'2024.11.30'
,p_release=>'24.2.11'
,p_default_workspace_id=>14422258495952708
,p_default_application_id=>339
,p_default_id_offset=>119132433203042183
,p_default_owner=>'RMSOWN'
);
wwv_flow_imp_shared.create_web_source_module(
 p_id=>wwv_flow_imp.id(243373320700161551)
,p_name=>'listarFormaPagamentoIUGU'
,p_static_id=>'listarFormaPagamentoIUGU'
,p_web_source_type=>'NATIVE_HTTP'
,p_data_profile_id=>wwv_flow_imp.id(243372230298161545)
,p_remote_server_id=>wwv_flow_imp.id(69311739507377402)
,p_url_path_prefix=>'apidev/formas-pagamento'
,p_pass_ecid=>true
,p_version_scn=>1
);
wwv_flow_imp_shared.create_web_source_param(
 p_id=>wwv_flow_imp.id(243376440945174845)
,p_web_src_module_id=>wwv_flow_imp.id(243373320700161551)
,p_name=>'x-api-key'
,p_param_type=>'HEADER'
,p_data_type=>'VARCHAR2'
,p_is_required=>false
,p_value=>'v1oDnBW7Ei1kiCytiIbh456R2W97ufF58MLXyosi'
);
wwv_flow_imp_shared.create_web_source_param(
 p_id=>wwv_flow_imp.id(243379008800208676)
,p_web_src_module_id=>wwv_flow_imp.id(243373320700161551)
,p_name=>'idBeneficiarioIugu'
,p_param_type=>'HEADER'
,p_data_type=>'VARCHAR2'
,p_is_required=>false
);
wwv_flow_imp_shared.create_web_source_operation(
 p_id=>wwv_flow_imp.id(243373521457161555)
,p_web_src_module_id=>wwv_flow_imp.id(243373320700161551)
,p_operation=>'GET'
,p_database_operation=>'FETCH_COLLECTION'
,p_url_pattern=>'.'
,p_force_error_for_http_404=>false
,p_allow_fetch_all_rows=>false
);
wwv_flow_imp.component_end;
end;
/
