prompt --application/shared_components/data_profiles/exclusaoformapagamentoiugu
begin
--   Manifest
--     DATA PROFILE: exclusaoFormaPagamentoIUGU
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
 p_id=>wwv_flow_imp.id(244162166193624788)
,p_name=>'exclusaoFormaPagamentoIUGU'
,p_format=>'JSON'
,p_use_raw_json_selectors=>false
);
wwv_flow_imp_shared.create_data_profile_col(
 p_id=>wwv_flow_imp.id(244162436074624799)
,p_data_profile_id=>wwv_flow_imp.id(244162166193624788)
,p_name=>'MESSAGE'
,p_sequence=>1
,p_column_type=>'DATA'
,p_data_type=>'VARCHAR2'
,p_max_length=>4000
,p_has_time_zone=>false
,p_selector=>'message'
);
wwv_flow_imp.component_end;
end;
/
