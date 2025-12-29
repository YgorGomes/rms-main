prompt --workspace/remote_servers/6hvqyw1nhk_execute_api_us_east_1_amazonaws_com
begin
--   Manifest
--     REMOTE SERVER: 6hvqyw1nhk-execute-api-us-east-1-amazonaws-com
--   Manifest End
wwv_flow_imp.component_begin (
 p_version_yyyy_mm_dd=>'2024.11.30'
,p_release=>'24.2.11'
,p_default_workspace_id=>14422258495952708
,p_default_application_id=>339
,p_default_id_offset=>119132433203042183
,p_default_owner=>'RMSOWN'
);
wwv_imp_workspace.create_remote_server(
 p_id=>wwv_flow_imp.id(41315211016279350)
,p_name=>'6hvqyw1nhk-execute-api-us-east-1-amazonaws-com'
,p_static_id=>'6hvqyw1nhk_execute_api_us_east_1_amazonaws_com'
,p_base_url=>nvl(wwv_flow_application_install.get_remote_server_base_url('6hvqyw1nhk_execute_api_us_east_1_amazonaws_com'),'https://6hvqyw1nhk.execute-api.us-east-1.amazonaws.com')
,p_https_host=>nvl(wwv_flow_application_install.get_remote_server_https_host('6hvqyw1nhk_execute_api_us_east_1_amazonaws_com'),'')
,p_server_type=>'WEB_SERVICE'
,p_ords_timezone=>nvl(wwv_flow_application_install.get_remote_server_ords_tz('6hvqyw1nhk_execute_api_us_east_1_amazonaws_com'),'')
,p_remote_sql_default_schema=>nvl(wwv_flow_application_install.get_remote_server_default_db('6hvqyw1nhk_execute_api_us_east_1_amazonaws_com'),'')
,p_mysql_sql_modes=>nvl(wwv_flow_application_install.get_remote_server_sql_mode('6hvqyw1nhk_execute_api_us_east_1_amazonaws_com'),'')
,p_prompt_on_install=>false
,p_ai_is_builder_service=>false
,p_ai_model_name=>nvl(wwv_flow_application_install.get_remote_server_ai_model('6hvqyw1nhk_execute_api_us_east_1_amazonaws_com'),'')
,p_ai_http_headers=>nvl(wwv_flow_application_install.get_remote_server_ai_headers('6hvqyw1nhk_execute_api_us_east_1_amazonaws_com'),'')
,p_ai_attributes=>nvl(wwv_flow_application_install.get_remote_server_ai_attrs('6hvqyw1nhk_execute_api_us_east_1_amazonaws_com'),'')
);
wwv_flow_imp.component_end;
end;
/
