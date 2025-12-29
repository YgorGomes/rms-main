prompt --application/shared_components/navigation/lists/wizard_orcamento
begin
--   Manifest
--     LIST: WIZARD-ORCAMENTO
--   Manifest End
wwv_flow_imp.component_begin (
 p_version_yyyy_mm_dd=>'2024.11.30'
,p_release=>'24.2.11'
,p_default_workspace_id=>14422258495952708
,p_default_application_id=>339
,p_default_id_offset=>119132433203042183
,p_default_owner=>'RMSOWN'
);
wwv_flow_imp_shared.create_list(
 p_id=>wwv_flow_imp.id(161049718751454017)
,p_name=>'WIZARD-ORCAMENTO'
,p_list_status=>'PUBLIC'
,p_version_scn=>1
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(161049902387454022)
,p_list_item_display_sequence=>10
,p_list_item_link_text=>'Passo 1'
,p_list_item_link_target=>'f?p=&APP_ID.:99:&APP_SESSION.::&DEBUG.:::'
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(161050274983454025)
,p_list_item_display_sequence=>20
,p_list_item_link_text=>'Passo 2'
,p_list_item_link_target=>'f?p=&APP_ID.:100:&APP_SESSION.::&DEBUG.:::'
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(161050675432454026)
,p_list_item_display_sequence=>30
,p_list_item_link_text=>'Passo 3'
,p_list_item_link_target=>'f?p=&APP_ID.:101:&APP_SESSION.::&DEBUG.:::'
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(161051043477454026)
,p_list_item_display_sequence=>40
,p_list_item_link_text=>'Passo 4'
,p_list_item_link_target=>'f?p=&APP_ID.:102:&APP_SESSION.::&DEBUG.:::'
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(161051494869454027)
,p_list_item_display_sequence=>50
,p_list_item_link_text=>'Passo 5'
,p_list_item_link_target=>'f?p=&APP_ID.:104:&APP_SESSION.::&DEBUG.:::'
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp.component_end;
end;
/
