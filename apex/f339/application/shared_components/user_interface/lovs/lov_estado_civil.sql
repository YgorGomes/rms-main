prompt --application/shared_components/user_interface/lovs/lov_estado_civil
begin
--   Manifest
--     LOV_ESTADO_CIVIL
--   Manifest End
wwv_flow_imp.component_begin (
 p_version_yyyy_mm_dd=>'2024.11.30'
,p_release=>'24.2.11'
,p_default_workspace_id=>14422258495952708
,p_default_application_id=>339
,p_default_id_offset=>119132433203042183
,p_default_owner=>'RMSOWN'
);
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(405942254653022866)
,p_lov_name=>'LOV_ESTADO_CIVIL'
,p_lov_query=>'.'||wwv_flow_imp.id(405942254653022866)||'.'
,p_location=>'STATIC'
,p_version_scn=>1
);
wwv_flow_imp_shared.create_static_lov_data(
 p_id=>wwv_flow_imp.id(405942557154022873)
,p_lov_disp_sequence=>1
,p_lov_disp_value=>'Casado'
,p_lov_return_value=>'C'
);
wwv_flow_imp_shared.create_static_lov_data(
 p_id=>wwv_flow_imp.id(405943039111022874)
,p_lov_disp_sequence=>2
,p_lov_disp_value=>'Divorciado'
,p_lov_return_value=>'D'
);
wwv_flow_imp_shared.create_static_lov_data(
 p_id=>wwv_flow_imp.id(405943418292022874)
,p_lov_disp_sequence=>3
,p_lov_disp_value=>'Solteiro'
,p_lov_return_value=>'S'
);
wwv_flow_imp_shared.create_static_lov_data(
 p_id=>wwv_flow_imp.id(405943809272022875)
,p_lov_disp_sequence=>4
,p_lov_disp_value=>unistr('Vi\00FAvo')
,p_lov_return_value=>'V'
);
wwv_flow_imp.component_end;
end;
/
