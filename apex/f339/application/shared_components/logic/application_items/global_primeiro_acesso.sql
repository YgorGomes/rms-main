prompt --application/shared_components/logic/application_items/global_primeiro_acesso
begin
--   Manifest
--     APPLICATION ITEM: GLOBAL_PRIMEIRO_ACESSO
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
 p_id=>wwv_flow_imp.id(216189018171254200)
,p_name=>'GLOBAL_PRIMEIRO_ACESSO'
,p_protection_level=>'I'
,p_version_scn=>41451065668251
);
wwv_flow_imp.component_end;
end;
/
