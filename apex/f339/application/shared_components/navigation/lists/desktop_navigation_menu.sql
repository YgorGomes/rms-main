prompt --application/shared_components/navigation/lists/desktop_navigation_menu
begin
--   Manifest
--     LIST: Desktop Navigation Menu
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
 p_id=>wwv_flow_imp.id(401022165696715682)
,p_name=>'Desktop Navigation Menu'
,p_list_status=>'PUBLIC'
,p_version_scn=>1
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(404771037121117433)
,p_list_item_display_sequence=>1
,p_list_item_link_text=>'Menu Principal'
,p_list_item_link_target=>'f?p=&APP_ID.:6:&SESSION.::&DEBUG.:6:::'
,p_list_item_icon=>'IconHome'
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(401200542283773320)
,p_list_item_display_sequence=>10
,p_list_item_link_text=>unistr('Orienta\00E7\00E3o Sa\00FAde')
,p_list_item_link_target=>'f?p=&APP_ID.:15:&SESSION.::&DEBUG.:15:::'
,p_list_item_icon=>'IconOrientacaoSaude'
,p_list_item_disp_cond_type=>'NEVER'
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(401200838627775040)
,p_list_item_display_sequence=>20
,p_list_item_link_text=>unistr('Orienta\00E7\00E3o e Telemedicina')
,p_list_item_link_target=>'f?p=&APP_ID.:15:&SESSION.::&DEBUG.:15:::'
,p_list_item_icon=>'IconTeleconsulta'
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(401170198279715955)
,p_list_item_display_sequence=>30
,p_list_item_link_text=>unistr('M\00E9dicos e Cl\00EDnicas')
,p_list_item_link_target=>'f?p=&APP_ID.:2:&SESSION.::&DEBUG.:2:P2_TIPO_SOLICITACAO,P2_ESPECIALIDADE,P2_PRESTADOR:1,,:'
,p_list_item_icon=>'IconConsultas'
,p_list_item_disp_cond_type=>'FUNCTION_BODY'
,p_list_item_disp_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'IF :GLOBAL_STA_REDECREDENCIADA = 1 THEN',
' RETURN TRUE;',
'END IF;'))
,p_list_item_disp_condition2=>'PLSQL'
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(401200174042770064)
,p_list_item_display_sequence=>40
,p_list_item_link_text=>unistr('Exames e Laborat\00F3rios')
,p_list_item_link_target=>'f?p=&APP_ID.:2:&SESSION.::&DEBUG.:2:P2_TIPO_SOLICITACAO,P2_ESPECIALIDADE,P2_PRESTADOR:2,,:'
,p_list_item_icon=>'IconExames'
,p_list_item_disp_cond_type=>'FUNCTION_BODY'
,p_list_item_disp_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'IF :GLOBAL_STA_REDECREDENCIADA = 1 THEN',
' RETURN TRUE;',
'END IF;'))
,p_list_item_disp_condition2=>'PLSQL'
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(408215888380309962)
,p_list_item_display_sequence=>41
,p_list_item_link_text=>unistr('Medicamentos e Farm\00E1cias')
,p_list_item_link_target=>'f?p=&APP_ID.:13:&SESSION.::&DEBUG.:13:::'
,p_list_item_icon=>'IconMedicamentosFarmacias'
,p_list_item_disp_cond_type=>'FUNCTION_BODY'
,p_list_item_disp_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'IF :GLOBAL_STA_EPHARMA = 1 THEN',
' RETURN TRUE;',
'END IF;'))
,p_list_item_disp_condition2=>'PLSQL'
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(401201077598775807)
,p_list_item_display_sequence=>50
,p_list_item_link_text=>'Meus Agendamentos'
,p_list_item_link_target=>'f?p=&APP_ID.:3:&SESSION.::&DEBUG.:3:P3_PAGE_RETORNO:6:'
,p_list_item_icon=>'IconAgendamentos'
,p_list_item_disp_cond_type=>'FUNCTION_BODY'
,p_list_item_disp_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'IF :GLOBAL_STA_AGENDAMENTO = 1 THEN',
' RETURN TRUE;',
'END IF;'))
,p_list_item_disp_condition2=>'PLSQL'
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(408216181428312596)
,p_list_item_display_sequence=>51
,p_list_item_link_text=>unistr('Hist\00F3rico')
,p_list_item_disp_cond_type=>'NEVER'
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(401201706912777905)
,p_list_item_display_sequence=>52
,p_list_item_link_text=>'Carteirinha'
,p_list_item_link_target=>'f?p=&APP_ID.:12:&SESSION.::&DEBUG.:12:::'
,p_list_item_icon=>'IconCarteirinha'
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(401201364752776670)
,p_list_item_display_sequence=>60
,p_list_item_link_text=>unistr('Notifica\00E7\00F5es')
,p_list_item_link_target=>'f?p=&APP_ID.:3:&SESSION.::&DEBUG.:3:P3_PAGE_RETORNO:6:'
,p_list_item_icon=>'IconNotificacoes'
,p_list_item_disp_cond_type=>'NEVER'
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(401202024181778475)
,p_list_item_display_sequence=>80
,p_list_item_link_text=>'Seguro AXA'
,p_list_item_disp_cond_type=>'NEVER'
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(401202332262779491)
,p_list_item_display_sequence=>90
,p_list_item_link_text=>'Meu Perfil'
,p_list_item_link_target=>'f?p=&APP_ID.:1:&SESSION.::&DEBUG.:1:::'
,p_list_item_icon=>'IconPerfil'
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(401202631969780234)
,p_list_item_display_sequence=>100
,p_list_item_link_text=>'Dependentes'
,p_list_item_link_target=>'f?p=&APP_ID.:7:&SESSION.::&DEBUG.:7:::'
,p_list_item_icon=>'IconDependentes'
,p_list_item_disp_cond_type=>'EXISTS'
,p_list_item_disp_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT 1',
'  FROM RMS_CLIENTE_BENEFICIARIO',
' WHERE CPF = :GLOBAL_APP_USER',
'   AND ID_BENEFICIARIO_TIPO = 1'))
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(401202858572795057)
,p_list_item_display_sequence=>110
,p_list_item_link_text=>'Ajuda'
,p_list_item_link_target=>'f?p=&APP_ID.:14:&SESSION.::&DEBUG.:14:::'
,p_list_item_icon=>'IconAjuda'
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(260670160955181375)
,p_list_item_display_sequence=>120
,p_list_item_link_text=>'Fale Conosco'
,p_list_item_link_target=>'f?p=&APP_ID.:37:&SESSION.::&DEBUG.:37:::'
,p_list_item_icon=>'IconfaleConosco'
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(243347581852595524)
,p_list_item_display_sequence=>130
,p_list_item_link_text=>unistr('Meus Cart\00F5es')
,p_list_item_link_target=>'f?p=&APP_ID.:44:&SESSION.::&DEBUG.:44:::'
,p_list_item_icon=>'IconCartoes'
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(245122101092719424)
,p_list_item_display_sequence=>140
,p_list_item_link_text=>unistr('Promo\00E7\00F5es')
,p_list_item_link_target=>'f?p=&APP_ID.:43:&SESSION.::&DEBUG.:43:::'
,p_list_item_icon=>'IconPromocoes'
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(253024394759434835)
,p_list_item_display_sequence=>150
,p_list_item_link_text=>unistr('Hist\00F3rico de Pagamento')
,p_list_item_link_target=>'f?p=&APP_ID.:46:&SESSION.::&DEBUG.:46:::'
,p_list_item_icon=>'IconHistoricoPagto'
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp.component_end;
end;
/
