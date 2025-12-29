prompt --application/shared_components/user_interface/lovs/lov_dia_retorno
begin
--   Manifest
--     LOV_DIA_RETORNO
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
 p_id=>wwv_flow_imp.id(179735907703715412)
,p_lov_name=>'LOV_DIA_RETORNO'
,p_lov_query=>'.'||wwv_flow_imp.id(179735907703715412)||'.'
,p_location=>'STATIC'
,p_version_scn=>1
);
wwv_flow_imp_shared.create_static_lov_data(
 p_id=>wwv_flow_imp.id(179736195695715416)
,p_lov_disp_sequence=>1
,p_lov_disp_value=>'SEGUNDA-FEIRA'
,p_lov_return_value=>'2'
);
wwv_flow_imp_shared.create_static_lov_data(
 p_id=>wwv_flow_imp.id(179736554074715417)
,p_lov_disp_sequence=>2
,p_lov_disp_value=>unistr('TER\00C7A-FEIRA')
,p_lov_return_value=>'3'
);
wwv_flow_imp_shared.create_static_lov_data(
 p_id=>wwv_flow_imp.id(179737000382715418)
,p_lov_disp_sequence=>3
,p_lov_disp_value=>'QUARTA-FEIRA'
,p_lov_return_value=>'4'
);
wwv_flow_imp_shared.create_static_lov_data(
 p_id=>wwv_flow_imp.id(179737366811715418)
,p_lov_disp_sequence=>4
,p_lov_disp_value=>'QUINTA-FEIRA'
,p_lov_return_value=>'5'
);
wwv_flow_imp_shared.create_static_lov_data(
 p_id=>wwv_flow_imp.id(179737770233715418)
,p_lov_disp_sequence=>5
,p_lov_disp_value=>'SEXTA-FEIRA'
,p_lov_return_value=>'6'
);
wwv_flow_imp_shared.create_static_lov_data(
 p_id=>wwv_flow_imp.id(179738175043715418)
,p_lov_disp_sequence=>6
,p_lov_disp_value=>unistr('S\00C1BADO')
,p_lov_return_value=>'7'
);
wwv_flow_imp_shared.create_static_lov_data(
 p_id=>wwv_flow_imp.id(179738552816715418)
,p_lov_disp_sequence=>7
,p_lov_disp_value=>'TODOS OS DIAS'
,p_lov_return_value=>'8'
);
wwv_flow_imp.component_end;
end;
/
