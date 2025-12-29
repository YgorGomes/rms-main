prompt --application/pages/page_00094
begin
--   Manifest
--     PAGE: 00094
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
 p_id=>94
,p_name=>'BKP_PAG_10_AGENDAMENTO'
,p_alias=>'BKP-PAG-10-AGENDAMENTO'
,p_page_mode=>'MODAL'
,p_step_title=>'BKP_PAG_10_AGENDAMENTO'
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
'}'))
,p_step_template=>wwv_flow_imp.id(251255879017003865)
,p_page_template_options=>'#DEFAULT#'
,p_dialog_width=>'1200'
,p_dialog_chained=>'N'
,p_page_component_map=>'23'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(280257732137776825)
,p_plug_name=>unistr('Confirme seu agendamento, escolha uma op\00E7\00E3o:')
,p_region_template_options=>'#DEFAULT#:t-Region--stacked:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>10
,p_location=>null
,p_plug_display_condition_type=>'EXISTS'
,p_plug_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT 1',
'  FROM VW_CRM_PRESTADOR          PRES,',
'       CRM_TRANSACAO_PRESTADORES TRPR,',
'       CRM_PROTOCOLO_TRANSACAO   PRTR',
' WHERE PRTR.ID_PROTOCOLO_TRANSACAO = TRPR.ID_PROTOCOLO_TRANSACAO',
'   AND TRPR.ID_PRESTADOR_ESPECIALIDADE = PRES.ID_PRESTADOR_ESPECIALIDADE',
'   AND PRTR.ID_PROTOCOLO = :P94_ID_PROTOCOLO',
'   AND EXISTS (SELECT 1 FROM CRM_PROTOCOLO P',
'                       WHERE PRTR.ID_PROTOCOLO = P.ID_PROTOCOLO',
'                         AND P.ID_CRM_STATUS   = 6)',
'   AND ELEITO IS NULL'))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(249045997839310532)
,p_plug_name=>unistr('Cards - confirma\00E7\00E3o')
,p_parent_plug_id=>wwv_flow_imp.id(280257732137776825)
,p_region_template_options=>'#DEFAULT#:t-Region--removeHeader:t-Region--noUI:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>10
,p_plug_display_point=>'SUB_REGIONS'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT TRPR.ID_TRANSACAO_PRESTADORES CARD_PRIMARY_KEY,',
'       PRTR.ID_PROTOCOLO              card_secondary_key,',
'       ESPE.NOME            TITLE,',
'       CASE WHEN PRSE.ID != 12 THEN PRSE.DESCRICAO || '' '' ||NVL(PRES.NOME_FANTASIA, PRES.RAZAO_SOCIAL)',
'                               ELSE NVL(PRES.NOME_FANTASIA, PRES.RAZAO_SOCIAL)',
'       END                  SUBTITLE,',
'       CASE :P94_ID_TIPO_SOLICITACAO WHEN ''25'' ',
unistr('       THEN ''<b>Endere\00E7o: </b>'' || INITCAP(PRES.LOGRADOURO || '' - '' || PRES.BAIRRO || '' - '' || PRES.CIDADE) || ''/'' || PRES.UF'),
'            || ''<br>''',
unistr('            || ''<b>Data dispon\00EDvel: </b>'' || TO_CHAR(TRPR.DATA_DISPONIVEL, ''DD/MM/YYYY'') || ''<b> Hora: </b>'' || TRPR.HORARIO_DISPONIVEL'),
'            || ''<br>'' ',
unistr('            || ''<b>Informa\00E7\00F5es Adicionais: </b>'' || TRPR.INFORMACOES_ADICIONAIS'),
'        ELSE ',
unistr('         ''<b>Endere\00E7o: </b>'' || INITCAP(PRES.LOGRADOURO || '' - '' || PRES.BAIRRO|| '' - '' || PRES.CIDADE) || ''/'' || PRES.UF'),
'       || ''<br>''',
'       || ''<b>Valor RMS: R$ <span style="color:#00b700">'' || FNC_MASCARA_MONETARIA(PRTR.VALOR_RMS) || ''</span> </b>''',
'       || ''<br>''',
'       || ''<b>Valor comum: </b>R$ '' ||  FNC_MASCARA_MONETARIA(PRTR.VALOR_PARTICULAR)',
'       || ''<br>'' ',
unistr('       || ''<b>Data dispon\00EDvel: </b>'' || TO_CHAR(TRPR.DATA_DISPONIVEL, ''DD/MM/YYYY'') || ''<b> Hora: </b>'' || TRPR.HORARIO_DISPONIVEL'),
'       || ''<br>'' ',
unistr('       || ''<b>Informa\00E7\00F5es Adicionais: </b>'' || TRPR.INFORMACOES_ADICIONAIS'),
'        END card_body,',
'       ''fa-user'' card_icon,',
'       '''' card_badge,          -- badge, can be a small text',
'       '''' card_image',
'  FROM CRM_PROTOCOLO_TRANSACAO     PRTR,',
'       RMS_PRESTADOR               PRES,',
'       RMS_PRESTADOR_ESPECIALIDADE PESP,',
'       RMS_PRESTADOR_SEGMENTO      PRSE,',
'       CRM_PROTOCOLO               PROT,',
'       RMS_ESPECIALIDADE           ESPE,',
'       RMS_ESPECIALIDADE_CATEGORIA ESCA,',
'       CRM_STATUS                  STAT,',
'       RMS_CLIENTE_BENEFICIARIO    CLBE,',
'       CRM_TRANSACAO_PRESTADORES   TRPR',
' WHERE PESP.ID                        = TRPR.ID_PRESTADOR_ESPECIALIDADE',
'   AND PESP.ID_PRESTADOR              = PRES.ID',
'   AND PRTR.ID_PROTOCOLO_TRANSACAO    = TRPR.ID_PROTOCOLO_TRANSACAO',
'   AND ESCA.ID                        = ESPE.ID_ESPECIALIDADE_CATEGORIA',
'   AND STAT.ID_CRM_STATUS             = PROT.ID_CRM_STATUS',
'   AND ESPE.id(+)                     = PROT.ID_ESPECIALIDADE',
'   AND PROT.ID_PROTOCOLO              = PRTR.ID_PROTOCOLO',
'   AND PRSE.ID(+)                     = PRES.ID_PRESTADOR_SEGMENTO',
'   AND CLBE.ID                        = PROT.ID_BENEFICIARIO',
'   AND PRTR.ID_PROTOCOLO              = :P94_ID_PROTOCOLO',
'ORDER BY 1 DESC;'))
,p_lazy_loading=>false
,p_plug_source_type=>'NATIVE_CARDS'
,p_ajax_items_to_submit=>'P94_ID_PROTOCOLO'
,p_plug_query_num_rows_type=>'SCROLL'
,p_show_total_row_count=>false
,p_plug_comment=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT TRPR.ID_TRANSACAO_PRESTADORES CARD_PRIMARY_KEY,',
'       PRTR.ID_PROTOCOLO card_secondary_key,',
'       PRES.NOME_ESPECIALIDADE TITLE,',
'       PRES.RAZAO_SOCIAL SUBTITLE,',
unistr('       ''<b>Endere\00E7o: </b>'' || INITCAP(ENDERECO || '' '' || BAIRRO || '' '' || CIDADE) || ''/'' || UF'),
'       || ''<br>''',
'       || ''<b>Valor RMS: </b>'' || FNC_MASCARA_MONETARIA(PRES.VLR_RMS) ',
'       || ''<br>''',
'       || ''<b>Valor comum: </b>'' || FNC_MASCARA_MONETARIA(PRES.VLR_PARTICULAR)',
'       || ''<br>'' ',
unistr('       || ''<b>Data dispon\00EDvel: </b>'' || TO_CHAR(DATA_DISPONIVEL, ''DD/MM/YYYY'') || ''<b> Hora: </b>'' || HORARIO_DISPONIVEL card_body,'),
'       ''fa-user'' card_icon,',
'       '''' card_badge,          -- badge, can be a small text',
'       '''' card_image,',
'       PRES.ID_PRESTADOR ',
'  FROM VW_CRM_PRESTADOR          PRES,',
'       CRM_TRANSACAO_PRESTADORES TRPR,',
'       CRM_PROTOCOLO_TRANSACAO   PRTR',
' WHERE PRTR.ID_PROTOCOLO_TRANSACAO = TRPR.ID_PROTOCOLO_TRANSACAO',
'   AND TRPR.ID_PRESTADOR_ESPECIALIDADE = PRES.ID_PRESTADOR_ESPECIALIDADE',
'   AND PRTR.ID_PROTOCOLO = :P10_ID_PROTOCOLO',
'   AND ELEITO IS NULL',
' ORDER BY TRPR.ID_TRANSACAO_PRESTADORES DESC,',
'          PRES.RAZAO_SOCIAL,',
'          PRES.ID_ESPECIALIDADE',
'          '))
);
wwv_flow_imp_page.create_card(
 p_id=>wwv_flow_imp.id(134577757446493326)
,p_region_id=>wwv_flow_imp.id(249045997839310532)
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
 p_id=>wwv_flow_imp.id(134578297751493328)
,p_card_id=>wwv_flow_imp.id(134577757446493326)
,p_action_type=>'BUTTON'
,p_position=>'PRIMARY'
,p_display_sequence=>20
,p_label=>'Rejeitar'
,p_link_target_type=>'REDIRECT_PAGE'
,p_link_target=>'f?p=&APP_ID.:90:&SESSION.::&DEBUG.::P90_ID_PROTOCOLO,P90_MOVIMENTO,P90_ID_TRANSACAO_PRESTADOR,P90_STATUS,P90_ID_PRESTADOR:&CARD_SECONDARY_KEY.,R,&CARD_PRIMARY_KEY.,C,&ID_PRESTADOR.'
,p_button_display_type=>'TEXT_WITH_ICON'
,p_icon_css_classes=>'fa-times-square'
,p_action_css_classes=>'t-Button--primary t-Button--simple'
,p_is_hot=>false
);
wwv_flow_imp_page.create_card_action(
 p_id=>wwv_flow_imp.id(134578882787493333)
,p_card_id=>wwv_flow_imp.id(134577757446493326)
,p_action_type=>'BUTTON'
,p_position=>'SECONDARY'
,p_display_sequence=>30
,p_label=>'Confirmar'
,p_link_target_type=>'REDIRECT_PAGE'
,p_link_target=>'f?p=&APP_ID.:90:&SESSION.::&DEBUG.::P90_ID_PROTOCOLO,P90_MOVIMENTO,P90_ID_TRANSACAO_PRESTADOR:&CARD_SECONDARY_KEY.,A,&CARD_PRIMARY_KEY.'
,p_button_display_type=>'TEXT_WITH_ICON'
,p_icon_css_classes=>'fa-check'
,p_is_hot=>true
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(733299319257090486)
,p_plug_name=>unistr('Informa\00E7\00F5es')
,p_region_template_options=>'#DEFAULT#:t-Region--removeHeader js-removeLandmark:t-Region--stacked:t-Region--scrollBody:margin-left-md:margin-right-md'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>20
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_footer=>'<br>'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(520805152929131049)
,p_plug_name=>'Forma de pagamento'
,p_parent_plug_id=>wwv_flow_imp.id(733299319257090486)
,p_region_template_options=>'#DEFAULT#:t-Region--stacked:t-Region--scrollBody:margin-top-md:margin-left-md:margin-right-md'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>20
,p_plug_display_point=>'SUB_REGIONS'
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
'  WHERE PRPG.ID_PROTOCOLO = :P94_ID_PROTOCOLO',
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
 p_id=>wwv_flow_imp.id(520805867777131056)
,p_plug_name=>'Pagamento'
,p_parent_plug_id=>wwv_flow_imp.id(733299319257090486)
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
' WHERE PRPG.ID_PROTOCOLO = :P94_ID_PROTOCOLO',
'   AND ((PRPG.TIPO         = ''L'' AND PRPG.STATUS       = ''N'') OR (PRPG.TIPO         = ''S'' AND PRPG.STATUS       = ''S''))'))
,p_plug_source_type=>'NATIVE_IR'
,p_plug_display_condition_type=>'EXISTS'
,p_plug_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT *',
'  FROM CRM_PROTOCOLO_PAGAMENTO PRPG',
' WHERE PRPG.ID_PROTOCOLO = :P94_ID_PROTOCOLO',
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
 p_id=>wwv_flow_imp.id(520805995966131057)
