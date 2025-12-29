prompt --application/shared_components/files/icone_videochamada_svg
begin
--   Manifest
--     APP STATIC FILES: 339
--   Manifest End
wwv_flow_imp.component_begin (
 p_version_yyyy_mm_dd=>'2024.11.30'
,p_release=>'24.2.11'
,p_default_workspace_id=>14422258495952708
,p_default_application_id=>339
,p_default_id_offset=>119132433203042183
,p_default_owner=>'RMSOWN'
);
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '3C3F786D6C2076657273696F6E3D22312E3022203F3E3C7376672076696577426F783D223020302032342032342220786D6C6E733D22687474703A2F2F7777772E77332E6F72672F323030302F737667223E3C7469746C652F3E3C6720646174612D6E61';
wwv_flow_imp.g_varchar2_table(2) := '6D653D224C617965722032222069643D224C617965725F32223E3C7061746820643D224D32302C3448345631342E37364C312E33382C32304832322E36324C32302C31342E37365A4D31342C313848313056313768345A6D342D344831352E383761332E';
wwv_flow_imp.g_varchar2_table(3) := '39342C332E39342C302C302C302D312E34382D322E322C332C332C302C312C302D342E37382C3041332E39342C332E39342C302C302C302C382E31332C3134483656364831385A222F3E3C2F673E3C2F7376673E';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(200019718244769196)
,p_file_name=>'icone-videochamada.svg'
,p_mime_type=>'image/svg+xml'
,p_file_charset=>'utf-8'
,p_file_content => wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
);
wwv_flow_imp.component_end;
end;
/
