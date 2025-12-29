prompt --application/shared_components/navigation/lists/wizard_lista_pagamento_protocolo
begin
--   Manifest
--     LIST: WIZARD-LISTA_PAGAMENTO-PROTOCOLO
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
 p_id=>wwv_flow_imp.id(223068833606213039)
,p_name=>'WIZARD-LISTA_PAGAMENTO-PROTOCOLO'
,p_list_status=>'PUBLIC'
,p_version_scn=>1
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(223069470842213046)
,p_list_item_display_sequence=>20
,p_list_item_link_text=>unistr('Cart\00E3o')
,p_list_item_link_target=>'f?p=&APP_ID.:57:&SESSION.::&DEBUG.::::'
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(223069921455213046)
,p_list_item_display_sequence=>30
,p_list_item_link_text=>'Finalizar Pagamento'
,p_list_item_link_target=>'f?p=&APP_ID.:58:&SESSION.::&DEBUG.::::'
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp.component_end;
end;
/
