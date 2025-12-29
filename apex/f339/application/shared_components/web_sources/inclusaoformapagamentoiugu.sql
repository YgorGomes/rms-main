prompt --application/shared_components/web_sources/inclusaoformapagamentoiugu
begin
--   Manifest
--     WEB SOURCE: inclusaoFormaPagamentoIUGU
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
 p_id=>wwv_flow_imp.id(243342369454584226)
,p_name=>'inclusaoFormaPagamentoIUGU'
,p_static_id=>'inclusaoFormaPagamentoIUGU'
,p_web_source_type=>'NATIVE_HTTP'
,p_data_profile_id=>wwv_flow_imp.id(243341669117584223)
,p_remote_server_id=>wwv_flow_imp.id(69311739507377402)
,p_url_path_prefix=>'apidev/formas-pagamento'
,p_pass_ecid=>true
,p_version_scn=>1
);
wwv_flow_imp_shared.create_web_source_param(
 p_id=>wwv_flow_imp.id(243345514464584233)
,p_web_src_module_id=>wwv_flow_imp.id(243342369454584226)
,p_name=>'x-api-key'
,p_param_type=>'HEADER'
,p_data_type=>'VARCHAR2'
,p_is_required=>false
);
wwv_flow_imp_shared.create_web_source_operation(
 p_id=>wwv_flow_imp.id(243342618123584229)
,p_web_src_module_id=>wwv_flow_imp.id(243342369454584226)
,p_operation=>'POST'
,p_database_operation=>'FETCH_COLLECTION'
,p_url_pattern=>'.'
,p_request_body_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'{',
'  "idBeneficiario":     #IDCLIENTEBENEFICIARIO#,',
'  "idBeneficiarioIugu": "#IDBENEFICIARIOIUGU#",',
'  "descricaoCartao":    "#DESCRICAOCARTAO#",',
'  "tokenCartao":        "#TOKENCARTAO#",',
'  "cartaoPadrao":       "#CARTAOPADRAO#"',
'}'))
,p_force_error_for_http_404=>false
,p_allow_fetch_all_rows=>false
);
wwv_flow_imp_shared.create_web_source_param(
 p_id=>wwv_flow_imp.id(243342959270584231)
,p_web_src_module_id=>wwv_flow_imp.id(243342369454584226)
,p_web_src_operation_id=>wwv_flow_imp.id(243342618123584229)
,p_name=>'IDBENEFICIARIOIUGU'
,p_param_type=>'BODY'
,p_data_type=>'VARCHAR2'
,p_is_required=>false
);
wwv_flow_imp_shared.create_web_source_param(
 p_id=>wwv_flow_imp.id(243343503622584232)
,p_web_src_module_id=>wwv_flow_imp.id(243342369454584226)
,p_web_src_operation_id=>wwv_flow_imp.id(243342618123584229)
,p_name=>'DESCRICAOCARTAO'
,p_param_type=>'BODY'
,p_data_type=>'VARCHAR2'
,p_is_required=>false
);
wwv_flow_imp_shared.create_web_source_param(
 p_id=>wwv_flow_imp.id(243343985180584232)
,p_web_src_module_id=>wwv_flow_imp.id(243342369454584226)
,p_web_src_operation_id=>wwv_flow_imp.id(243342618123584229)
,p_name=>'RESPONSE'
,p_param_type=>'BODY'
,p_is_required=>false
,p_direction=>'OUT'
);
wwv_flow_imp_shared.create_web_source_param(
 p_id=>wwv_flow_imp.id(243344505866584232)
,p_web_src_module_id=>wwv_flow_imp.id(243342369454584226)
,p_web_src_operation_id=>wwv_flow_imp.id(243342618123584229)
,p_name=>'TOKENCARTAO'
,p_param_type=>'BODY'
,p_data_type=>'VARCHAR2'
,p_is_required=>false
);
wwv_flow_imp_shared.create_web_source_param(
 p_id=>wwv_flow_imp.id(243344970183584233)
,p_web_src_module_id=>wwv_flow_imp.id(243342369454584226)
,p_web_src_operation_id=>wwv_flow_imp.id(243342618123584229)
,p_name=>'IDCLIENTEBENEFICIARIO'
,p_param_type=>'BODY'
,p_data_type=>'VARCHAR2'
,p_is_required=>false
);
wwv_flow_imp_shared.create_web_source_param(
 p_id=>wwv_flow_imp.id(243346186055588772)
,p_web_src_module_id=>wwv_flow_imp.id(243342369454584226)
,p_web_src_operation_id=>wwv_flow_imp.id(243342618123584229)
,p_name=>'CARTAOPADRAO'
,p_param_type=>'BODY'
,p_data_type=>'VARCHAR2'
,p_is_required=>false
);
wwv_flow_imp.component_end;
end;
/