,p_max_row_count=>'1000000'
,p_show_search_bar=>'N'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'N'
,p_enable_mail_download=>'N'
,p_owner=>'AGOBI'
,p_internal_uid=>401673562763088874
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(134574322841493305)
,p_db_column_name=>'FORMA_PAGAMENTO'
,p_display_order=>10
,p_column_identifier=>'A'
,p_column_label=>'Forma Pagamento'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(134574685878493308)
,p_db_column_name=>unistr('SITUA\00C7\00C3O')
,p_display_order=>20
,p_column_identifier=>'B'
,p_column_label=>unistr('Situa\00E7\00E3o')
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(134574933632493309)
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
' WHERE PRPG.ID_PROTOCOLO = :P94_ID_PROTOCOLO',
'   AND PRPG.STATUS       = ''S''',
'   AND PRPG.URL_FATURA IS NOT NULL'))
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(523397717873936017)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'556839'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>unistr('FORMA_PAGAMENTO:SITUA\00C7\00C3O:URL')
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(665529603228679160)
,p_name=>'Documentos anexados'
,p_parent_plug_id=>wwv_flow_imp.id(733299319257090486)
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
'                                    WHERE ID_PROTOCOLO = :P94_ID_PROTOCOLO',
'                                  )'))
,p_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT  1      ',
'FROM    CRM_ARQUIVO',
'  WHERE ID_PROTOCOLO_TRANSACAO IN (SELECT ID_PROTOCOLO_TRANSACAO ',
'                                     FROM CRM_PROTOCOLO_TRANSACAO ',
'                                    WHERE ID_PROTOCOLO = :P94_ID_PROTOCOLO',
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
 p_id=>wwv_flow_imp.id(134575967882493320)
