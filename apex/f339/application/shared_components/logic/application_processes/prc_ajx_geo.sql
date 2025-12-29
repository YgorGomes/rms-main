prompt --application/shared_components/logic/application_processes/prc_ajx_geo
begin
--   Manifest
--     APPLICATION PROCESS: PRC_AJX_GEO
--   Manifest End
wwv_flow_imp.component_begin (
 p_version_yyyy_mm_dd=>'2024.11.30'
,p_release=>'24.2.11'
,p_default_workspace_id=>14422258495952708
,p_default_application_id=>339
,p_default_id_offset=>119132433203042183
,p_default_owner=>'RMSOWN'
);
wwv_flow_imp_shared.create_flow_process(
 p_id=>wwv_flow_imp.id(155356961177062259)
,p_process_sequence=>1
,p_process_point=>'ON_DEMAND'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'PRC_AJX_GEO'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'begin',
'  :P_LATITUDE_BUSCA  := apex_application.g_x01;',
'  :P_LONGITUDE_BUSCA := apex_application.g_x02;',
'  apex_json.open_object;',
'  apex_json.write(''success'', true);',
'  apex_json.close_object;',
'exception',
' when others then',
'   apex_json.open_object;',
'   apex_json.write(''success'', false);',
'   apex_json.write(''message'', sqlerrm);',
'   apex_json.close_object;',
'end;'))
,p_process_clob_language=>'PLSQL'
,p_version_scn=>1
);
wwv_flow_imp.component_end;
end;
/
