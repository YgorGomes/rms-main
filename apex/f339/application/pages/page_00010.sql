prompt --application/pages/page_00010
begin
--   Manifest
--     PAGE: 00010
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
 p_id=>10
,p_name=>'Protocolo'
,p_alias=>'PROTOCOLO'
,p_page_mode=>'MODAL'
,p_step_title=>'Protocolo'
,p_autocomplete_on_off=>'OFF'
,p_javascript_code=>wwv_flow_string.join(wwv_flow_t_varchar2(
'function fncReturnValue(){',
'    ',
' Swal.fire({',
'  title: ''<div class="valorRedeMais"> Valor PNB &P10_DSP_VALOR_REDEMAIS.</div> <p> <div class="valorPrecoComum"> Valor Comum &nbsp;&nbsp; <strike>&P10_DSP_VALOR_COMUM.</strike></div>'',',
'  icon: ''success'',',
'  html: ''<div class="infoCentralLabel" id="infoCentralLabel"> Central de Atendimento</div>'' +',
'        ''<div class="infoCentralValor" id="infoCentralValor"> &GLOBAL_TELEFONE_CENTRAL.</div>'',',
'  showCloseButton: true,',
'  showCancelButton: false,',
'  cancelButtonText: ''Solicitar Novo Agendamento'',',
'  focusConfirm: false,',
'  confirmButtonText: ''Fale pelo WhatsApp'',',
'  confirmButtonColor: ''#3BAA2C''',
'    }).then((result) => { ',
'     ',
'     if (result.value) { ',
'                        window.open("http://wppredirect.tk/go/?p=5511976920714&m=Ol%C3%A1,%20meu%20nome%20%C3%A9%20&GLOBAL_NOME_USUARIO.%20e%20possuo%20o%20protocolo%20&P10_PROTOCOLO.%20referente%20a%20&P10_DSP_CATEGORIA_ESPECIALIDADE.%20para%20a%20e'
||'specialidade%20&P10_DSP_ESPECIALIDADE.%20no%20credenciado(a)%20&P10_DSP_RAZAO_SOCIAL..");',
'                       }  else if (result.dismiss === Swal.DismissReason.cancel) {',
'                                                                                   apex.submit(''openModal'');',
'                                                                                  }',
'                         ',
'                         })',
'',
'    ',
'};',
'function abrirLink() {',
'    window.open(apex.item("P10_COMO").getValue(), ''_blank'');',
'};',
'function callUber(){',
'   window.open(apex.item("P10_UBERLINK").getValue(), ''_blank''); ',
'}'))
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'#P10_DSP_VALOR_COMUM_DISPLAY {',
'    font-weight: 600;',
'    color: #9E9E9E;',
'    font-size: 35px;',
'    text-decoration: line-through;',
'}',
'#P10_DSP_VALOR_REDEMAIS_DISPLAY {',
'    font-weight: 600;',
'    color: #bf0c0c;',
'    font-size: 35px;',
'',
'}',
'#btnUber {',
'    background-color:#242424;',
'}',
'',
'.t-botao-centralizar {',
'    display: flex !important;',
'    justify-content: center !important;',
'    align-items: center !important;',
'}',
'',
'',
'',
'/* Ajuste no TITULO para telas menores (mobile) */',
'@media (max-width: 768px) {',
'  .t-Region-headerItems--title {',
'    display: flex;',
'    flex-direction: column;',
unistr('    align-items: flex-start;    /* Mant\00E9m alinhado \00E0 esquerda */'),
'    text-align: left;',
unistr('    padding: 0 10px;            /* Adiciona um pequeno espa\00E7amento lateral */'),
'  }',
'',
'  .t-Region-title {',
unistr('    font-size: 1.2rem;          /* Mant\00E9m o t\00EDtulo maior */'),
'    white-space: normal;',
'    word-wrap: break-word;',
'    max-width: 100%;',
'  }',
'',
'  .t-Region-headerIcon {',
'    margin-bottom: 5px;',
'  }',
'}',
'',
'/* em casos de mobile a tela quebrara o alert */',
'',
'@media (max-width: 768px) {',
'    .t-Alert--horizontal .t-Alert-wrap {',
'        display: block;',
'    }',
'}'))
,p_step_template=>wwv_flow_imp.id(251255879017003865)
,p_page_template_options=>'#DEFAULT#'
,p_dialog_width=>'1200'
,p_dialog_chained=>'N'
,p_page_component_map=>'23'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(137271502889439113)
,p_plug_name=>'GERAL'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(401048254937715723)
,p_plug_display_sequence=>40
,p_plug_item_display_point=>'BELOW'
,p_location=>null
,p_plug_display_condition_type=>'NOT_EXISTS'
,p_plug_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT 1',
'  FROM RMS_COPART_PAGAMENTO_PROTOCOLO PAG',
' WHERE PAG.STATUS                  = ''P''',
'   AND PAG.ID_CLIENTE_BENEFICIARIO = :GLOBAL_ID_CLIENTE_BENEFICIARIO',
'   AND PAG.ID_PROTOCOLO            = :P10_ID_PROTOCOLO'))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(267380495208893900)
,p_plug_name=>unistr('Realize a confirma\00E7\00E3o, escolhendo uma op\00E7\00E3o abaixo:')
,p_region_name=>'card_confirm'
,p_parent_plug_id=>wwv_flow_imp.id(137271502889439113)
,p_region_template_options=>'#DEFAULT#:t-Region--textContent:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>10
,p_plug_display_point=>'SUB_REGIONS'
,p_location=>null
,p_plug_display_condition_type=>'EXISTS'
,p_plug_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT 1',
'  FROM VW_CRM_PRESTADOR          PRES,',
'       CRM_TRANSACAO_PRESTADORES TRPR,',
'       CRM_PROTOCOLO_TRANSACAO   PRTR',
' WHERE PRTR.ID_PROTOCOLO_TRANSACAO = TRPR.ID_PROTOCOLO_TRANSACAO',
'   AND TRPR.ID_PRESTADOR_ESPECIALIDADE = PRES.ID_PRESTADOR_ESPECIALIDADE',
'   AND PRTR.ID_PROTOCOLO = :P10_ID_PROTOCOLO',
'   AND EXISTS (SELECT 1 FROM CRM_PROTOCOLO P',
'                       WHERE PRTR.ID_PROTOCOLO = P.ID_PROTOCOLO',
'                         AND P.ID_CRM_STATUS   IN (6,14))',
unistr('   AND (ELEITO IS NULL OR ELEITO = ''S'') -- corre\00E7\00E3o para a demanda 34125')))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(236168760910427607)
,p_plug_name=>unistr('Cards - confirma\00E7\00E3o')
,p_parent_plug_id=>wwv_flow_imp.id(267380495208893900)
,p_region_template_options=>'#DEFAULT#:t-Alert--horizontal:t-Alert--defaultIcons:t-Alert--warning:t-Alert--removeHeading'
,p_plug_template=>wwv_flow_imp.id(401044638926715717)
,p_plug_display_sequence=>10
,p_plug_display_point=>'SUB_REGIONS'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT TRPR.ID_TRANSACAO_PRESTADORES CARD_PRIMARY_KEY,',
'       PRTR.ID_PROTOCOLO card_secondary_key,',
'       PRES.NOME_ESPECIALIDADE TITLE,',
'       PRES.RAZAO_SOCIAL SUBTITLE,',
'       CASE :P10_ID_TIPO_SOLICITACAO WHEN ''25'' ',
unistr('         THEN ''<b>Endere\00E7o: </b>'' || INITCAP(ENDERECO || '' '' || BAIRRO || '' '' || CIDADE) || ''/'' || UF'),
'              || ''<br>''',
unistr('              || ''<b>Data dispon\00EDvel: </b>'' || TO_CHAR(DATA_DISPONIVEL, ''DD/MM/YYYY'') || ''<b> Hora: </b>'' || HORARIO_DISPONIVEL'),
'              || ''<br>'' ',
unistr('              || ''<b>Informa\00E7\00F5es Adicionais: </b>'' || TRPR.INFORMACOES_ADICIONAIS'),
'       ELSE',
unistr('         ''<b>Endere\00E7o: </b>'' || INITCAP(ENDERECO || '' '' || BAIRRO || '' '' || CIDADE) || ''/'' || UF'),
'         || ''<br>''',
'         || ''<b>Valor RMS: <span style="color:#00b700"> R$: '' || FNC_MASCARA_MONETARIA(NVL(TRPR.VLR_REDEMAIS,PRES.VLR_RMS)) ||''</span> </b>''',
'         || ''<br>''',
'         || ''<b>Valor comum: R$ </b>'' || FNC_MASCARA_MONETARIA(NVL(TRPR.VLR_PARTICULAR,PRES.VLR_PARTICULAR))',
'         || ''<br>'' ',
unistr('         || ''<b>Data dispon\00EDvel: </b>'' || TO_CHAR(DATA_DISPONIVEL, ''DD/MM/YYYY'') || ''<b> Hora: </b>'' || HORARIO_DISPONIVEL '),
'         || ''<br>'' ',
unistr('         || ''<b>Informa\00E7\00F5es Adicionais: </b>'' || TRPR.INFORMACOES_ADICIONAIS'),
'       END  card_body,',
'       ''fa-user'' card_icon,',
'       '''' card_badge,          -- badge, can be a small text',
'       '''' card_image,',
'       PRES.ID_PRESTADOR',
'  FROM VW_CRM_PRESTADOR          PRES,',
'       CRM_TRANSACAO_PRESTADORES TRPR,',
'       CRM_PROTOCOLO_TRANSACAO   PRTR',
' WHERE PRTR.ID_PROTOCOLO_TRANSACAO = TRPR.ID_PROTOCOLO_TRANSACAO',
'   AND TRPR.ID_PRESTADOR_ESPECIALIDADE = PRES.ID_PRESTADOR_ESPECIALIDADE',
'   AND PRTR.ID_PROTOCOLO = :P10_ID_PROTOCOLO',
unistr('   AND (ELEITO IS NULL OR ELEITO = ''S'') -- corre\00E7\00E3o para a demanda 34125'),
' ORDER BY TRPR.ID_TRANSACAO_PRESTADORES DESC,',
'          PRES.RAZAO_SOCIAL,',
'          PRES.ID_ESPECIALIDADE',
'          '))
,p_lazy_loading=>false
,p_plug_source_type=>'NATIVE_CARDS'
,p_plug_query_num_rows_type=>'SCROLL'
,p_show_total_row_count=>false
,p_plug_display_condition_type=>'NOT_EXISTS'
,p_plug_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT 1',
'  FROM RMS_COPART_PAGAMENTO_PROTOCOLO',
' WHERE ID_PROTOCOLO = :P10_ID_PROTOCOLO'))
,p_plug_comment=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT PRES.RAZAO_SOCIAL,',
'       PRES.NOME_ESPECIALIDADE ESPECIALIDADE,',
'       ENDERECO || '' '' || BAIRRO || '' '' || CIDADE || '' '' || UF ENDERECO,',
'       FNC_MASCARA_MONETARIA(PRES.VLR_RMS) VALOR_RMS,',
'       FNC_MASCARA_MONETARIA(PRES.VLR_PARTICULAR) VALOR_PARTICULAR,',
'       DATA_DISPONIVEL,',
'       HORARIO_DISPONIVEL,',
'       INFORMACOES_ADICIONAIS,',
'       '''' SELECIONAR,',
'       '''' REJEITAR,',
'        PRTR.ID_PROTOCOLO',
'  FROM VW_CRM_PRESTADOR          PRES,',
'       CRM_TRANSACAO_PRESTADORES TRPR,',
'       CRM_PROTOCOLO_TRANSACAO   PRTR',
' WHERE PRTR.ID_PROTOCOLO_TRANSACAO = TRPR.ID_PROTOCOLO_TRANSACAO',
'   AND TRPR.ID_PRESTADOR_ESPECIALIDADE = PRES.ID_PRESTADOR_ESPECIALIDADE',
'   AND PRTR.ID_PROTOCOLO = :P10_ID_PROTOCOLO',
' ORDER BY TRPR.ID_TRANSACAO_PRESTADORES DESC,',
'          PRES.RAZAO_SOCIAL,',
'          PRES.ID_ESPECIALIDADE'))
);
wwv_flow_imp_page.create_card(
 p_id=>wwv_flow_imp.id(187461776005117861)
,p_region_id=>wwv_flow_imp.id(236168760910427607)
,p_layout_type=>'GRID'
,p_grid_column_count=>2
,p_title_adv_formatting=>false
,p_title_column_name=>'SUBTITLE'
,p_sub_title_adv_formatting=>false
,p_sub_title_column_name=>'TITLE'
,p_body_adv_formatting=>true
,p_body_html_expr=>'&CARD_BODY!RAW.'
,p_second_body_adv_formatting=>false
,p_icon_source_type=>'STATIC_CLASS'
,p_icon_css_classes=>'fa-hospital-o'
,p_icon_position=>'START'
,p_media_adv_formatting=>false
,p_pk1_column_name=>'CARD_PRIMARY_KEY'
,p_pk2_column_name=>'CARD_SECONDARY_KEY'
);
wwv_flow_imp_page.create_card_action(
 p_id=>wwv_flow_imp.id(187462235843117862)
,p_card_id=>wwv_flow_imp.id(187461776005117861)
,p_action_type=>'BUTTON'
,p_position=>'PRIMARY'
,p_display_sequence=>20
,p_label=>'Rejeitar'
,p_link_target_type=>'REDIRECT_PAGE'
,p_link_target=>'f?p=&APP_ID.:90:&SESSION.::&DEBUG.:90:P90_ID_PROTOCOLO,P90_MOVIMENTO,P90_ID_TRANSACAO_PRESTADOR,P90_STATUS,P90_ID_PRESTADOR:&CARD_SECONDARY_KEY.,R,&CARD_PRIMARY_KEY.,C,&ID_PRESTADOR.'
,p_button_display_type=>'TEXT_WITH_ICON'
,p_icon_css_classes=>'fa-times-square'
,p_action_css_classes=>'t-Button--danger t-Button--simple'
,p_is_hot=>false
);
wwv_flow_imp_page.create_card_action(
 p_id=>wwv_flow_imp.id(187462891398117864)
,p_card_id=>wwv_flow_imp.id(187461776005117861)
,p_action_type=>'BUTTON'
,p_position=>'SECONDARY'
,p_display_sequence=>30
,p_label=>'&P10_BUTTON_NAME.'
,p_link_target_type=>'REDIRECT_PAGE'
,p_link_target=>'f?p=&APP_ID.:90:&SESSION.::&DEBUG.:90:P90_ID_PROTOCOLO,P90_MOVIMENTO,P90_ID_TRANSACAO_PRESTADOR:&CARD_SECONDARY_KEY.,A,&CARD_PRIMARY_KEY.'
,p_button_display_type=>'TEXT_WITH_ICON'
,p_icon_css_classes=>'fa-check'
,p_is_hot=>true
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(246969293932925523)
,p_plug_name=>unistr('Cards - confirma\00E7\00E3o COPART')
,p_parent_plug_id=>wwv_flow_imp.id(267380495208893900)
,p_region_template_options=>'#DEFAULT#:t-Alert--horizontal:t-Alert--defaultIcons:t-Alert--warning:t-Alert--removeHeading'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(401044638926715717)
,p_plug_display_sequence=>20
,p_plug_display_point=>'SUB_REGIONS'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT TRPR.ID_TRANSACAO_PRESTADORES CARD_PRIMARY_KEY,',
'       PRTR.ID_PROTOCOLO card_secondary_key,',
'       PRES.NOME_ESPECIALIDADE TITLE,',
'       PRES.RAZAO_SOCIAL SUBTITLE,',
'       CASE :P10_ID_TIPO_SOLICITACAO WHEN ''25'' ',
unistr('         THEN ''<b>Endere\00E7o: </b>'' || INITCAP(ENDERECO || '' '' || BAIRRO || '' '' || CIDADE) || ''/'' || UF'),
'              || ''<br>''',
unistr('              || ''<b>Data dispon\00EDvel: </b>'' || TO_CHAR(DATA_DISPONIVEL, ''DD/MM/YYYY'') || ''<b> Hora: </b>'' || HORARIO_DISPONIVEL'),
'              || ''<br>'' ',
unistr('              || ''<b>Informa\00E7\00F5es Adicionais: </b>'' || TRPR.INFORMACOES_ADICIONAIS'),
'       ELSE',
unistr('         ''<b>Endere\00E7o: </b>'' || INITCAP(ENDERECO || '' '' || BAIRRO || '' '' || CIDADE) || ''/'' || UF'),
'         || ''<br>''',
'         || ''<b>Valor pago: R$ </b>'' || FNC_MASCARA_MONETARIA((SELECT TO_NUMBER(REGEXP_REPLACE(VALOR_TOTAL, ''[^0-9]'', '''')) /100',
'                                                                      FROM RMS_COPART_PAGAMENTO_PROTOCOLO P',
'                                                                      ,    RMS_IUGU_FATURA F',
'                                                                     WHERE P.ID_IUGU_FATURA = F.ID',
'                                                                       AND P.ID_PROTOCOLO   = :P10_ID_PROTOCOLO',
'                                                                       AND F.STATUS         IN (''captured'')) )',
'         || ''<br>''',
unistr('         || ''<b>Informa\00E7\00F5es Adicionais: </b>'' || TRPR.INFORMACOES_ADICIONAIS'),
'       END  card_body,',
'       ''fa-user'' card_icon,',
'       '''' card_badge,          -- badge, can be a small text',
'       '''' card_image,',
'       PRES.ID_PRESTADOR',
'  FROM VW_CRM_PRESTADOR          PRES,',
'       CRM_TRANSACAO_PRESTADORES TRPR,',
'       CRM_PROTOCOLO_TRANSACAO   PRTR',
' WHERE PRTR.ID_PROTOCOLO_TRANSACAO = TRPR.ID_PROTOCOLO_TRANSACAO',
'   AND TRPR.ID_PRESTADOR_ESPECIALIDADE = PRES.ID_PRESTADOR_ESPECIALIDADE',
'   AND PRTR.ID_PROTOCOLO = :P10_ID_PROTOCOLO',
unistr('   AND (ELEITO IS NULL OR ELEITO = ''S'') -- corre\00E7\00E3o para a demanda 34125'),
' ORDER BY TRPR.ID_TRANSACAO_PRESTADORES DESC,',
'          PRES.RAZAO_SOCIAL,',
'          PRES.ID_ESPECIALIDADE',
'          '))
,p_lazy_loading=>false
,p_plug_source_type=>'NATIVE_CARDS'
,p_plug_query_num_rows_type=>'SCROLL'
,p_show_total_row_count=>false
,p_plug_display_condition_type=>'EXISTS'
,p_plug_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT 1',
'  FROM RMS_COPART_PAGAMENTO_PROTOCOLO',
' WHERE ID_PROTOCOLO = :P10_ID_PROTOCOLO'))
,p_plug_comment=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT PRES.RAZAO_SOCIAL,',
'       PRES.NOME_ESPECIALIDADE ESPECIALIDADE,',
'       ENDERECO || '' '' || BAIRRO || '' '' || CIDADE || '' '' || UF ENDERECO,',
'       FNC_MASCARA_MONETARIA(PRES.VLR_RMS) VALOR_RMS,',
'       FNC_MASCARA_MONETARIA(PRES.VLR_PARTICULAR) VALOR_PARTICULAR,',
'       DATA_DISPONIVEL,',
'       HORARIO_DISPONIVEL,',
'       INFORMACOES_ADICIONAIS,',
'       '''' SELECIONAR,',
'       '''' REJEITAR,',
'        PRTR.ID_PROTOCOLO',
'  FROM VW_CRM_PRESTADOR          PRES,',
'       CRM_TRANSACAO_PRESTADORES TRPR,',
'       CRM_PROTOCOLO_TRANSACAO   PRTR',
' WHERE PRTR.ID_PROTOCOLO_TRANSACAO = TRPR.ID_PROTOCOLO_TRANSACAO',
'   AND TRPR.ID_PRESTADOR_ESPECIALIDADE = PRES.ID_PRESTADOR_ESPECIALIDADE',
'   AND PRTR.ID_PROTOCOLO = :P10_ID_PROTOCOLO',
' ORDER BY TRPR.ID_TRANSACAO_PRESTADORES DESC,',
'          PRES.RAZAO_SOCIAL,',
'          PRES.ID_ESPECIALIDADE'))
);
wwv_flow_imp_page.create_card(
 p_id=>wwv_flow_imp.id(246969401397925524)
,p_region_id=>wwv_flow_imp.id(246969293932925523)
,p_layout_type=>'GRID'
,p_grid_column_count=>2
,p_title_adv_formatting=>false
,p_title_column_name=>'SUBTITLE'
,p_sub_title_adv_formatting=>false
,p_sub_title_column_name=>'TITLE'
,p_body_adv_formatting=>true
,p_body_html_expr=>'&CARD_BODY!RAW.'
,p_second_body_adv_formatting=>false
,p_icon_source_type=>'STATIC_CLASS'
,p_icon_css_classes=>'fa-hospital-o'
,p_icon_position=>'START'
,p_media_adv_formatting=>false
,p_pk1_column_name=>'CARD_PRIMARY_KEY'
,p_pk2_column_name=>'CARD_SECONDARY_KEY'
);
wwv_flow_imp_page.create_card_action(
 p_id=>wwv_flow_imp.id(246969487063925525)
,p_card_id=>wwv_flow_imp.id(246969401397925524)
,p_action_type=>'BUTTON'
,p_position=>'PRIMARY'
,p_display_sequence=>10
,p_label=>'Rejeitar'
,p_link_target_type=>'REDIRECT_PAGE'
,p_link_target=>'f?p=&APP_ID.:90:&SESSION.::&DEBUG.:90:P90_ID_PROTOCOLO,P90_MOVIMENTO,P90_ID_TRANSACAO_PRESTADOR,P90_STATUS,P90_ID_PRESTADOR:&CARD_SECONDARY_KEY.,R,&CARD_PRIMARY_KEY.,C,&ID_PRESTADOR.'
,p_button_display_type=>'TEXT_WITH_ICON'
,p_icon_css_classes=>'fa-times-square'
,p_action_css_classes=>'t-Button--danger t-Button--simple'
,p_is_hot=>false
);
wwv_flow_imp_page.create_card_action(
 p_id=>wwv_flow_imp.id(246969565056925526)
,p_card_id=>wwv_flow_imp.id(246969401397925524)
,p_action_type=>'BUTTON'
,p_position=>'SECONDARY'
,p_display_sequence=>20
,p_label=>'&P10_BUTTON_NAME.'
,p_link_target_type=>'REDIRECT_PAGE'
,p_link_target=>'f?p=&APP_ID.:90:&SESSION.::&DEBUG.:90:P90_ID_PROTOCOLO,P90_MOVIMENTO,P90_ID_TRANSACAO_PRESTADOR:&CARD_SECONDARY_KEY.,A,&CARD_PRIMARY_KEY.'
,p_button_display_type=>'TEXT_WITH_ICON'
,p_icon_css_classes=>'fa-check'
,p_is_hot=>true
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(720422082328207561)
,p_plug_name=>unistr('Informa\00E7\00F5es')
,p_parent_plug_id=>wwv_flow_imp.id(137271502889439113)
,p_region_template_options=>'#DEFAULT#:t-Region--textContent:t-Region--scrollBody:margin-left-md:margin-right-md'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>10
,p_plug_display_point=>'SUB_REGIONS'
,p_location=>null
,p_plug_display_condition_type=>'EXISTS'
,p_plug_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT 1',
'  FROM CRM_PROTOCOLO',
' WHERE ID_PROTOCOLO  = :P10_ID_PROTOCOLO',
'   AND ID_CRM_STATUS = 4'))
,p_plug_footer=>'<br>'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(246968498323925515)
,p_plug_name=>'INFORMACAO_PAGAMENTO'
,p_parent_plug_id=>wwv_flow_imp.id(720422082328207561)
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(401048254937715723)
,p_plug_display_sequence=>180
,p_plug_item_display_point=>'BELOW'
,p_location=>null
,p_plug_display_condition_type=>'NOT_EXISTS'
,p_plug_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT 1',
'  FROM RMS_COPART_PAGAMENTO_PROTOCOLO',
' WHERE ID_PROTOCOLO = :P10_ID_PROTOCOLO'))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(507927916000248124)
,p_plug_name=>'Forma de pagamento'
,p_parent_plug_id=>wwv_flow_imp.id(720422082328207561)
,p_region_template_options=>'#DEFAULT#:t-Region--stacked:t-Region--scrollBody:margin-top-md:margin-left-md:margin-right-md'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>20
,p_plug_display_point=>'SUB_REGIONS'
,p_location=>null
,p_plug_display_condition_type=>'FUNCTION_BODY'
,p_plug_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
' V_VALIDA NUMBER;',
'',
'BEGIN',
' ',
' SELECT COUNT(1)',
'   INTO V_VALIDA',
'   FROM CRM_PROTOCOLO_PAGAMENTO PRPG',
'  WHERE PRPG.ID_PROTOCOLO = :P10_ID_PROTOCOLO',
'    AND ((PRPG.TIPO         = ''L'' AND PRPG.STATUS       = ''N'') OR (PRPG.TIPO         = ''S'' AND PRPG.STATUS       = ''S''));',
'',
'    IF :GLOBAL_GATEWAY_PAGTO = 1 AND V_VALIDA = 0 THEN',
'     RETURN TRUE;',
'    END IF;',
'',
'END;'))
,p_plug_display_when_cond2=>'PLSQL'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(507928630848248131)
,p_plug_name=>'Pagamento'
,p_parent_plug_id=>wwv_flow_imp.id(720422082328207561)
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(401073818017715736)
,p_plug_display_sequence=>10
,p_plug_display_point=>'SUB_REGIONS'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
unistr('SELECT DECODE(PRPG.TIPO, ''L'', ''PAGAMENTO SER\00C1 EFETUADO NO LOCAL'', ''S'', ''PAGO PELO SITE'') FORMA_PAGAMENTO'),
',      CASE',
'        WHEN PRPG.TIPO = ''L'' AND PRPG.STATUS = ''N''',
'          THEN',
unistr('            ''PAGAMENTO SER\00C1 EFETUADO NO LOCAL DO AGENDAMENTO'' '),
'        WHEN PRPG.TIPO = ''S'' AND PRPG.STATUS != ''S''',
'          THEN',
unistr('            ''PAGAMENTO N\00C3O APROVADO'''),
'        WHEN PRPG.TIPO = ''S'' AND PRPG.STATUS = ''S''',
'          THEN',
'            ''PAGAMENTO APROVADO''',
unistr('       END AS SITUA\00C7\00C3O'),
',      CASE',
'        WHEN PRPG.TIPO = ''S'' AND PRPG.STATUS = ''S''  ',
'         THEN',
'            ''<a href="''||PRPG.URL_FATURA||''" target="_blank""> <span class="fa fa-download"></span> </a>'' ',
'       ELSE',
'         ''''',
'       END AS URL',
'  FROM CRM_PROTOCOLO_PAGAMENTO PRPG',
' WHERE PRPG.ID_PROTOCOLO = :P10_ID_PROTOCOLO',
'   AND ((PRPG.TIPO         = ''L'' AND PRPG.STATUS       = ''N'') OR (PRPG.TIPO         = ''S'' AND PRPG.STATUS       = ''S''))'))
,p_plug_source_type=>'NATIVE_IR'
,p_plug_display_condition_type=>'EXISTS'
,p_plug_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT *',
'  FROM CRM_PROTOCOLO_PAGAMENTO PRPG',
' WHERE PRPG.ID_PROTOCOLO = :P10_ID_PROTOCOLO',
'   AND ((PRPG.TIPO         = ''L'' AND PRPG.STATUS       = ''N'') OR (PRPG.TIPO         = ''S'' AND PRPG.STATUS       = ''S''))'))
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'MILLIMETERS'
,p_prn_paper_size=>'A4'
,p_prn_width=>297
,p_prn_height=>210
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header=>'Pagamento'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(507928759037248132)
,p_max_row_count=>'1000000'
,p_show_search_bar=>'N'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'N'
,p_enable_mail_download=>'N'
,p_owner=>'AGOBI'
,p_internal_uid=>388796325834205949
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(187465722914117870)
,p_db_column_name=>'FORMA_PAGAMENTO'
,p_display_order=>10
,p_column_identifier=>'A'
,p_column_label=>'Forma Pagamento'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(187466056162117871)
,p_db_column_name=>unistr('SITUA\00C7\00C3O')
,p_display_order=>20
,p_column_identifier=>'B'
,p_column_label=>unistr('Situa\00E7\00E3o')
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(187466494879117871)
,p_db_column_name=>'URL'
,p_display_order=>30
,p_column_identifier=>'C'
,p_column_label=>'Comprovante'
,p_column_type=>'STRING'
,p_display_text_as=>'WITHOUT_MODIFICATION'
,p_column_alignment=>'CENTER'
,p_format_mask=>'PCT_GRAPH:::'
,p_display_condition_type=>'EXISTS'
,p_display_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT *',
'  FROM CRM_PROTOCOLO_PAGAMENTO PRPG',
' WHERE PRPG.ID_PROTOCOLO = :P10_ID_PROTOCOLO',
'   AND PRPG.STATUS       = ''S''',
'   AND PRPG.URL_FATURA IS NOT NULL'))
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(510520480945053092)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'556839'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>unistr('FORMA_PAGAMENTO:SITUA\00C7\00C3O:URL')
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(652652366299796235)
,p_name=>'Documentos anexados'
,p_parent_plug_id=>wwv_flow_imp.id(720422082328207561)
,p_template=>wwv_flow_imp.id(401075721993715737)
,p_display_sequence=>30
,p_region_template_options=>'#DEFAULT#:t-Region--noBorder:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-Report--stretch:t-Report--altRowsDefault:t-Report--rowHighlight'
,p_display_point=>'SUB_REGIONS'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT  ID_ARQUIVO,',
'        DESCRICAO_ARQUIVO NOME_ARQUIVO,',
'        sys.dbms_lob.getlength(ARQUIVO) ARQUIVO        ',
'FROM    CRM_ARQUIVO',
'  WHERE ID_PROTOCOLO_TRANSACAO IN (SELECT ID_PROTOCOLO_TRANSACAO ',
'                                     FROM CRM_PROTOCOLO_TRANSACAO ',
'                                    WHERE ID_PROTOCOLO = :P10_ID_PROTOCOLO',
'                                  )'))
,p_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT  1      ',
'FROM    CRM_ARQUIVO',
'  WHERE ID_PROTOCOLO_TRANSACAO IN (SELECT ID_PROTOCOLO_TRANSACAO ',
'                                     FROM CRM_PROTOCOLO_TRANSACAO ',
'                                    WHERE ID_PROTOCOLO = :P10_ID_PROTOCOLO',
'                                  )'))
,p_display_condition_type=>'EXISTS'
,p_ajax_enabled=>'Y'
,p_lazy_loading=>false
,p_query_row_template=>wwv_flow_imp.id(401104597576715756)
,p_query_num_rows=>15
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(187467447236117879)
,p_query_column_id=>1
,p_column_alias=>'ID_ARQUIVO'
,p_column_display_sequence=>1
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(187467866469117879)
,p_query_column_id=>2
,p_column_alias=>'NOME_ARQUIVO'
,p_column_display_sequence=>2
,p_column_heading=>'Nome Arquivo'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(187468246301117880)
,p_query_column_id=>3
,p_column_alias=>'ARQUIVO'
,p_column_display_sequence=>3
,p_column_heading=>'Baixar Arquivo'
,p_column_format=>'DOWNLOAD:CRM_ARQUIVO:ARQUIVO:ID_ARQUIVO::MIMETYPE:NOME_ARQUIVO:::attachment:<span class="fa fa-download-alt" aria-hidden="true"></span>:'
,p_column_alignment=>'CENTER'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(137271553149439114)
,p_plug_name=>'PAYWALL'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(401048254937715723)
,p_plug_display_sequence=>50
,p_plug_item_display_point=>'BELOW'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<script src="https://cdn.lordicon.com/lordicon.js"></script>',
'<div align="center">',
'    <h1> Pagamento pendente </h1>',
'    <lord-icon',
'        src="https://cdn.lordicon.com/khheayfj.json"',
'        trigger="loop"',
'        delay="2000"',
'        colors="primary:#2f2f30,secondary:#911710"',
'        style="width:250px;height:250px">',
'    </lord-icon>',
unistr('    <h2> Clique no bot\00E3o abaixo para seguir com o pagamento. </h2>'),
'</div>'))
,p_plug_display_condition_type=>'EXISTS'
,p_plug_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT 1',
'  FROM RMS_COPART_PAGAMENTO_PROTOCOLO PAG',
' WHERE PAG.STATUS                  = ''P''',
'   AND PAG.ID_CLIENTE_BENEFICIARIO = :GLOBAL_ID_CLIENTE_BENEFICIARIO',
'   AND PAG.ID_PROTOCOLO            = :P10_ID_PROTOCOLO'))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(137271649062439115)
,p_plug_name=>unistr('BOT\00C3O')
,p_parent_plug_id=>wwv_flow_imp.id(137271553149439114)
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(401048254937715723)
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'BELOW'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<br>',
'<br>',
'<br>'))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(761237574705789313)
,p_plug_name=>'Botton'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(401049327609715723)
,p_plug_display_sequence=>20
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_display_point=>'REGION_POSITION_03'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(183276945548206287)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(720422082328207561)
,p_button_name=>'IMPRIMIR_GUIA'
,p_button_action=>'DEFINED_BY_DA'
,p_button_template_options=>'#DEFAULT#:t-Button--iconLeft:t-Button--gapTop:t-Button--gapBottom'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'Imprimir guia'
,p_button_position=>'BELOW_BOX'
,p_button_alignment=>'RIGHT'
,p_warn_on_unsaved_changes=>null
,p_button_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT 1',
'  FROM DUAL',
' WHERE :P10_DATA_SOLICITACAO IS NOT NULL',
'   AND PKG_RMS_COPART.FNC_REDE_CREDENCIADA(:GLOBAL_ID_CONTRATO_PLANO) = 1'))
,p_button_condition_type=>'EXISTS'
,p_icon_css_classes=>'fa-print'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(187469000517117881)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(761237574705789313)
,p_button_name=>'VOLTAR'
,p_button_action=>'DEFINED_BY_DA'
,p_button_template_options=>'#DEFAULT#:t-Button--simple:t-Button--iconLeft:t-Button--hoverIconPush'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Voltar'
,p_button_position=>'BELOW_BOX'
,p_button_alignment=>'LEFT'
,p_warn_on_unsaved_changes=>null
,p_icon_css_classes=>'fa-arrow-left'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(246967041800925501)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(720422082328207561)
,p_button_name=>'IMPRIMIR_GUIA_COPART'
,p_button_action=>'DEFINED_BY_DA'
,p_button_template_options=>'#DEFAULT#:t-Button--iconLeft:t-Button--gapTop:t-Button--gapBottom'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'Imprimir guia'
,p_button_position=>'BELOW_BOX'
,p_button_alignment=>'RIGHT'
,p_warn_on_unsaved_changes=>null
,p_button_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT 1',
'  FROM DUAL',
' WHERE :P10_DATA_SOLICITACAO IS NOT NULL',
'   AND PKG_RMS_COPART.FNC_REDE_CREDENCIADA(:GLOBAL_ID_CONTRATO_PLANO) = 2'))
,p_button_condition_type=>'EXISTS'
,p_icon_css_classes=>'fa-print'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(137271764567439116)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(137271649062439115)
,p_button_name=>'PAGAMENTO'
,p_button_action=>'REDIRECT_APP'
,p_button_template_options=>'#DEFAULT#:t-Button--large:t-Button--danger:t-Button--iconRight:t-Button--gapTop:t-Button--gapBottom'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Realizar Pagamento'
,p_button_redirect_url=>'f?p=270:12:&SESSION.::&DEBUG.::P12_ID_PROTOCOLO,P_ID_BENEFICIARIO,P_COR_1,P_COR_2,P_COR_3,P_COR_4,P_APP_ID:&P10_ID_PROTOCOLO.,&GLOBAL_ID_CLIENTE_BENEFICIARIO.,ce1c1c,3f3f40,f6f8fa,f6f8fa,130'
,p_icon_css_classes=>'fa-dollar'
,p_grid_column_css_classes=>'t-botao-centralizar'
,p_grid_new_row=>'Y'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(187463758207117865)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(507927916000248124)
,p_button_name=>'btn_nao_pagto'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--large:t-Button--primary:t-Button--simple:t-Button--stretch:t-Button--gapTop:t-Button--gapBottom'
,p_button_template_id=>wwv_flow_imp.id(401137767114715783)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Pagar no local'
,p_grid_new_row=>'N'
,p_grid_new_column=>'Y'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(187464139799117865)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(507927916000248124)
,p_button_name=>'btn_pagto'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--large:t-Button--stretch:t-Button--gapTop:t-Button--gapBottom'
,p_button_template_id=>wwv_flow_imp.id(401137767114715783)
,p_button_image_alt=>'Pagar pelo site *'
,p_button_redirect_url=>'f?p=&APP_ID.:57:&SESSION.::&DEBUG.::P57_ID_PROTOCOLO,P57_VALOR:&P10_ID_PROTOCOLO.,&P10_VALOR.'
,p_grid_new_row=>'N'
,p_grid_new_column=>'Y'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(187453559082117844)
,p_button_sequence=>150
,p_button_plug_id=>wwv_flow_imp.id(720422082328207561)
,p_button_name=>'como'
,p_button_action=>'REDIRECT_URL'
,p_button_template_options=>'#DEFAULT#:t-Button--large:t-Button--link:t-Button--iconLeft:t-Button--gapLeft:t-Button--gapTop'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'Como chegar?'
,p_button_redirect_url=>'javascript:abrirLink()'
,p_button_condition=>'P_LATITUDE_BUSCA'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_icon_css_classes=>'fa-map-marker'
,p_grid_new_row=>'N'
,p_grid_new_column=>'Y'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(187453954118117845)
,p_button_sequence=>160
,p_button_plug_id=>wwv_flow_imp.id(720422082328207561)
,p_button_name=>'uber'
,p_button_static_id=>'btnUber'
,p_button_action=>'REDIRECT_URL'
,p_button_template_options=>'#DEFAULT#:t-Button--large:t-Button--gapTop'
,p_button_template_id=>wwv_flow_imp.id(401137767114715783)
,p_button_image_alt=>'Chamar Uber'
,p_button_redirect_url=>'javascript:callUber()'
,p_grid_new_row=>'N'
,p_grid_new_column=>'Y'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(187475666937117893)
,p_branch_name=>'openModal'
,p_branch_action=>'f?p=&APP_ID.:4:&SESSION.::&DEBUG.:RP,4:P4_ID_PRESTADOR,P4_ID_ESPECIALIDADE:&P10_ID_PRESTADOR.,&P10_ID_ESPECIALIDADE.&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>10
,p_branch_condition_type=>'REQUEST_EQUALS_CONDITION'
,p_branch_condition=>'openModal'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(187475319558117893)
,p_branch_name=>'Go to Page 6'
,p_branch_action=>'f?p=&APP_ID.:6:&SESSION.::&DEBUG.:::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>20
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(133423139916150909)
,p_name=>'P10_ID_TIPO_SOLICITACAO'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(720422082328207561)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(133423278373150910)
,p_name=>'P10_COMENTARIO_PRESTADOR'
,p_item_sequence=>210
,p_item_plug_id=>wwv_flow_imp.id(720422082328207561)
,p_prompt=>unistr('Informa\00E7\00F5es Adicionais:')
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(140674626668140598)
,p_name=>'P10_BUTTON_NAME'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(267380495208893900)
,p_use_cache_before_default=>'NO'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    IF :P10_ID_TIPO_SOLICITACAO IN (41,42) THEN',
unistr('        RETURN ''Aceitar Or\00E7amento'';'),
'    ELSE',
'        RETURN ''Confirmar'';',
'    END IF;',
'END;'))
,p_source_type=>'FUNCTION_BODY'
,p_source_language=>'PLSQL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(187454363686117851)
,p_name=>'P10_DSP_RAZAO_SOCIAL'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(720422082328207561)
,p_prompt=>'Rede credenciada'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_template_options=>'#DEFAULT#'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(187454796747117852)
,p_name=>'P10_DSP_ESPECIALIDADE'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(720422082328207561)
,p_prompt=>'Especialidade'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_colspan=>6
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_template_options=>'#DEFAULT#'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(187455219427117853)
,p_name=>'P10_ACESSIBILIDADE'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(720422082328207561)
,p_prompt=>'Acessibilidade?'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_colspan=>2
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_template_options=>'#DEFAULT#'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(187455561240117853)
,p_name=>'P10_ESTACIONAMENTO'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(720422082328207561)
,p_prompt=>'Estacionamento?'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_colspan=>2
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_template_options=>'#DEFAULT#'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'N',
  'show_line_breaks', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(187455935935117853)