,p_query_column_id=>1
,p_column_alias=>'ID_ARQUIVO'
,p_column_display_sequence=>1
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(134576367325493321)
,p_query_column_id=>2
,p_column_alias=>'NOME_ARQUIVO'
,p_column_display_sequence=>2
,p_column_heading=>'Nome Arquivo'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(134576777269493322)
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
 p_id=>wwv_flow_imp.id(774114811634672238)
,p_plug_name=>'Botton'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(401049327609715723)
,p_plug_display_sequence=>30
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_display_point=>'REGION_POSITION_03'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(134579776458493335)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(774114811634672238)
,p_button_name=>'VOLTAR'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--simple:t-Button--iconLeft:t-Button--hoverIconPush'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Voltar'
,p_button_position=>'BELOW_BOX'
,p_button_alignment=>'LEFT'
,p_icon_css_classes=>'fa-arrow-left'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(134572340262493295)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(520805152929131049)
,p_button_name=>'btn_nao_pagto'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--large:t-Button--primary:t-Button--simple:t-Button--stretch:t-Button--gapTop:t-Button--gapBottom'
,p_button_template_id=>wwv_flow_imp.id(401137767114715783)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Pagar no local'
,p_button_alignment=>'RIGHT'
,p_grid_new_row=>'N'
,p_grid_new_column=>'Y'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(134572759123493295)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(520805152929131049)
,p_button_name=>'btn_pagto'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--large:t-Button--stretch:t-Button--gapTop:t-Button--gapBottom'
,p_button_template_id=>wwv_flow_imp.id(401137767114715783)
,p_button_image_alt=>'Pagar pelo site *'
,p_button_alignment=>'RIGHT'
,p_button_redirect_url=>'f?p=&APP_ID.:57:&SESSION.::&DEBUG.::P57_ID_PROTOCOLO,P57_VALOR:&P94_ID_PROTOCOLO.,&P94_VALOR.'
,p_grid_new_row=>'N'
,p_grid_new_column=>'Y'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(134563678391493269)
,p_button_sequence=>160
,p_button_plug_id=>wwv_flow_imp.id(733299319257090486)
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
 p_id=>wwv_flow_imp.id(134564056199493275)
