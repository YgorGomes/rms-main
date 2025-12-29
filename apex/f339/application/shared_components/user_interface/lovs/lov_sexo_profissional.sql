prompt --application/shared_components/user_interface/lovs/lov_sexo_profissional
begin
--   Manifest
--     LOV_SEXO_PROFISSIONAL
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
 p_id=>wwv_flow_imp.id(405041734985258674)
,p_lov_name=>'LOV_SEXO_PROFISSIONAL'
,p_lov_query=>'.'||wwv_flow_imp.id(405041734985258674)||'.'
,p_location=>'STATIC'
,p_version_scn=>1
);
wwv_flow_imp_shared.create_static_lov_data(
 p_id=>wwv_flow_imp.id(405042025836258685)
,p_lov_disp_sequence=>1
,p_lov_disp_value=>'Masculino'
,p_lov_return_value=>'M'
);
wwv_flow_imp_shared.create_static_lov_data(
 p_id=>wwv_flow_imp.id(405042371084258686)
,p_lov_disp_sequence=>2
,p_lov_disp_value=>'Feminino'
,p_lov_return_value=>'F'
);
wwv_flow_imp_shared.create_static_lov_data(
 p_id=>wwv_flow_imp.id(405042796329258686)
,p_lov_disp_sequence=>3
,p_lov_disp_value=>unistr('Sem Prefer\00EAncia')
,p_lov_return_value=>'T'
);
wwv_flow_imp.component_end;
end;
/
