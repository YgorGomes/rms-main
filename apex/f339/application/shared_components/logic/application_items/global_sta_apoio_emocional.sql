prompt --application/shared_components/logic/application_items/global_sta_apoio_emocional
begin
--   Manifest
--     APPLICATION ITEM: GLOBAL_STA_APOIO_EMOCIONAL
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
 p_id=>wwv_flow_imp.id(153880277463928270)
,p_name=>'GLOBAL_STA_APOIO_EMOCIONAL'
,p_protection_level=>'I'
,p_version_scn=>42023948363349
);
wwv_flow_imp.component_end;
end;
/