,p_button_sequence=>170
,p_button_plug_id=>wwv_flow_imp.id(733299319257090486)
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
 p_id=>wwv_flow_imp.id(134586553318494350)
,p_branch_name=>'openModal'
,p_branch_action=>'f?p=&APP_ID.:4:&SESSION.::&DEBUG.:RP,4:P4_ID_PRESTADOR,P4_ID_ESPECIALIDADE:&P94_ID_PRESTADOR.,&P94_ID_ESPECIALIDADE.&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>10
,p_branch_condition_type=>'REQUEST_EQUALS_CONDITION'
,p_branch_condition=>'openModal'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(134586216152494349)
,p_branch_name=>'Go to Page 6'
,p_branch_action=>'f?p=&APP_ID.:6:&SESSION.::&DEBUG.:::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>20
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(134564480633493279)
,p_name=>'P94_DSP_RAZAO_SOCIAL'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(733299319257090486)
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
 p_id=>wwv_flow_imp.id(134564840322493284)
,p_name=>'P94_DSP_ESPECIALIDADE'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(733299319257090486)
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
 p_id=>wwv_flow_imp.id(134565277888493284)
,p_name=>'P94_ACESSIBILIDADE'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(733299319257090486)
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
 p_id=>wwv_flow_imp.id(134565730812493284)
