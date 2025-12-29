prompt --application/shared_components/logic/application_items/global_cod_igs_combo
begin
--   Manifest
--     APPLICATION ITEM: GLOBAL_COD_IGS_COMBO
--   Manifest End
wwv_flow_imp.component_begin (
 p_version_yyyy_mm_dd=>'2024.11.30'
,p_release=>'24.2.11'
,p_default_workspace_id=>14422258495952708
,p_default_application_id=>339
,p_default_id_offset=>119132433203042183
,p_default_owner=>'RMSOWN'
);
wwv_flow_imp_shared.create_flow_item(
 p_id=>wwv_flow_imp.id(156134122250875674)
,p_name=>'GLOBAL_COD_IGS_COMBO'
,p_protection_level=>'I'
,p_version_scn=>1
);
wwv_flow_imp.component_end;
end;
/
