prompt --application/shared_components/logic/application_computations/global_primeiro_acesso
begin
--   Manifest
--     APPLICATION COMPUTATION: GLOBAL_PRIMEIRO_ACESSO
--   Manifest End
wwv_flow_imp.component_begin (
 p_version_yyyy_mm_dd=>'2024.11.30'
,p_release=>'24.2.11'
,p_default_workspace_id=>14422258495952708
,p_default_application_id=>339
,p_default_id_offset=>119132433203042183
,p_default_owner=>'RMSOWN'
);
wwv_flow_imp_shared.create_flow_computation(
 p_id=>wwv_flow_imp.id(216189276260267455)
,p_computation_sequence=>10
,p_computation_item=>'GLOBAL_PRIMEIRO_ACESSO'
,p_computation_point=>'AFTER_LOGIN'
,p_computation_type=>'FUNCTION_BODY'
,p_computation_language=>'PLSQL'
,p_computation_processed=>'REPLACE_EXISTING'
,p_computation=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'V_PRIMEIRO_ACESSO NUMBER;',
'V_RETORNO NUMBER;',
'BEGIN',
'SELECT COUNT(1)',
'  INTO V_PRIMEIRO_ACESSO',
'  FROM RMS_PORTAL_TOKEN',
' WHERE ID_BENEFICIARIO = :GLOBAL_ID_CLIENTE_BENEFICIARIO;',
'',
'IF V_PRIMEIRO_ACESSO = 1 THEN ',
'V_RETORNO := 0;',
'ELSE',
'V_RETORNO := 1;',
'END IF;',
'',
'RETURN V_RETORNO;',
'END;'))
,p_version_scn=>41451073604679
);
wwv_flow_imp.component_end;
end;
/