,p_name=>'P10_REALIZA_EXAME'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(720422082328207561)
,p_prompt=>'Realiza exames no Local?'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_colspan=>2
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_template_options=>'#DEFAULT#'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(187456366332117854)
,p_name=>'P10_PROTOCOLO'
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(720422082328207561)
,p_use_cache_before_default=>'NO'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT NUM_PROTOCOLO',
'  FROM BNF_PROTOCOLO',
' WHERE ID = :P10_ID_PROTOCOLO'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(187456820075117854)
,p_name=>'P10_ID_PROTOCOLO'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(448419884746949256)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(187457165531117854)
,p_name=>'P10_COMO'
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_imp.id(720422082328207561)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(187457602841117854)
,p_name=>'P10_UBERLINK'
,p_item_sequence=>90
,p_item_plug_id=>wwv_flow_imp.id(720422082328207561)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(187457992871117855)
,p_name=>'P10_DSP_CATEGORIA_ESPECIALIDADE'
,p_item_sequence=>100
,p_item_plug_id=>wwv_flow_imp.id(720422082328207561)
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ESCA.DESCRICAO',
'  FROM RMS_ESPECIALIDADE           ESPE,',
'       RMS_ESPECIALIDADE_CATEGORIA ESCA',
' WHERE ESCA.ID = ESPE.ID_ESPECIALIDADE_CATEGORIA',
'   AND ESPE.ID = :P9_ID_ESPECIALIDADE'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(187458429217117855)
,p_name=>'P10_NUMERO_PROTOCOLO'
,p_item_sequence=>110
,p_item_plug_id=>wwv_flow_imp.id(720422082328207561)
,p_prompt=>unistr('N\00FAmero do protocolo')
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_template_options=>'#DEFAULT#'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(187458814558117855)
,p_name=>'P10_STATUS'
,p_item_sequence=>120
,p_item_plug_id=>wwv_flow_imp.id(720422082328207561)
,p_prompt=>'Status'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_template_options=>'#DEFAULT#'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(187459203646117856)
,p_name=>'P10_DATA_SOLICITACAO'
,p_item_sequence=>130
,p_item_plug_id=>wwv_flow_imp.id(720422082328207561)
,p_prompt=>'Data confirmada'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_template_options=>'#DEFAULT#'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(187459545263117856)
,p_name=>'P10_ENDERECO'
,p_item_sequence=>140
,p_item_plug_id=>wwv_flow_imp.id(720422082328207561)
,p_prompt=>unistr('Endere\00E7o')
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_colspan=>8
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_template_options=>'#DEFAULT#'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(187459939849117856)
,p_name=>'P10_FORMA_PGTO'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(246968498323925515)
,p_prompt=>'Formas de pagamento do prestador:'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_display_when=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT 1',
'  FROM VW_AGENDAMENTOS_PORTAL',
' WHERE idprotocolo = :P10_PROTOCOLO'))
,p_display_when_type=>'EXISTS'
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_template_options=>'#DEFAULT#'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(187460400842117856)
,p_name=>'P10_DSP_VALOR_COMUM'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(246968498323925515)
,p_prompt=>'Valor Particular'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_colspan=>4
,p_grid_column=>4
,p_display_when=>'P10_ID_TIPO_SOLICITACAO'
,p_display_when2=>'25'
,p_display_when_type=>'VAL_OF_ITEM_IN_COND_NOT_EQ_COND2'
,p_field_template=>wwv_flow_imp.id(401136623207715780)
,p_item_template_options=>'#DEFAULT#:margin-top-md:margin-bottom-md'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(187460756390117857)
,p_name=>'P10_DSP_VALOR_REDEMAIS'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(246968498323925515)
,p_prompt=>'Valor RMS:'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_display_when=>'P10_ID_TIPO_SOLICITACAO'
,p_display_when2=>'25'
,p_display_when_type=>'VAL_OF_ITEM_IN_COND_NOT_EQ_COND2'
,p_field_template=>wwv_flow_imp.id(401136623207715780)
,p_item_template_options=>'#DEFAULT#:margin-top-md'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(187464627433117866)
,p_name=>'P10_VALOR'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(507927916000248124)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(187464939667117866)
,p_name=>'P10_INFO_PAGTO'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(507927916000248124)
,p_source=>unistr('*O pagamento online poder\00E1 ser realizado somente at\00E9 o prazo de 24 horas da data agendada para consulta.')
,p_source_type=>'STATIC'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_field_template=>wwv_flow_imp.id(401136623207715780)
,p_item_template_options=>'#DEFAULT#'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(187470924324117888)
,p_name=>'AD_VOLTAR'
,p_event_sequence=>10
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_imp.id(187469000517117881)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'click'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(187471398847117889)
,p_event_id=>wwv_flow_imp.id(187470924324117888)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_DIALOG_CLOSE'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(187471742965117890)
,p_name=>'AD_ESCONDE_INFOS'
,p_event_sequence=>20
,p_condition_element=>'P10_DSP_RAZAO_SOCIAL'
,p_triggering_condition_type=>'NULL'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'ready'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(187472281553117890)
,p_event_id=>wwv_flow_imp.id(187471742965117890)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(507928630848248131)
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(187472799580117890)
,p_event_id=>wwv_flow_imp.id(187471742965117890)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(507927916000248124)
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(187473282826117890)
,p_event_id=>wwv_flow_imp.id(187471742965117890)
,p_event_result=>'TRUE'
,p_action_sequence=>30
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P10_DSP_VALOR_REDEMAIS,P10_DSP_VALOR_COMUM'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(187473740850117891)
,p_event_id=>wwv_flow_imp.id(187471742965117890)
,p_event_result=>'TRUE'
,p_action_sequence=>40
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'BUTTON'
,p_affected_button_id=>wwv_flow_imp.id(187453559082117844)
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(187474246839117891)
,p_event_id=>wwv_flow_imp.id(187471742965117890)
,p_event_result=>'TRUE'
,p_action_sequence=>50
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'BUTTON'
,p_affected_button_id=>wwv_flow_imp.id(187453954118117845)
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(187474807609117892)
,p_event_id=>wwv_flow_imp.id(187471742965117890)
,p_event_result=>'TRUE'
,p_action_sequence=>60
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P10_DSP_RAZAO_SOCIAL,P10_ACESSIBILIDADE,P10_ESTACIONAMENTO,P10_REALIZA_EXAME,P10_DATA_SOLICITACAO,P10_ENDERECO'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(183277069545206288)
,p_name=>'AD_IMPRESSAO'
,p_event_sequence=>30
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_imp.id(183276945548206287)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'click'
,p_display_when_type=>'ITEM_IS_NOT_NULL'
,p_display_when_cond=>'P10_ID_PROTOCOLO'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(183277214706206289)
,p_event_id=>wwv_flow_imp.id(183277069545206288)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attribute_01=>'window.open(''/ords/rmsown/rmsUtil/download?PID=''+&P10_ID_PROTOCOLO.+''&PTIPO=IMPRESSAOGUIA'', ''_blank'');'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(183277285224206290)
,p_event_id=>wwv_flow_imp.id(183277069545206288)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_SUBMIT_PAGE'
,p_attribute_02=>'Y'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(246967180025925502)
,p_name=>'AD_IMPRESSAO_COPART'
,p_event_sequence=>40
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_imp.id(246967041800925501)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'click'
,p_display_when_type=>'ITEM_IS_NOT_NULL'
,p_display_when_cond=>'P10_ID_PROTOCOLO'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(246967321032925503)
,p_event_id=>wwv_flow_imp.id(246967180025925502)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attribute_01=>'window.open(''/ords/rmsown/copart/guia?ID_PROTOCOLO=&P10_ID_PROTOCOLO.'', ''_blank'');'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(246967429243925504)
,p_event_id=>wwv_flow_imp.id(246967180025925502)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_SUBMIT_PAGE'
,p_attribute_02=>'Y'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(187470485380117887)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_CLOSE_WINDOW'
,p_process_name=>'PRC_CLOSE_DIALOG'
,p_attribute_02=>'N'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(586840202819244563)
,p_internal_uid=>68338052177075704
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(187469701808117886)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'PRC_PAGTO_LOCAL'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'V_EXISTE NUMBER;',
'',
'BEGIN',
'  SELECT COUNT(*) INTO V_EXISTE',
'    FROM CRM_PROTOCOLO_PAGAMENTO PRPG',
'   WHERE PRPG.ID_PROTOCOLO = :P10_ID_PROTOCOLO;',
' --',
'  IF V_EXISTE = 0',
'   THEN',
'    INSERT INTO CRM_PROTOCOLO_PAGAMENTO (ID_PROTOCOLO, TIPO, STATUS, DATA, USUARIO) ',
'        VALUES (:P10_ID_PROTOCOLO, ''L'', ''N'', SYSDATE, :GLOBAL_APP_USER);',
'   END IF;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(187463758207117865)
,p_process_success_message=>'Pagamento Atualizado!'
,p_internal_uid=>68337268605075703
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(187470099208117886)
,p_process_sequence=>20
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'PRC_CARREGA_DADOS_PROTOCOLO'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'',
'VPRESTADOR NUMBER;',
'',
'BEGIN',
'    SELECT PORT.NUMEROPROTOCOLO,',
'           PORT.STATUS,',
'           CASE ',
'            WHEN PORT.DATACONFIRMADA IS NOT NULL THEN',
'                TO_CHAR(PORT.DATACONFIRMADA,''DD/MM/YYYY'') || '' '' || PORT.HORACONFIRMADA ',
'            ELSE',
'                NULL',
'            END DATA_SOLICITACAO,',
'           PORT.ESPECIALIDADE,',
'           ''R$ ''||PORT.valorclinicaredemais                                        DSP_VALOR_REDEMAIS,',
'           ''R$ ''||PORT.valorclinica                                                DSP_VALOR_COMUM,',
'           prestadorCompleto                                                       DSP_RAZAO_SOCIAL,',
'           PORT.enderecoPrestador||'',''||PORT.numeroPrestador||'' ''||PORT.complementoPrestador||'' - ''||PORT.bairroPrestador||'' - ''||PORT.cidadePrestador||'' - ''||PORT.estadoPrestador ENDERECO,',
'           PORT.DESCRICAO_FORMA_PAGAMENTO                                          FORMA_PGTO,',
'           PORT.ACESSIBILIDADE,',
'           PORT.ESTACIONAMENTO,',
'           PORT.REALIZA_EXAME,',
'           --TO_NUMBER(PORT.valorclinicaredemais),',
'           valorclinicaredemais,',
'           PKG_GEOLOCALIZACAO.FNC_GERA_LINK_UBER (''S'', PORT.IDPRESTADORCONFIRMADO),',
'           PORT.IDTIPOSOLICITACAO,',
'           COMENTARIO_PRESTADOR',
'      INTO :P10_NUMERO_PROTOCOLO,',
'           :P10_STATUS,',
'           :P10_DATA_SOLICITACAO,',
'           :P10_DSP_ESPECIALIDADE,',
'           :P10_DSP_VALOR_REDEMAIS,',
'           :P10_DSP_VALOR_COMUM,',
'           :P10_DSP_RAZAO_SOCIAL,',
'           :P10_ENDERECO,',
'           :P10_FORMA_PGTO,',
'           :P10_ACESSIBILIDADE,',
'           :P10_ESTACIONAMENTO,',
'           :P10_REALIZA_EXAME,',
'           :P10_VALOR,',
'           :P10_UBERLINK,',
'           :P10_ID_TIPO_SOLICITACAO,',
'           :P10_COMENTARIO_PRESTADOR',
'      FROM VW_AGENDAMENTOS_PORTAL PORT',
'     WHERE PORT.IDPROTOCOLO = :P10_ID_PROTOCOLO;',
'--',
' BEGIN',
' --',
'  SELECT ''https://www.google.com/maps/dir/'' || nvl(replace(:P_LATITUDE_BUSCA,'','',''.'') || '','' ||replace(:P_LONGITUDE_BUSCA,'','',''.''), :P_ENDERECO ) || ''/'' ||',
'               nvl(replace(V.latitude,'','',''.'') || '','' || replace(V.longitude,'','',''.'') , lower(replace((V.LOGRADOURO || '','' || V.NUMERO || '','' ||V.CIDADE || '','' || UF),'' '',''+'' ))) INTO :P10_COMO',
'    FROM VW_AGENDAMENTOS_PORTAL VW, RMS_PRESTADOR V',
'   WHERE  V.ID = VW.IDPRESTADORCONFIRMADO',
'     AND VW.IDPROTOCOLO =  :P10_ID_PROTOCOLO;',
' --',
'  EXCEPTION WHEN OTHERS THEN',
'   :P10_COMO := NULL;',
'  END;',
'--',
'EXCEPTION WHEN OTHERS THEN',
' RAISE_APPLICATION_ERROR(-20001,''Erro ao carregar dados do Protocolo -> ''||:P10_ID_PROTOCOLO||''. Erro: ''||SQLERRM);',
'END;',
'',
''))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>68337666005075703
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(187469341661117886)
,p_process_sequence=>30
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'PRC_ATUALIZA_NOTIFICACAO'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
' V_VALIDA_VISTO NUMBER;',
'BEGIN',
'  SELECT COUNT(1)',
'    INTO V_VALIDA_VISTO',
'   FROM VW_AGENDAMENTOS_PORTAL',
'   WHERE IDPROTOCOLO = :P10_ID_PROTOCOLO',
'     AND VISTO_PORTAL = 1;',
unistr('  -- QUANDO A NOTIFICA\00C7\00C3O \00C9 VISTA, A FLAG VISTO_PORTAL RECCEBE 1'),
'  IF V_VALIDA_VISTO = 0 THEN',
'    UPDATE CRM_PROTOCOLO_TRANSACAO',
'       SET VISTO_PORTAL = 1,',
'           DATA_VISTO_PORTAL = localtimestamp',
'     WHERE ID_PROTOCOLO_TRANSACAO = (SELECT ID_PROTOCOLO_TRANSACAO',
'                                       FROM VW_AGENDAMENTOS_PORTAL',
'                                      WHERE IDPROTOCOLO = :P10_ID_PROTOCOLO);',
'   END IF;',
'',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>68336908458075703
);
wwv_flow_imp.component_end;
end;
/
