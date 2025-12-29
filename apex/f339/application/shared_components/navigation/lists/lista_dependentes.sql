prompt --application/shared_components/navigation/lists/lista_dependentes
begin
--   Manifest
--     LIST: LISTA_DEPENDENTES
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
 p_id=>wwv_flow_imp.id(405469355204759968)
,p_name=>'LISTA_DEPENDENTES'
,p_list_type=>'SQL_QUERY'
,p_list_query=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT NULL DESCRICAO,',
'       CLBE.NOME TITLE,',
'       ''f?p=119:8:''||:APP_SESSION||'':::8:P8_ID:''||CLBE.ID||'':'' LINK,',
'       NULL LIST_CSS,',
'       NULL LINK_ATRIBUTES,',
'       NULL CARD_COLOR,',
'       NULL TESTE1,',
'       NULL TESTE2,',
'       ''<strong>CPF:   </strong>''          || FNC_MASK_CNPJ_CPF(CLBE.CPF)||'' <br>''||',
'       ''<strong>Data Nascimento: </strong>''|| CLBE.DATA_NASCIMENTO||'' <br>''||',
'       ''<strong>Sexo: </strong>''           || CASE WHEN CLBE.SEXO = ''M'' THEN ''Masculino''',
'                                                   WHEN CLBE.SEXO = ''F'' THEN ''Feminino''',
'                             END||',
'       CASE WHEN CLBE.ID_GRAU_PARENTESCO IS NOT NULL THEN',
'       ''<br> <strong> Grau de Parentesco: </strong>''|| INITCAP(GRPA.DESCRICAO)',
'       END||',
'       ''<div class="ButtonSelecione"> <button id="DIVButtonP7" type="button">Selecione</button> </div>''                          CARD_TEXT,',
'       UPPER(SUBSTR(CLBE.NOME,1,2)) INITIALS',
'  FROM RMS_CLIENTE_BENEFICIARIO CLBE,',
'       RMS_GRAU_PARENTESCO      GRPA',
' WHERE GRPA.ID(+)       = CLBE.ID_GRAU_PARENTESCO',
'   AND CLBE.CPF_TITULAR = :GLOBAL_APP_USER',
'ORDER BY CLBE.NOME'))
,p_list_status=>'PUBLIC'
,p_version_scn=>1
);
wwv_flow_imp.component_end;
end;
/
