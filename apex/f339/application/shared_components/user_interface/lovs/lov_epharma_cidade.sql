prompt --application/shared_components/user_interface/lovs/lov_epharma_cidade
begin
--   Manifest
--     LOV_EPHARMA_CIDADE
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
 p_id=>wwv_flow_imp.id(410269720842483953)
,p_lov_name=>'LOV_EPHARMA_CIDADE'
,p_lov_query=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select NOME DISPLAY,',
'       NOME RETURN',
'  from #APEX$SOURCE_DATA#',
'ORDER BY NOME'))
,p_location=>'WEB_SOURCE'
,p_web_src_module_id=>wwv_flow_imp.id(410113870995241284)
,p_use_local_sync_table=>false
,p_source_post_processing=>'SQL'
,p_return_column_name=>'RETURN'
,p_display_column_name=>'DISPLAY'
,p_group_sort_direction=>'ASC'
,p_default_sort_direction=>'ASC'
,p_version_scn=>1
);
wwv_flow_imp_shared.create_web_source_comp_param(
 p_id=>wwv_flow_imp.id(410270008211483954)
,p_web_src_param_id=>wwv_flow_imp.id(410114931792241291)
,p_shared_lov_id=>wwv_flow_imp.id(410269720842483953)
,p_value_type=>'STATIC'
,p_value=>'60201'
);
wwv_flow_imp_shared.create_web_source_comp_param(
 p_id=>wwv_flow_imp.id(410270236478483954)
,p_web_src_param_id=>wwv_flow_imp.id(410115297873241291)
,p_shared_lov_id=>wwv_flow_imp.id(410269720842483953)
,p_value_type=>'ITEM'
,p_value=>'P19_ESTADO'
);
wwv_flow_imp_shared.create_web_source_comp_param(
 p_id=>wwv_flow_imp.id(410270374669483954)
,p_web_src_param_id=>wwv_flow_imp.id(410114545362241291)
,p_shared_lov_id=>wwv_flow_imp.id(410269720842483953)
,p_value_type=>'STATIC'
,p_value=>'WFZxCLMipX5a1CwqbywRr4ey4GQvOhDi7nLxc6Kw'
);
wwv_flow_imp.component_end;
end;
/
