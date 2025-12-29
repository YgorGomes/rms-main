prompt --application/shared_components/web_sources/adesaoiugu
begin
--   Manifest
--     WEB SOURCE: adesaoIUGU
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
 p_id=>wwv_flow_imp.id(254531879341789464)
,p_name=>'adesaoIUGU'
,p_static_id=>'adesaoIUGU'
,p_web_source_type=>'NATIVE_HTTP'
,p_data_profile_id=>wwv_flow_imp.id(254531356179789461)
,p_remote_server_id=>wwv_flow_imp.id(69311739507377402)
,p_url_path_prefix=>'/apidev/beneficiario'
,p_pass_ecid=>true
,p_version_scn=>1
);
wwv_flow_imp_shared.create_web_source_param(
 p_id=>wwv_flow_imp.id(254534998662789468)
,p_web_src_module_id=>wwv_flow_imp.id(254531879341789464)
,p_name=>'x-api-key'
,p_param_type=>'HEADER'
,p_data_type=>'VARCHAR2'
,p_is_required=>false
);
wwv_flow_imp_shared.create_web_source_operation(
 p_id=>wwv_flow_imp.id(254532118089789465)
,p_web_src_module_id=>wwv_flow_imp.id(254531879341789464)
,p_operation=>'POST'
,p_database_operation=>'FETCH_COLLECTION'
,p_url_pattern=>'.'
,p_request_body_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'{',
'  "email": "#email#",',
'  "nome":  "#nome#",',
'  "notas": "#notas#",',
'  "cpf":   "#cpf#"',
'}'))
,p_force_error_for_http_404=>false
,p_allow_fetch_all_rows=>false
);
wwv_flow_imp_shared.create_web_source_param(
 p_id=>wwv_flow_imp.id(254532509146789466)
,p_web_src_module_id=>wwv_flow_imp.id(254531879341789464)
,p_web_src_operation_id=>wwv_flow_imp.id(254532118089789465)
,p_name=>'email'
,p_param_type=>'BODY'
,p_data_type=>'VARCHAR2'
,p_is_required=>false
);
wwv_flow_imp_shared.create_web_source_param(
 p_id=>wwv_flow_imp.id(254532987971789467)
,p_web_src_module_id=>wwv_flow_imp.id(254531879341789464)
,p_web_src_operation_id=>wwv_flow_imp.id(254532118089789465)
,p_name=>'nome'
,p_param_type=>'BODY'
,p_data_type=>'VARCHAR2'
,p_is_required=>false
);
wwv_flow_imp_shared.create_web_source_param(
 p_id=>wwv_flow_imp.id(254533506312789467)
,p_web_src_module_id=>wwv_flow_imp.id(254531879341789464)
,p_web_src_operation_id=>wwv_flow_imp.id(254532118089789465)
,p_name=>'RESPONSE'
,p_param_type=>'BODY'
,p_is_required=>false
,p_direction=>'OUT'
);
wwv_flow_imp_shared.create_web_source_param(
 p_id=>wwv_flow_imp.id(254533987871789468)
,p_web_src_module_id=>wwv_flow_imp.id(254531879341789464)
,p_web_src_operation_id=>wwv_flow_imp.id(254532118089789465)
,p_name=>'cpf'
,p_param_type=>'BODY'
,p_data_type=>'VARCHAR2'
,p_is_required=>false
);
wwv_flow_imp_shared.create_web_source_param(
 p_id=>wwv_flow_imp.id(254534542048789468)
,p_web_src_module_id=>wwv_flow_imp.id(254531879341789464)
,p_web_src_operation_id=>wwv_flow_imp.id(254532118089789465)
,p_name=>'notas'
,p_param_type=>'BODY'
,p_data_type=>'VARCHAR2'
,p_is_required=>false
);
wwv_flow_imp.component_end;
end;
/
