prompt --application/shared_components/user_interface/lovs/lov_horario_retorno
begin
--   Manifest
--     LOV_HORARIO_RETORNO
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
 p_id=>wwv_flow_imp.id(179733395012610285)
,p_lov_name=>'LOV_HORARIO_RETORNO'
,p_lov_query=>'.'||wwv_flow_imp.id(179733395012610285)||'.'
,p_location=>'STATIC'
,p_version_scn=>1
);
wwv_flow_imp_shared.create_static_lov_data(
 p_id=>wwv_flow_imp.id(179733647922610294)
,p_lov_disp_sequence=>1
,p_lov_disp_value=>unistr('MANH\00C3')
,p_lov_return_value=>unistr('MANH\00C3')
);
wwv_flow_imp_shared.create_static_lov_data(
 p_id=>wwv_flow_imp.id(179734110222610295)
,p_lov_disp_sequence=>2
,p_lov_disp_value=>'TARDE'
,p_lov_return_value=>'TARDE'
);
wwv_flow_imp_shared.create_static_lov_data(
 p_id=>wwv_flow_imp.id(179734469000610295)
,p_lov_disp_sequence=>3
,p_lov_disp_value=>'NOITE'
,p_lov_return_value=>'NOITE'
);
wwv_flow_imp_shared.create_static_lov_data(
 p_id=>wwv_flow_imp.id(179734888604610295)
,p_lov_disp_sequence=>4
,p_lov_disp_value=>unistr('TODOS OS PER\00CDODOS')
,p_lov_return_value=>'INDIFERENTE'
);
wwv_flow_imp.component_end;
end;
/
