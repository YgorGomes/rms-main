prompt --application/shared_components/user_interface/themes
begin
--   Manifest
--     THEME: 339
--   Manifest End
wwv_flow_imp.component_begin (
 p_version_yyyy_mm_dd=>'2024.11.30'
,p_release=>'24.2.11'
,p_default_workspace_id=>14422258495952708
,p_default_application_id=>339
,p_default_id_offset=>119132433203042183
,p_default_owner=>'RMSOWN'
);
wwv_flow_imp_shared.create_theme(
 p_id=>wwv_flow_imp.id(401140650453715811)
,p_theme_id=>42
,p_theme_name=>'Universal Theme'
,p_theme_internal_name=>'UNIVERSAL_THEME'
,p_version_identifier=>'1.5'
,p_navigation_type=>'L'
,p_nav_bar_type=>'LIST'
,p_reference_id=>4070917134413059350
,p_is_locked=>false
,p_current_theme_style_id=>wwv_flow_imp.id(181774948904782519)
,p_default_page_template=>wwv_flow_imp.id(401040615803715712)
,p_default_dialog_template=>wwv_flow_imp.id(401036272105715710)
,p_error_template=>wwv_flow_imp.id(401028390345715704)
,p_printer_friendly_template=>wwv_flow_imp.id(401040615803715712)
,p_breadcrumb_display_point=>'REGION_POSITION_01'
,p_sidebar_display_point=>'REGION_POSITION_02'
,p_login_template=>wwv_flow_imp.id(401028390345715704)
,p_default_button_template=>wwv_flow_imp.id(401137767114715783)
,p_default_region_template=>wwv_flow_imp.id(401075721993715737)
,p_default_chart_template=>wwv_flow_imp.id(401075721993715737)
,p_default_form_template=>wwv_flow_imp.id(401075721993715737)
,p_default_reportr_template=>wwv_flow_imp.id(401075721993715737)
,p_default_tabform_template=>wwv_flow_imp.id(401075721993715737)
,p_default_wizard_template=>wwv_flow_imp.id(401075721993715737)
,p_default_menur_template=>wwv_flow_imp.id(401085144966715742)
,p_default_listr_template=>wwv_flow_imp.id(401075721993715737)
,p_default_irr_template=>wwv_flow_imp.id(401073818017715736)
,p_default_report_template=>wwv_flow_imp.id(401104597576715756)
,p_default_label_template=>wwv_flow_imp.id(401136664349715780)
,p_default_menu_template=>wwv_flow_imp.id(401139181826715785)
,p_default_calendar_template=>wwv_flow_imp.id(401139294795715788)
,p_default_list_template=>wwv_flow_imp.id(401121015035715768)
,p_default_nav_list_template=>wwv_flow_imp.id(401132369066715775)
,p_default_top_nav_list_temp=>wwv_flow_imp.id(401132369066715775)
,p_default_side_nav_list_temp=>wwv_flow_imp.id(401127447911715772)
,p_default_nav_list_position=>'SIDE'
,p_default_dialogbtnr_template=>wwv_flow_imp.id(401049327609715723)
,p_default_dialogr_template=>wwv_flow_imp.id(401048254937715723)
,p_default_option_label=>wwv_flow_imp.id(401136664349715780)
,p_default_required_label=>wwv_flow_imp.id(401136987391715780)
,p_default_navbar_list_template=>wwv_flow_imp.id(401127009029715772)
,p_file_prefix => nvl(wwv_flow_application_install.get_static_theme_file_prefix(42),'#IMAGE_PREFIX#themes/theme_42/1.5/')
,p_files_version=>313
,p_icon_library=>'FONTAPEX'
,p_javascript_file_urls=>wwv_flow_string.join(wwv_flow_t_varchar2(
'#IMAGE_PREFIX#libraries/apex/#MIN_DIRECTORY#widget.stickyWidget#MIN#.js?v=#APEX_VERSION#',
'#THEME_IMAGES#js/theme42#MIN#.js?v=#APEX_VERSION#'))
,p_css_file_urls=>'#THEME_IMAGES#css/Core#MIN#.css?v=#APEX_VERSION#'
);
wwv_flow_imp.component_end;
end;
/
