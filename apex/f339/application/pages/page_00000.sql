prompt --application/pages/page_00000
begin
--   Manifest
--     PAGE: 00000
--   Manifest End
wwv_flow_imp.component_begin (
 p_version_yyyy_mm_dd=>'2024.11.30'
,p_release=>'24.2.11'
,p_default_workspace_id=>14422258495952708
,p_default_application_id=>339
,p_default_id_offset=>119132433203042183
,p_default_owner=>'RMSOWN'
);
wwv_flow_imp_page.create_page(
 p_id=>0
,p_name=>'RMS-PORTAL-BENE-PAGINA GLOBAL'
,p_autocomplete_on_off=>'OFF'
,p_protection_level=>'D'
,p_page_component_map=>'14'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(448419884746949256)
,p_plug_name=>'GLOBAL'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(401048254937715723)
,p_plug_display_sequence=>10
,p_include_in_reg_disp_sel_yn=>'Y'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
' <script src="https://cdn.jsdelivr.net/npm/sweetalert2@9">',
'<link rel="stylesheet" href="https://pastebin.com/raw/v5tCuB2t" type="text/css">',
'</script>',
'<script type="text/javascript" src="#WORKSPACE_FILES#util.js"></script>'))
,p_plug_header=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<link rel="preconnect" href="https://fonts.googleapis.com">',
'<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>',
'<link href="https://fonts.googleapis.com/css2?family=Ubuntu:wght@500;700&display=swap" rel="stylesheet">',
'<link rel="preconnect" href="https://fonts.googleapis.com">',
'<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>',
'<link href="https://fonts.googleapis.com/css2?family=Open+Sans:wght@400;700&display=swap" rel="stylesheet">'))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(131633972240945944)
,p_name=>'P0_PAGINA_SALA'
,p_item_sequence=>160
,p_item_plug_id=>wwv_flow_imp.id(448419884746949256)
,p_use_cache_before_default=>'NO'
,p_item_default=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT PAGINA_FLUXO',
'  FROM VW_CONTRATO_TELEMEDICINA',
' WHERE ID_CONTRATO_PLANO = :GLOBAL_ID_CONTRATO_PLANO'))
,p_item_default_type=>'SQL_QUERY'
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(155099745107436216)
,p_name=>'P_LATITUDE_BUSCA'
,p_item_sequence=>130
,p_item_plug_id=>wwv_flow_imp.id(448419884746949256)
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(155099925225436217)
,p_name=>'P_LONGITUDE_BUSCA'
,p_item_sequence=>140
,p_item_plug_id=>wwv_flow_imp.id(448419884746949256)
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(155099976753436218)
,p_name=>'P_ENDERECO'
,p_item_sequence=>150
,p_item_plug_id=>wwv_flow_imp.id(448419884746949256)
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(178691716721070891)
,p_name=>'P0_LINK_IMG'
,p_item_sequence=>170
,p_item_plug_id=>wwv_flow_imp.id(448419884746949256)
,p_source=>'https://imagens-portais.s3.amazonaws.com/portal-rms/'
,p_source_type=>'STATIC'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
,p_item_comment=>'https://imagens-portais.s3.amazonaws.com/portal-rms/'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(216692126870437602)
,p_name=>'P_URL_SALA'
,p_item_sequence=>180
,p_item_plug_id=>wwv_flow_imp.id(448419884746949256)
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(369711688599142548)
,p_name=>'P0_TELEFONE_CENTRAL'
,p_item_sequence=>120
,p_item_plug_id=>wwv_flow_imp.id(448419884746949256)
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ''0800 776 6013''',
'  FROM DUAL'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(405447366628589211)
,p_name=>'P0_URL_SALA'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(448419884746949256)
,p_use_cache_before_default=>'NO'
,p_source=>'https://oc4cleqce5.execute-api.us-east-1.amazonaws.com/prd-v1/rms5/teletriagens'
,p_source_type=>'STATIC'
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
,p_item_comment=>wwv_flow_string.join(wwv_flow_t_varchar2(
'Whereby:',
'Metodo: Post/Get/Delete',
'URL:    https://npiis0datc.execute-api.us-east-1.amazonaws.com/apihomol/reuniao',
'Token:  UoOCI7k3Ec7Jtpikmc78F3bh4EwC7xLb1dGymKBk',
'',
'Topmed:',
'Metodo: Post',
'URL:    https://oc4cleqce5.execute-api.us-east-1.amazonaws.com/apihomol/consulta',
'Token:  QE8C1Fa4hf3OChPIzx9C85QBsJhGOJKF7L34v0JZ',
'',
'',
'',
''))
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(405447530664589212)
,p_name=>'P0_KEY_SALA'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(448419884746949256)
,p_use_cache_before_default=>'NO'
,p_source=>'ux5vs3Yuzf71S3y46eBVC50kUCQYg5Wl8sOuCENQ'
,p_source_type=>'STATIC'
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
,p_item_comment=>wwv_flow_string.join(wwv_flow_t_varchar2(
'whereby: QRKh9bbYIp25RHP9XJhjz14hAvWpDbgC403ml7TG',
'topmed: 4A54T3d2692vKVCDHguEbad9lok8p26H5qqDhwvk',
'',
'',
''))
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(448419266567949250)
,p_name=>'TESTE'
,p_event_sequence=>10
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'ready'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(448419386100949251)
,p_event_id=>wwv_flow_imp.id(448419266567949250)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attribute_01=>'$(this).prev(''span.a-TreeView-toggle'').click();'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(405448225241589219)
,p_name=>'AD_PAGE_LOAD'
,p_event_sequence=>20
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'ready'
,p_display_when_type=>'CURRENT_PAGE_NOT_EQUAL_CONDITION'
,p_display_when_cond=>'15'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(405448253660589220)
,p_event_id=>wwv_flow_imp.id(405448225241589219)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attribute_01=>'$(''#t_Alert_Success'').fadeIn(400).delay(4000).fadeOut(400)'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(219685355517732656)
,p_name=>unistr('AD_NOTIFICA\00C7\00C3O')
,p_event_sequence=>30
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'ready'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(219685453316732657)
,p_event_id=>wwv_flow_imp.id(219685355517732656)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'PLUGIN_APEX.NOTIFICATION'
,p_attribute_01=>wwv_flow_string.join(wwv_flow_t_varchar2(
'{',
'    "refresh": 240,',
'    "mainIcon": "fa-bell",',
'    "mainIconColor": "white",',
'    "mainIconBackgroundColor": "rgba(70,70,70,0.9)",',
'    "mainIconBlinking": false,',
'    "counterBackgroundColor": "rgb(232, 55, 55 )",',
'    "counterFontColor": "white",',
'    "linkTargetBlank": false,',
'    "showAlways": false,',
'    "browserNotifications": {',
'        "enabled": true,',
'        "cutBodyTextAfter": 100,',
'        "link": false',
'    },',
'    "accept": {',
'        "color": "#44e55c",',
'        "icon": "fa-check"',
'    },',
'    "decline": {',
'        "color": "#b73a21",',
'        "icon": "fa-close"',
'    },',
'    "hideOnRefresh": true',
'}'))
,p_attribute_02=>'notification-menu'
,p_attribute_04=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ''fa-calendar-alarm'' AS NOTE_ICON,',
'       ''rgb(206,29,29)''    AS NOTE_ICON_COLOR, ',
'       ''Agendamento''       AS NOTE_HEADER,',
unistr('       (''Voc\00EA possui um agendamento em '' || DATACONFIRMADA || '' \00E0s '' || HORACONFIRMADA || ''.'' '),
'       || '' '' ||',
'       initcap(ESPECIALIDADE) || '' '' ||',
'       initcap(PRESTADORSEGMENTO)||'' '' || initcap(PRESTADOR) || '' em '' ||',
'       initcap(CIDADEPRESTADOR) || ''/'' || upper(ESTADOPRESTADOR)) AS NOTE_TEXT,',
'        apex_page.get_url (p_application => :APP_ID',
'                          ,p_items       => ''P10_PROTOCOLO,P10_ID_PROTOCOLO''',
'                          ,p_values      => numeroprotocolo || '','' || idprotocolo',
'                          ,p_page        => 10) AS NOTE_LINK,                ',
'       ''rgb(206, 29, 29)''  AS NOTE_COLOR, ',
'       '''' AS NOTE_ACCEPT,',
'       '''' AS NOTE_DECLINE,',
'       1  AS NO_BROWSER_NOTIFICATION',
'  FROM VW_NOTIFICACAO_AGENDAMENTO',
' WHERE IDCLIENTEBENEFICIARIO = :GLOBAL_ID_CLIENTE_BENEFICIARIO                              ',
'UNION ALL',
'SELECT ''fa-calendar-alarm'' AS NOTE_ICON,',
'       ''rgb(206,29,29)''    AS NOTE_ICON_COLOR, ',
unistr('       ''Confirma\00E7\00E3o dispon\00EDvel''       AS NOTE_HEADER,'),
unistr('       (''Voc\00EA possui um atendimento que est\00E1 dispon\00EDvel para confirma\00E7\00E3o. Clique aqui e verifique as op\00E7\00F5es!'') AS NOTE_TEXT,'),
'        apex_page.get_url (p_application => :APP_ID',
'                          ,p_items       => ''P10_PROTOCOLO,P10_ID_PROTOCOLO''',
'                          ,p_values      => numeroprotocolo || '','' || idprotocolo',
'                          ,p_page        => 10) AS NOTE_LINK,                ',
'       ''rgb(206, 29, 29)''  AS NOTE_COLOR, ',
'       '''' AS NOTE_ACCEPT,',
'       '''' AS NOTE_DECLINE,',
'       1  AS NO_BROWSER_NOTIFICATION',
'  FROM VW_NOTIFICACAO_AGENDAMENTO_A_CONFIRMAR',
' WHERE TO_DATE(DATACONFIRMADA,''DD/MM/YYYY'') >= TO_DATE(SYSDATE,''DD/MM/YYYY'')',
'   AND IDCLIENTEBENEFICIARIO = :GLOBAL_ID_CLIENTE_BENEFICIARIO                               ',
'ORDER BY 1 DESC',
''))
,p_attribute_05=>'Y'
,p_da_action_comment=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ''fa-calendar-alarm'' AS NOTE_ICON,',
'       ''rgb(206,29,29)''    AS NOTE_ICON_COLOR, ',
'       ''Agendamento''       AS NOTE_HEADER,',
unistr('       (''Voc\00EA possui um agendamento em '' || DATACONFIRMADA || '' \00E0s '' || HORACONFIRMADA || ''.'' '),
'       || '' '' ||',
'       initcap(ESPECIALIDADE) || '' '' ||',
'       initcap(PRESTADORSEGMENTO)||'' '' || initcap(PRESTADOR) || '' em '' ||',
'       initcap(CIDADEPRESTADOR) || ''/'' || upper(ESTADOPRESTADOR)) AS NOTE_TEXT,',
'        apex_page.get_url (p_application => :APP_ID',
'                          ,p_items       => ''P10_PROTOCOLO,P10_ID_PROTOCOLO''',
'                          ,p_values      => numeroprotocolo || '','' || idprotocolo',
'                          ,p_page        => 10) AS NOTE_LINK,                ',
'       ''rgb(206, 29, 29)''  AS NOTE_COLOR, ',
'       '''' AS NOTE_ACCEPT,',
'       '''' AS NOTE_DECLINE,',
'       1  AS NO_BROWSER_NOTIFICATION',
'  FROM VW_AGENDAMENTOS_PORTAL',
' WHERE TO_DATE(DATACONFIRMADA,''DD/MM/YYYY'') >= TO_DATE(SYSDATE,''DD/MM/YYYY'')',
'   AND PRESTADOR IS NOT NULL',
'   AND VISTO_PORTAL IS NULL',
'   AND IDCLIENTEBENEFICIARIO IN (SELECT ID',
'                                   FROM VW_BENEFICIARIO_PORTAL ',
'                                  WHERE ID_CLIENTE_BENEFICIARIO_TITULAR = :GLOBAL_ID_CLIENTE_BENEFICIARIO',
'                                  UNION ',
'                                 SELECT ID',
'                                   FROM VW_BENEFICIARIO_PORTAL ',
'                                  WHERE ID = :GLOBAL_ID_CLIENTE_BENEFICIARIO)                              ',
'UNION ALL',
'SELECT ''fa-calendar-alarm'' AS NOTE_ICON,',
'       ''rgb(206,29,29)''    AS NOTE_ICON_COLOR, ',
unistr('       ''Confirma\00E7\00E3o dispon\00EDvel''       AS NOTE_HEADER,'),
unistr('       (''Voc\00EA possui um atendimento que est\00E1 dispon\00EDvel para confirma\00E7\00E3o. Clique aqui e verifique as op\00E7\00F5es!'') AS NOTE_TEXT,'),
'        apex_page.get_url (p_application => :APP_ID',
'                          ,p_items       => ''P10_PROTOCOLO,P10_ID_PROTOCOLO''',
'                          ,p_values      => numeroprotocolo || '','' || idprotocolo',
'                          ,p_page        => 10) AS NOTE_LINK,                ',
'       ''rgb(206, 29, 29)''  AS NOTE_COLOR, ',
'       '''' AS NOTE_ACCEPT,',
'       '''' AS NOTE_DECLINE,',
'       1  AS NO_BROWSER_NOTIFICATION',
'  FROM VW_AGENDAMENTOS_PORTAL_A_CONFIRMAR',
' WHERE TO_DATE(DATACONFIRMADA,''DD/MM/YYYY'') >= TO_DATE(SYSDATE,''DD/MM/YYYY'')',
'   AND IDCLIENTEBENEFICIARIO IN (SELECT ID',
'                                   FROM VW_BENEFICIARIO_PORTAL ',
'                                  WHERE ID_CLIENTE_BENEFICIARIO_TITULAR = :GLOBAL_ID_CLIENTE_BENEFICIARIO',
'                                  UNION ',
'                                 SELECT ID',
'                                   FROM VW_BENEFICIARIO_PORTAL ',
'                                  WHERE ID = :GLOBAL_ID_CLIENTE_BENEFICIARIO)                              ',
'ORDER BY 1 DESC',
''))
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(155365220476202397)
,p_name=>'AD_GEOLOCALIZACAO'
,p_event_sequence=>40
,p_condition_element=>'P_LATITUDE_BUSCA'
,p_triggering_condition_type=>'NULL'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'ready'
,p_display_when_type=>'NEVER'
,p_security_scheme=>'MUST_NOT_BE_PUBLIC_USER'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(155365599484202398)
,p_event_id=>wwv_flow_imp.id(155365220476202397)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attribute_01=>'fncAjxGeo();'
);
wwv_flow_imp.component_end;
end;
/
