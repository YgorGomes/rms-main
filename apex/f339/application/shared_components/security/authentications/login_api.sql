prompt --application/shared_components/security/authentications/login_api
begin
--   Manifest
--     AUTHENTICATION: LOGIN_API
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
 p_id=>wwv_flow_imp.id(209598695681414776)
,p_name=>'LOGIN_API'
,p_scheme_type=>'NATIVE_CUSTOM'
,p_attribute_03=>'FNC_AUTENTICACAO_USUARIO'
,p_attribute_04=>'PRC_LOGOUT'
,p_attribute_05=>'N'
,p_plsql_code=>wwv_flow_string.join(wwv_flow_t_varchar2(
'FUNCTION FNC_AUTENTICACAO_USUARIO(P_USERNAME IN VARCHAR2,',
'                                  P_PASSWORD IN VARCHAR2) RETURN BOOLEAN IS',
'    V_EXISTE NUMBER;',
'    V_ID_CLIENTE_BENEFICIARIO NUMBER;',
'    V_ACESSO BOOLEAN;',
'    V_RET_TOKEN    VARCHAR2(500);',
'BEGIN',
unistr('    -- Primeira l\00F3gica de autentica\00E7\00E3o'),
'    apex_debug.info(''#DEBUG_LOGIN# Init primeira logica. P_USERNAME:''||P_USERNAME||''; P_PASSWORD:''||P_PASSWORD);',
'    BEGIN',
'        SELECT CLBE.ID',
'              ,LAPI.URL_CALLBACK',
'          INTO V_ID_CLIENTE_BENEFICIARIO',
'              ,:URL_CALLBACK_LOGOUT',
'          FROM RMS_CLIENTE_BENEFICIARIO CLBE',
'            ,  RMS_LOGIN_PORTAL_API LAPI',
'         WHERE CLBE.ID                = LAPI.ID_CLIENTE_BENEFICIARIO',
'           AND CLBE.CPF               = REGEXP_REPLACE(P_USERNAME, ''[^0-9]'', '''')',
'           AND LAPI.TOKEN             = P_PASSWORD',
'           AND TRUNC(LAPI.DATA_LOGIN) = TRUNC(SYSDATE-3/24)',
'         FETCH FIRST 1 ROW ONLY;',
'',
unistr('        -- Define vari\00E1veis de sess\00E3o'),
'        APEX_UTIL.SET_SESSION_STATE(''GLOBAL_APP_USER'', UPPER(P_USERNAME));',
'        APEX_UTIL.SET_SESSION_STATE(''GLOBAL_ID_CLIENTE_BENEFICIARIO'', V_ID_CLIENTE_BENEFICIARIO);',
'        APEX_UTIL.SET_SESSION_STATE(''GLOBAL_FALHA_LOGIN'', '''');',
'',
unistr('        -- Define o resultado da autentica\00E7\00E3o'),
'        APEX_UTIL.SET_AUTHENTICATION_RESULT(0);',
'        RETURN TRUE;',
'',
'    EXCEPTION',
'        WHEN NO_DATA_FOUND THEN',
unistr('            -- Se a primeira l\00F3gica falhar, tenta a segunda l\00F3gica'),
'             apex_debug.info(''#DEBUG_LOGIN_02# Segunda logica.'');',
'            BEGIN',
'                SELECT ID,',
'                       ID_CLIENTE_CONTRATO',
'                  INTO V_ID_CLIENTE_BENEFICIARIO,',
'                       :GLOBAL_ID_CLIENTE_CONTRATO',
'                  FROM VW_BENEFICIARIO_PORTAL',
'                 WHERE CPF = REPLACE(REPLACE(P_USERNAME, ''.''), ''-'')',
'                   AND ID_CLIENTE_CONTRATO IN (SELECT ID_CLIENTE_CONTRATO',
'                                                 FROM TABLE(PKG_AUTENTICACAO_PORTAL.FNC_RET_CONTRATOS_ACESSOS(:APP_ID)))',
'                   AND ((:P9997_ID_CONTRATO_PLANO IS NOT NULL',
'                     AND ID = :P9997_ID_CONTRATO_PLANO)',
'                      OR (:P9997_ID_CONTRATO_PLANO IS NULL));',
'                 apex_debug.info(''#DEBUG_LOGIN_03# V_ID_CLIENTE_BENEFICIARIO:''||V_ID_CLIENTE_BENEFICIARIO||''; GLOBAL_ID_CLIENTE_CONTRATO:''||:GLOBAL_ID_CLIENTE_CONTRATO);',
unistr('                -- Define vari\00E1veis de sess\00E3o'),
'                APEX_UTIL.SET_SESSION_STATE(''GLOBAL_ID_CLIENTE_BENEFICIARIO'', V_ID_CLIENTE_BENEFICIARIO);',
'',
unistr('                -- Chama a procedure de autentica\00E7\00E3o'),
'                V_ACESSO := PKG_AUTENTICACAO_PORTAL.PRC_AUTENTICACAO_USUARIO_ID(',
'                    P_ID_CLIENTE_BENEFICIARIO => V_ID_CLIENTE_BENEFICIARIO,',
'                    P_SENHA                   => P_PASSWORD,',
'                    P_TIPO_ACESSO             => 1,',
'                    P_APP_ID                  => :APP_ID,',
'                    PO_TOKEN                  => V_RET_TOKEN',
'                );',
'           apex_debug.info(''#DEBUG_LOGIN_04# V_RET_TOKEN:''||V_RET_TOKEN);',
unistr('                -- Retorna TRUE ou FALSE com base no resultado da autentica\00E7\00E3o'),
'                IF V_ACESSO = TRUE THEN',
'                    apex_debug.info(''#DEBUG_LOGIN_05# Acesso true'');',
'                    RETURN TRUE;',
'                ELSE',
'                     apex_debug.info(''#DEBUG_LOGIN_06# Acesso false'');',
'                    RETURN FALSE;',
'                END IF;',
'',
'            EXCEPTION',
'                WHEN NO_DATA_FOUND THEN',
unistr('                    -- Se a segunda l\00F3gica tamb\00E9m falhar, define falha na autentica\00E7\00E3o'),
'                    APEX_UTIL.SET_SESSION_STATE(''GLOBAL_FALHA_LOGIN'', ''1'');',
'                    APEX_UTIL.SET_AUTHENTICATION_RESULT(4);',
'                    RETURN FALSE;',
'            END;',
'    END;',
'END FNC_AUTENTICACAO_USUARIO;',
'',
'',
'PROCEDURE PRC_LOGOUT IS',
'BEGIN',
'',
'    IF :URL_CALLBACK_LOGOUT IS NOT NULL THEN',
'        APEX_UTIL.REDIRECT_URL(:URL_CALLBACK_LOGOUT);',
'    END IF;',
'',
'END PRC_LOGOUT;'))
,p_invalid_session_type=>'LOGIN'
,p_cookie_name=>'&WORKSPACE_COOKIE.'
,p_use_secure_cookie_yn=>'N'
,p_ras_mode=>0
,p_version_scn=>45470761584984
);
wwv_flow_imp.component_end;
end;
/
