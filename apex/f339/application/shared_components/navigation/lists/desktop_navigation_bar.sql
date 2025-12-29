prompt --application/shared_components/navigation/lists/desktop_navigation_bar
begin
--   Manifest
--     LIST: Desktop Navigation Bar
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
 p_id=>wwv_flow_imp.id(401160000070715844)
,p_name=>'Desktop Navigation Bar'
,p_list_status=>'PUBLIC'
,p_version_scn=>45522576459469
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(401171699631715994)
,p_list_item_display_sequence=>10
,p_list_item_link_text=>'&GLOBAL_NOME_USUARIO.'
,p_list_item_link_target=>'#'
,p_list_item_icon=>'iconUserNavBar'
,p_list_item_icon_attributes=>'style="margin-left:20px; margin-right:20px;"'
,p_list_text_02=>'has-username'
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(401172086985715995)
,p_list_item_display_sequence=>20
,p_list_item_link_text=>'---'
,p_list_item_link_target=>'separator'
,p_parent_list_item_id=>wwv_flow_imp.id(401171699631715994)
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(401172453433715995)
,p_list_item_display_sequence=>30
,p_list_item_link_text=>'Sair'
,p_list_item_link_target=>'&LOGOUT_URL.'
,p_list_item_icon=>'fa-sign-out'
,p_list_item_icon_attributes=>'style="color: #1d3c85;"'
,p_parent_list_item_id=>wwv_flow_imp.id(401171699631715994)
,p_list_text_02=>'has-username'
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(367748145313019686)
,p_list_item_display_sequence=>40
,p_list_item_link_text=>'Alterar Senha'
,p_list_item_link_target=>'&GLOBAL_URL_RESET_SENHA.'
,p_list_item_icon=>'fa-lock-password'
,p_parent_list_item_id=>wwv_flow_imp.id(401171699631715994)
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp.component_end;
end;
/