,p_name=>'P94_ESTACIONAMENTO'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(733299319257090486)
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
 p_id=>wwv_flow_imp.id(134566107701493285)
,p_name=>'P94_REALIZA_EXAME'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(733299319257090486)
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
 p_id=>wwv_flow_imp.id(134566462782493285)
,p_name=>'P94_PROTOCOLO'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(733299319257090486)
,p_use_cache_before_default=>'NO'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT NUM_PROTOCOLO',
'  FROM BNF_PROTOCOLO',
' WHERE ID = :P94_ID_PROTOCOLO'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(134566868267493286)
,p_name=>'P94_ID_PROTOCOLO'
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(733299319257090486)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(134567236699493286)
,p_name=>'P94_ID_TIPO_SOLICITACAO'
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_imp.id(733299319257090486)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(134567681160493287)
,p_name=>'P94_COMO'
,p_item_sequence=>90
,p_item_plug_id=>wwv_flow_imp.id(733299319257090486)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(134568101507493287)
,p_name=>'P94_UBERLINK'
,p_item_sequence=>100
,p_item_plug_id=>wwv_flow_imp.id(733299319257090486)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(134568528306493287)
,p_name=>'P94_DSP_CATEGORIA_ESPECIALIDADE'
,p_item_sequence=>110
,p_item_plug_id=>wwv_flow_imp.id(733299319257090486)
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
 p_id=>wwv_flow_imp.id(134568916184493288)
,p_name=>'P94_NUMERO_PROTOCOLO'
,p_item_sequence=>120
,p_item_plug_id=>wwv_flow_imp.id(733299319257090486)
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
 p_id=>wwv_flow_imp.id(134569252212493288)
,p_name=>'P94_STATUS'
,p_item_sequence=>130
,p_item_plug_id=>wwv_flow_imp.id(733299319257090486)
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
 p_id=>wwv_flow_imp.id(134569726471493289)
,p_name=>'P94_DATA_SOLICITACAO'
,p_item_sequence=>140
,p_item_plug_id=>wwv_flow_imp.id(733299319257090486)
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
 p_id=>wwv_flow_imp.id(134570108480493289)
,p_name=>'P94_ENDERECO'
,p_item_sequence=>150
,p_item_plug_id=>wwv_flow_imp.id(733299319257090486)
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
 p_id=>wwv_flow_imp.id(134570513330493289)
,p_name=>'P94_FORMA_PGTO'
,p_item_sequence=>180
,p_item_plug_id=>wwv_flow_imp.id(733299319257090486)
,p_prompt=>'Formas de pagamento do prestador:'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_display_when=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT 1',
'  FROM VW_AGENDAMENTOS_PORTAL',
' WHERE idprotocolo = :P94_PROTOCOLO'))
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
 p_id=>wwv_flow_imp.id(134570893884493290)
,p_name=>'P94_DSP_VALOR_COMUM'
,p_item_sequence=>190
,p_item_plug_id=>wwv_flow_imp.id(733299319257090486)
,p_prompt=>'Valor Particular'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_colspan=>4
,p_grid_column=>4
,p_display_when=>'P94_ID_TIPO_SOLICITACAO'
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
 p_id=>wwv_flow_imp.id(134571254623493290)
