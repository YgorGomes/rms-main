prompt --application/shared_components/security/authentications/prc_autenticacao_usuario
begin
--   Manifest
--     AUTHENTICATION: PRC_AUTENTICACAO_USUARIO
--   Manifest End
wwv_flow_imp.component_begin (
 p_version_yyyy_mm_dd=>'2024.11.30'
,p_release=>'24.2.11'
,p_default_workspace_id=>14422258495952708
,p_default_application_id=>339
,p_default_id_offset=>119132433203042183
,p_default_owner=>'RMSOWN'
);
wwv_flow_imp_shared.create_authentication(
 p_id=>wwv_flow_imp.id(401173377187719475)
,p_name=>'PRC_AUTENTICACAO_USUARIO'
,p_scheme_type=>'NATIVE_CUSTOM'
,p_attribute_03=>'PRC_AUTENTICACAO_USUARIO'
,p_attribute_05=>'N'
,p_plsql_code=>wwv_flow_string.join(wwv_flow_t_varchar2(
'/*FUNCTION PRC_AUTENTICACAO_USUARIO(P_USERNAME   IN VARCHAR2,',
'                                  P_PASSWORD   IN VARCHAR2) RETURN BOOLEAN IS',
'',
'   V_ACESSO                  BOOLEAN;',
'   V_RET_TOKEN               VARCHAR(500);',
'   V_ID_CLIENTE_BENEFICIARIO NUMBER;',
'',
'BEGIN',
'',
'   SELECT ID,',
'          ID_CLIENTE_CONTRATO',
'     INTO V_ID_CLIENTE_BENEFICIARIO,',
'          :GLOBAL_ID_CLIENTE_CONTRATO',
'     FROM VW_BENEFICIARIO_PORTAL',
'    WHERE CPF                 = REPLACE(REPLACE(P_USERNAME,''.''),''-'')',
'      AND ID_CLIENTE_CONTRATO IN (SELECT ID_CLIENTE_CONTRATO',
'                                    FROM TABLE(PKG_AUTENTICACAO_PORTAL.FNC_RET_CONTRATOS_ACESSOS(:APP_ID)))',
'      AND ((:P9997_ID_CONTRATO_PLANO IS NOT NULL',
'        AND ID = :P9997_ID_CONTRATO_PLANO)',
'         OR (:P9997_ID_CONTRATO_PLANO IS NULL));',
' ',
'     APEX_UTIL.SET_SESSION_STATE(''GLOBAL_ID_CLIENTE_BENEFICIARIO'', V_ID_CLIENTE_BENEFICIARIO);    ',
'',
'     V_ACESSO := PKG_AUTENTICACAO_PORTAL.PRC_AUTENTICACAO_USUARIO_ID(P_ID_CLIENTE_BENEFICIARIO => V_ID_CLIENTE_BENEFICIARIO,',
'                                                                     P_SENHA                   => P_PASSWORD,',
'                                                                     P_TIPO_ACESSO             => 1,',
'                                                                     P_APP_ID                  => :APP_ID, ',
'                                                                     PO_TOKEN                  => V_RET_TOKEN);',
'',
'    IF V_ACESSO = TRUE THEN',
'      RETURN TRUE;',
'    ELSE',
'      RETURN FALSE;',
'    END IF;',
'RETURN TRUE;',
'END;*/',
'',
'',
'FUNCTION PRC_AUTENTICACAO_USUARIO(',
'    P_USERNAME   IN VARCHAR2,',
'    P_PASSWORD   IN VARCHAR2',
') RETURN BOOLEAN IS',
'',
'   V_ACESSO                  BOOLEAN;',
'   V_RET_TOKEN               VARCHAR(500);',
'   V_ID_CLIENTE_BENEFICIARIO NUMBER;',
'   v_page_id                 NUMBER;',
'BEGIN',
unistr('   -- Obt\00E9m o n\00FAmero da p\00E1gina atual (convertendo o valor retornado por v(''APP_PAGE''))'),
'   v_page_id := TO_NUMBER(v(''APP_PAGE''));',
'',
'   IF v_page_id = 9994 THEN',
unistr('      -- Se for a p\00E1gina 9994, delega para a fun\00E7\00E3o do outro pacote'),
'       return PKG_RMS_LOGIN_PORTAL_API.FNC_AUTENTICACAO_USUARIO(P_USERNAME, P_PASSWORD); ',
'      ',
'   ELSE',
unistr('      -- Para a p\00E1gina 9996 ou qualquer outra, utiliza a l\00F3gica atual'),
'      SELECT ID,',
'             ID_CLIENTE_CONTRATO',
'        INTO V_ID_CLIENTE_BENEFICIARIO,',
'             :GLOBAL_ID_CLIENTE_CONTRATO',
'        FROM VW_BENEFICIARIO_PORTAL',
'       WHERE CPF = REPLACE(REPLACE(P_USERNAME, ''.'', ''''), ''-'', '''')',
'         AND ID_CLIENTE_CONTRATO IN (',
'               SELECT ID_CLIENTE_CONTRATO',
'                 FROM TABLE(PKG_AUTENTICACAO_PORTAL.FNC_RET_CONTRATOS_ACESSOS(:APP_ID))',
'             )',
'         AND (',
'             (:P9997_ID_CONTRATO_PLANO IS NOT NULL AND ID = :P9997_ID_CONTRATO_PLANO)',
'             OR (:P9997_ID_CONTRATO_PLANO IS NULL)',
'         );',
'      ',
'      APEX_UTIL.SET_SESSION_STATE(''GLOBAL_ID_CLIENTE_BENEFICIARIO'', V_ID_CLIENTE_BENEFICIARIO);    ',
'      ',
'      V_ACESSO := PKG_AUTENTICACAO_PORTAL.PRC_AUTENTICACAO_USUARIO_ID(',
'                      P_ID_CLIENTE_BENEFICIARIO => V_ID_CLIENTE_BENEFICIARIO,',
'                      P_SENHA                   => P_PASSWORD,',
'                      P_TIPO_ACESSO             => 1,',
'                      P_APP_ID                  => :APP_ID, ',
'                      PO_TOKEN                  => V_RET_TOKEN',
'                  );',
'      ',
'      IF V_ACESSO THEN',
'         RETURN TRUE;',
'      ELSE',
'         RETURN FALSE;',
'      END IF;',
'   END IF;',
'',
'EXCEPTION',
'   WHEN OTHERS THEN',
'      RETURN FALSE;',
'END PRC_AUTENTICACAO_USUARIO;',
''))
,p_invalid_session_type=>'LOGIN'
,p_logout_url=>'f?p=&APP_ID.:77'
,p_cookie_name=>'&WORKSPACE_COOKIE.'
,p_use_secure_cookie_yn=>'N'
,p_ras_mode=>0
,p_version_scn=>44305594824296
);
wwv_flow_imp.component_end;
end;
/
