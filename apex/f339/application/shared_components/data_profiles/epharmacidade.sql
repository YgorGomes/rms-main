prompt --application/shared_components/data_profiles/epharmacidade
begin
--   Manifest
--     DATA PROFILE: ePharmaCidade
--   Manifest End
wwv_flow_imp.component_begin (
 p_version_yyyy_mm_dd=>'2024.11.30'
,p_release=>'24.2.11'
,p_default_workspace_id=>14422258495952708
,p_default_application_id=>339
,p_default_id_offset=>119132433203042183
,p_default_owner=>'RMSOWN'
);
wwv_flow_imp_shared.create_data_profile(
 p_id=>wwv_flow_imp.id(410113100825241279)
,p_name=>'ePharmaCidade'
,p_format=>'JSON'
,p_use_raw_json_selectors=>false
);
wwv_flow_imp_shared.create_data_profile_col(
 p_id=>wwv_flow_imp.id(410113266717241283)
,p_data_profile_id=>wwv_flow_imp.id(410113100825241279)
,p_name=>'NOME'
,p_sequence=>1
,p_column_type=>'DATA'
,p_data_type=>'VARCHAR2'
,p_max_length=>4000
,p_has_time_zone=>false
,p_selector=>'nome'
);
wwv_flow_imp_shared.create_data_profile_col(
 p_id=>wwv_flow_imp.id(410113624809241283)
,p_data_profile_id=>wwv_flow_imp.id(410113100825241279)
,p_name=>'CODIGO'
,p_sequence=>2
,p_column_type=>'DATA'
,p_data_type=>'NUMBER'
,p_has_time_zone=>false
,p_selector=>'codigo'
);
wwv_flow_imp.component_end;
end;
/
