prompt --application/shared_components/navigation/lists/lista_home_produtos
begin
--   Manifest
--     LIST: LISTA_HOME_PRODUTOS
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
 p_id=>wwv_flow_imp.id(219647501151185521)
,p_name=>'LISTA_HOME_PRODUTOS'
,p_list_type=>'SQL_QUERY'
,p_list_query=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT NULL,',
'       PLANO                    LABEL,',
'	   NULL                     TARGET,',
'	   ''NO''                     IS_CURRENT,',
'       ''<ol><ul>''||        ',
'       CASE WHEN QUANTIDADE_DEPENDENTES IS NOT NULL THEN ''<li>''||QUANTIDADE_DEPENDENTES||'' Dependentes</li> '' END||',
'	   CASE WHEN TELEMEDICINA           IS NOT NULL THEN ''<li>''||TELEMEDICINA||''</li> ''                       END||',
'       CASE WHEN FARMACIA               IS NOT NULL THEN ''<li>''||FARMACIA||''</li> ''                           END||',
'       CASE WHEN CONSULTAS_EXAMES       IS NOT NULL THEN ''<li>''||CONSULTAS_EXAMES||''</li> ''                   END||',
'       CASE WHEN AGENDAMENTOS           IS NOT NULL THEN ''<li>''||AGENDAMENTOS||''</li> ''                       END TEXTO',
'  FROM (',
'SELECT PLAN.NOME        PLANO,',
'       COPL.QUANTIDADE_DEPENDENTES,',
'       CASE WHEN COPL.STA_TOPMED = 1 THEN ''Telemedicina''',
'                                     ELSE NULL',
'       END              TELEMEDICINA,',
unistr('       CASE WHEN COPL.STA_EPHARMA = 1 THEN ''Descontos em Farm\00E1cias'''),
'                                      ELSE NULL',
'       END              FARMACIA,',
'       CASE WHEN COPL.STA_REDE_CREDENCIADA = 1 THEN ''Exames Presenciais e Check-Up''',
'                                               ELSE NULL',
'       END              CONSULTAS_EXAMES,',
'       CASE WHEN COPL.STA_AGENDAMENTO = 1 THEN ''Agendamento de Consultas e Exames''',
'                                          ELSE NULL',
'       END              AGENDAMENTOS',
'  FROM RMS_CLIENTE_BENEFICIARIO CLBE,',
'       RMS_CONTRATO_PLANO       COPL,',
'       RMS_PLANO                PLAN',
' WHERE PLAN.ID = COPL.ID_PLANO',
'   AND COPL.ID = CLBE.ID_CONTRATO_PLANO',
'   AND CLBE.ID = 598814)'))
,p_list_status=>'PUBLIC'
,p_version_scn=>1
);
wwv_flow_imp.component_end;
end;
/
