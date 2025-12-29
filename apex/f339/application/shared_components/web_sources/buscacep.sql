prompt --application/shared_components/web_sources/buscacep
begin
--   Manifest
--     WEB SOURCE: buscaCEP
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
 p_id=>wwv_flow_imp.id(367960017480767766)
,p_name=>'buscaCEP'
,p_static_id=>'buscaCEP'
,p_web_source_type=>'NATIVE_HTTP'
,p_data_profile_id=>wwv_flow_imp.id(367958895717767763)
,p_remote_server_id=>wwv_flow_imp.id(41315211016279350)
,p_url_path_prefix=>'/apiprod/cep'
,p_pass_ecid=>true
,p_version_scn=>1
);
wwv_flow_imp_shared.create_web_source_param(
 p_id=>wwv_flow_imp.id(367960602433767768)
,p_web_src_module_id=>wwv_flow_imp.id(367960017480767766)
,p_name=>'x-api-key'
,p_param_type=>'HEADER'
,p_data_type=>'VARCHAR2'
,p_is_required=>false
,p_value=>'V12anUF5rZ1DxIHdKaoDi78ibsrYrrgrFC4Jsmqb'
);
wwv_flow_imp_shared.create_web_source_param(
 p_id=>wwv_flow_imp.id(367961257947776795)
,p_web_src_module_id=>wwv_flow_imp.id(367960017480767766)
,p_name=>'cep'
,p_param_type=>'QUERY_STRING'
,p_data_type=>'VARCHAR2'
,p_is_required=>false
,p_value=>'11070331'
);
wwv_flow_imp_shared.create_web_source_operation(
 p_id=>wwv_flow_imp.id(367960190374767766)
,p_web_src_module_id=>wwv_flow_imp.id(367960017480767766)
,p_operation=>'GET'
,p_database_operation=>'FETCH_COLLECTION'
,p_url_pattern=>'.'
,p_force_error_for_http_404=>false
);
wwv_flow_imp.component_end;
end;
/
