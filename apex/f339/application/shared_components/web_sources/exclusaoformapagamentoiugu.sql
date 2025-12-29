prompt --application/shared_components/web_sources/exclusaoformapagamentoiugu
begin
--   Manifest
--     WEB SOURCE: exclusaoFormaPagamentoIUGU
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
 p_id=>wwv_flow_imp.id(244162718550624802)
,p_name=>'exclusaoFormaPagamentoIUGU'
,p_static_id=>'exclusaoFormaPagamentoIUGU'
,p_web_source_type=>'NATIVE_HTTP'
,p_data_profile_id=>wwv_flow_imp.id(244162166193624788)
,p_remote_server_id=>wwv_flow_imp.id(69311739507377402)
,p_url_path_prefix=>'apidev/formas-pagamento'
,p_pass_ecid=>true
,p_version_scn=>1
);
wwv_flow_imp_shared.create_web_source_param(
 p_id=>wwv_flow_imp.id(244163254221624808)
,p_web_src_module_id=>wwv_flow_imp.id(244162718550624802)
,p_name=>'x-api-key'
,p_param_type=>'HEADER'
,p_data_type=>'VARCHAR2'
,p_is_required=>false
);
wwv_flow_imp_shared.create_web_source_operation(
 p_id=>wwv_flow_imp.id(244162934235624806)
,p_web_src_module_id=>wwv_flow_imp.id(244162718550624802)
,p_operation=>'DELETE'
,p_database_operation=>'FETCH_COLLECTION'
,p_url_pattern=>'.'
,p_request_body_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'{',
' "idBeneficiarioIugu":     "#IDBENEFICIARIOIUGU#",',
' "idCartaoFormaPagamento": "#IDCARTAOFORMAPAGAMENTO#"',
'}'))
,p_force_error_for_http_404=>false
,p_allow_fetch_all_rows=>false
);
wwv_flow_imp_shared.create_web_source_param(
 p_id=>wwv_flow_imp.id(244164224896651014)
,p_web_src_module_id=>wwv_flow_imp.id(244162718550624802)
,p_web_src_operation_id=>wwv_flow_imp.id(244162934235624806)
,p_name=>'IDCARTAOFORMAPAGAMENTO'
,p_param_type=>'HEADER'
,p_data_type=>'VARCHAR2'
,p_is_required=>false
);
wwv_flow_imp_shared.create_web_source_param(
 p_id=>wwv_flow_imp.id(244164578794652987)
,p_web_src_module_id=>wwv_flow_imp.id(244162718550624802)
,p_web_src_operation_id=>wwv_flow_imp.id(244162934235624806)
,p_name=>'IDBENEFICIARIOIUGU'
,p_param_type=>'HEADER'
,p_data_type=>'VARCHAR2'
,p_is_required=>false
);
wwv_flow_imp_shared.create_web_source_param(
 p_id=>wwv_flow_imp.id(244166098470659790)
,p_web_src_module_id=>wwv_flow_imp.id(244162718550624802)
,p_web_src_operation_id=>wwv_flow_imp.id(244162934235624806)
,p_name=>'RESPONSE'
,p_param_type=>'BODY'
,p_is_required=>false
,p_direction=>'OUT'
);
wwv_flow_imp.component_end;
end;
/
