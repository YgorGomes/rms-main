prompt --application/shared_components/logic/application_items/global_sta_desconto_cashback
begin
--   Manifest
--     APPLICATION ITEM: GLOBAL_STA_DESCONTO_CASHBACK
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
 p_id=>wwv_flow_imp.id(132653647045754613)
,p_name=>'GLOBAL_STA_DESCONTO_CASHBACK'
,p_protection_level=>'I'
,p_version_scn=>1
);
wwv_flow_imp.component_end;
end;
/