,p_name=>'P94_DSP_VALOR_REDEMAIS'
,p_item_sequence=>200
,p_item_plug_id=>wwv_flow_imp.id(733299319257090486)
,p_prompt=>unistr('Valor Assist\00EAncia Sa\00FAde:')
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_display_when=>'P94_ID_TIPO_SOLICITACAO'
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
 p_id=>wwv_flow_imp.id(134571717421493291)
,p_name=>'P94_COMENTARIO_PRESTADOR'
,p_item_sequence=>210
,p_item_plug_id=>wwv_flow_imp.id(733299319257090486)
,p_prompt=>unistr('Informa\00E7\00F5es Adicionais:')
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
 p_id=>wwv_flow_imp.id(134573226210493296)
,p_name=>'P94_VALOR'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(520805152929131049)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(134573565479493297)
,p_name=>'P94_INFO_PAGTO'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(520805152929131049)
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
 p_id=>wwv_flow_imp.id(134581801925494333)
,p_name=>'AD_VOLTAR'
,p_event_sequence=>10
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_imp.id(134579776458493335)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'click'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(134582270952494336)
,p_event_id=>wwv_flow_imp.id(134581801925494333)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_DIALOG_CANCEL'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(134582711699494338)
,p_name=>'AD_ESCONDE_INFOS'
,p_event_sequence=>20
,p_condition_element=>'P94_DSP_RAZAO_SOCIAL'
,p_triggering_condition_type=>'NULL'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'ready'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(134583156058494339)
,p_event_id=>wwv_flow_imp.id(134582711699494338)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(520805867777131056)
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(134583641467494339)
,p_event_id=>wwv_flow_imp.id(134582711699494338)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(520805152929131049)
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(134584162099494340)
,p_event_id=>wwv_flow_imp.id(134582711699494338)
,p_event_result=>'TRUE'
,p_action_sequence=>30
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P94_DSP_VALOR_REDEMAIS,P94_DSP_VALOR_COMUM'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(134584689984494341)
,p_event_id=>wwv_flow_imp.id(134582711699494338)
,p_event_result=>'TRUE'
,p_action_sequence=>40
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'BUTTON'
,p_affected_button_id=>wwv_flow_imp.id(134563678391493269)
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(134585161397494342)
,p_event_id=>wwv_flow_imp.id(134582711699494338)
,p_event_result=>'TRUE'
,p_action_sequence=>50
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'BUTTON'
,p_affected_button_id=>wwv_flow_imp.id(134564056199493275)
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(134585699528494342)
,p_event_id=>wwv_flow_imp.id(134582711699494338)
,p_event_result=>'TRUE'
,p_action_sequence=>60
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P94_DSP_RAZAO_SOCIAL,P94_ACESSIBILIDADE,P94_ESTACIONAMENTO,P94_REALIZA_EXAME,P94_DATA_SOLICITACAO,P94_ENDERECO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(134581346798494331)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_CLOSE_WINDOW'
,p_process_name=>'PRC_CLOSE_DIALOG'
,p_attribute_02=>'N'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(586840202819244563)
,p_internal_uid=>15448913595452148
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(134580596851494330)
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
'   WHERE PRPG.ID_PROTOCOLO = :P94_ID_PROTOCOLO;',
' --',
'  IF V_EXISTE = 0',
'   THEN',
'    INSERT INTO CRM_PROTOCOLO_PAGAMENTO (ID_PROTOCOLO, TIPO, STATUS, DATA, USUARIO) ',
'        VALUES (:P94_ID_PROTOCOLO, ''L'', ''N'', SYSDATE, :GLOBAL_APP_USER);',
'   END IF;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(134572340262493295)
,p_process_success_message=>'Pagamento Atualizado!'
,p_internal_uid=>15448163648452147
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(134581003740494330)
,p_process_sequence=>10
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
'           TO_CHAR(PORT.DATACONFIRMADA,''DD/MM/YYYY'') || '' '' || PORT.HORACONFIRMADA DATA_SOLICITACAO,',
'           PORT.ESPECIALIDADE,',
'           ''R$ ''||PORT.valorclinicaredemais                                        DSP_VALOR_REDEMAIS,',
'           ''R$ ''||PORT.valorclinica                                                DSP_VALOR_COMUM,',
'           prestadorCompleto                                                       DSP_RAZAO_SOCIAL,',
'           PORT.enderecoPrestador||'',''||PORT.numeroPrestador||'' ''||PORT.complementoPrestador||'' - ''||PORT.bairroPrestador||'' - ''||PORT.cidadePrestador||'' - ''||PORT.estadoPrestador ENDERECO,',
'           PORT.DESCRICAO_FORMA_PAGAMENTO                                          FORMA_PGTO,',
'           PORT.ACESSIBILIDADE,',
'           PORT.ESTACIONAMENTO,',
'           PORT.REALIZA_EXAME,',
'           TO_NUMBER(REPLACE(PORT.valorclinicaredemais,''.'')),',
'           PKG_GEOLOCALIZACAO.FNC_GERA_LINK_UBER (''S'', PORT.IDPRESTADORCONFIRMADO),',
'           PORT.IDTIPOSOLICITACAO,',
'           COMENTARIO_PRESTADOR',
'      INTO :P94_NUMERO_PROTOCOLO,',
'           :P94_STATUS,',
'           :P94_DATA_SOLICITACAO,',
'           :P94_DSP_ESPECIALIDADE,',
'           :P94_DSP_VALOR_REDEMAIS,',
'           :P94_DSP_VALOR_COMUM,',
'           :P94_DSP_RAZAO_SOCIAL,',
'           :P94_ENDERECO,',
'           :P94_FORMA_PGTO,',
'           :P94_ACESSIBILIDADE,',
'           :P94_ESTACIONAMENTO,',
'           :P94_REALIZA_EXAME,',
'           :P94_VALOR,',
'           :P94_UBERLINK,',
'           :P94_ID_TIPO_SOLICITACAO,',
'           :P94_COMENTARIO_PRESTADOR',
'      FROM VW_AGENDAMENTOS_PORTAL PORT',
'     WHERE PORT.IDPROTOCOLO = :P94_ID_PROTOCOLO;',
'--',
' BEGIN',
' --',
'  SELECT ''https://www.google.com/maps/dir/'' || nvl(replace(:P_LATITUDE_BUSCA,'','',''.'') || '','' ||replace(:P_LONGITUDE_BUSCA,'','',''.''), :P_ENDERECO ) || ''/'' ||',
'               nvl(replace(V.latitude,'','',''.'') || '','' || replace(V.longitude,'','',''.'') , lower(replace((V.LOGRADOURO || '','' || V.NUMERO || '','' ||V.CIDADE || '','' || UF),'' '',''+'' ))) INTO :P94_COMO',
'    FROM VW_AGENDAMENTOS_PORTAL VW, RMS_PRESTADOR V',
'   WHERE  V.ID = VW.IDPRESTADORCONFIRMADO',
'     AND VW.IDPROTOCOLO =  :P94_ID_PROTOCOLO;',
' --',
'  EXCEPTION WHEN OTHERS THEN',
'   :P94_COMO := NULL;',
'  END;',
'--',
'EXCEPTION WHEN OTHERS THEN',
' RAISE_APPLICATION_ERROR(-20001,''Erro ao carregar dados do Protocolo -> ''||:P94_ID_PROTOCOLO||''. Erro: ''||SQLERRM);',
'END;',
'',
''))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>15448570537452147
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(134580234775494329)
,p_process_sequence=>20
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
'   WHERE IDPROTOCOLO = :P94_ID_PROTOCOLO',
'     AND VISTO_PORTAL = 1;',
unistr('  -- QUANDO A NOTIFICA\00C7\00C3O \00C9 VISTA, A FLAG VISTO_PORTAL RECCEBE 1'),
'  IF V_VALIDA_VISTO = 0 THEN',
'    UPDATE CRM_PROTOCOLO_TRANSACAO',
'       SET VISTO_PORTAL = 1,',
'           DATA_VISTO_PORTAL = localtimestamp',
'     WHERE ID_PROTOCOLO_TRANSACAO = (SELECT ID_PROTOCOLO_TRANSACAO',
'                                       FROM VW_AGENDAMENTOS_PORTAL',
'                                      WHERE IDPROTOCOLO = :P94_ID_PROTOCOLO);',
'   END IF;',
'',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>15447801572452146
);
wwv_flow_imp.component_end;
end;
/
