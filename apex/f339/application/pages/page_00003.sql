prompt --application/pages/page_00003
begin
--   Manifest
--     PAGE: 00003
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
 p_id=>3
,p_name=>'Protocolos'
,p_alias=>'PROTOCOLOS'
,p_step_title=>'Protocolos'
,p_autocomplete_on_off=>'OFF'
,p_javascript_code=>wwv_flow_string.join(wwv_flow_t_varchar2(
'function checkMobile() { ',
' if( navigator.userAgent.match(/Android/i)',
' || navigator.userAgent.match(/webOS/i)',
' || navigator.userAgent.match(/iPhone/i)',
' || navigator.userAgent.match(/iPad/i)',
' || navigator.userAgent.match(/iPod/i)',
' || navigator.userAgent.match(/BlackBerry/i)',
' || navigator.userAgent.match(/Windows Phone/i)',
' ){',
'    apex.item("P3_MOBILE").setValue(1);',
'  }',
' else {',
'     apex.item("P3_MOBILE").setValue(0);',
'  }',
'};',
'',
'function fncRetorno(){',
'    var retorno = apex.item("P3_DATACONFIRMADA2").getValue();',
'    ',
'    if (retorno == 0) {        ',
'    ',
unistr('        // C\00F3digo a ser executado se as datas n\00E3o forem iguais  '),
'        Swal.fire({',
'            icon: "info",',
unistr('            title: "Aten\00E7\00E3o...",'),
unistr('            text: "Por favor, aguarde o dia e o hor\00E1ria do agendamento da sua teleconsulta. Lembre-se, voc\00EA s\00F3 pode entrar na sala com 15 minutos de anteced\00EAncia do hor\00E1rio confirmado"'),
'        })',
'    }',
'',
'    apex.item("P3_DATACONFIRMADA2").setValue(null);',
'    setTimeout(() => {',
'        apex.submit();',
'    }, 15000);',
'};'))
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'.t-Card-subtitle{',
'    color: #9E9E9E;',
'}',
'.t-Card-wrap {',
'    border-radius: 8px;',
'}',
'',
'',
'/*#iconProtocolo, #iconProtocolo{',
'    color: #333333;',
'}',
'',
'.t-Region-headerItems--title {',
'    margin-bottom: -45px;',
'}',
'',
'#btnSolicitarAgendamento{',
'    margin-top: -20px;',
'}',
'',
'.a-IRR {',
'    border-radius: 8px;',
'    border-color: rgba(0, 0, 0, 0.1);',
'    background-color: #ffffff;',
'}',
'',
'.a-IRR-headerLabel, .a-IRR-headerLink {',
'    padding: 12px;',
'    display: block;',
'    text-align: inherit;',
'    color: #333333;',
'}',
'',
'#RegionMeusAgendamentos_heading{',
'    color: #333333;',
'    font-size: 20px;',
'    font-weight: 600;',
'    margin-left: 5px;',
'}',
'',
'*/',
'',
'.ui-dialog-title {',
'    display: flex !important;',
'    justify-content: center !important;',
'    align-items: center !important;',
'}'))
,p_step_template=>wwv_flow_imp.id(403879592100264662)
,p_page_template_options=>'#DEFAULT#'
,p_page_comment=>wwv_flow_string.join(wwv_flow_t_varchar2(
'.a-Button, .apex-button-group input+label, .t-Button:not(.t-Button--simple), .t-Form-fieldContainer--radioButtonGroup .apex-item-group--rc input+label, .ui-button {',
'    color: #383838;',
'    background-color: transparent;',
'    box-shadow: 0 0 0 0;',
'}',
'',
'#novaSolicitacao{',
'    font-size: 12px;',
'    font-weight: 600;',
'    text-align: left;',
'    background-color: #3BAA2C;',
'    color: #ffffff;',
'}',
'',
'#novaSolicitacao:hover {',
'    border: solid: 0px transparent;',
'    box-shadow: 0 0 0 0;',
'    background-color: #3BAA2C;',
'}',
'',
'',
'#novaSolicitacao:focus {',
'    background-color: #3BAA2C;',
'    border: solid: 1px #0065b7;',
'    box-shadow: 0 0 0 0;',
'}',
'',
'',
'',
'',
'#btnFiltro{',
'    font-size: 12px;',
'    font-weight: 600;',
'    text-align: left;',
'}',
'',
'#btnFiltro:hover {',
'    background-color: transparent;',
'    border: solid: 0px transparent;',
'    box-shadow: 0 0 0 0;',
'}',
'',
'#btnFiltro:focus {',
'    background-color: transparent;',
'    border: solid: 1px #0065b7;',
'    box-shadow: 0 0 0 0;',
'}',
'',
'.t-Form--large .t-Form-fieldContainer--floatingLabel.apex-item-wrapper--baseline .a-MDEditor, .t-Form--large .t-Form-fieldContainer--floatingLabel.apex-item-wrapper--baseline .a-StarRating, .t-Form--large .t-Form-fieldContainer--floatingLabel.apex-it'
||'em-wrapper--baseline .apex-item-group, .t-Form--large .t-Form-fieldContainer--floatingLabel.apex-item-wrapper--baseline .apex-item-mdeditor, .t-Form--large .t-Form-fieldContainer--floatingLabel.apex-item-wrapper--baseline .md-Editor, .t-Form--large .'
||'t-Form-fieldContainer--floatingLabel.apex-item-wrapper--checkbox .a-MDEditor, .t-Form--large .t-Form-fieldContainer--floatingLabel.apex-item-wrapper--checkbox .a-StarRating, .t-Form--large .t-Form-fieldContainer--floatingLabel.apex-item-wrapper--chec'
||'kbox .apex-item-group, .t-Form--large .t-Form-fieldContainer--floatingLabel.apex-item-wrapper--checkbox .apex-item-mdeditor, .t-Form--large .t-Form-fieldContainer--floatingLabel.apex-item-wrapper--checkbox .md-Editor, .t-Form--large .t-Form-fieldCont'
||'ainer--floatingLabel.apex-item-wrapper--display-only .a-MDEditor, .t-Form--large .t-Form-fieldContainer--floatingLabel.apex-item-wrapper--display-only .a-StarRating, .t-Form--large .t-Form-fieldContainer--floatingLabel.apex-item-wrapper--display-only'
||' .apex-item-group, .t-Form--large .t-Form-fieldContainer--floatingLabel.apex-item-wrapper--display-only .apex-item-mdeditor, .t-Form--large .t-Form-fieldContainer--floatingLabel.apex-item-wrapper--display-only .md-Editor, .t-Form--large .t-Form-field'
||'Container--floatingLabel.apex-item-wrapper--markdown-editor .a-MDEditor, .t-Form--large .t-Form-fieldContainer--floatingLabel.apex-item-wrapper--markdown-editor .a-StarRating, .t-Form--large .t-Form-fieldContainer--floatingLabel.apex-item-wrapper--ma'
||'rkdown-editor .apex-item-group, .t-Form--large .t-Form-fieldContainer--floatingLabel.apex-item-wrapper--markdown-editor .apex-item-mdeditor, .t-Form--large .t-Form-fieldContainer--floatingLabel.apex-item-wrapper--markdown-editor .md-Editor, .t-Form--'
||'large .t-Form-fieldContainer--floatingLabel.apex-item-wrapper--mdeditor .a-MDEditor, .t-Form--large .t-Form-fieldContainer--floatingLabel.apex-item-wrapper--mdeditor .a-StarRating, .t-Form--large .t-Form-fieldContainer--floatingLabel.apex-item-wrappe'
||'r--mdeditor .apex-item-group, .t-Form--large .t-Form-fieldContainer--floatingLabel.apex-item-wrapper--mdeditor .apex-item-mdeditor, .t-Form--large .t-Form-fieldContainer--floatingLabel.apex-item-wrapper--mdeditor .md-Editor, .t-Form--large .t-Form-fi'
||'eldContainer--floatingLabel.apex-item-wrapper--radiogroup .a-MDEditor, .t-Form--large .t-Form-fieldContainer--floatingLabel.apex-item-wrapper--radiogroup .a-StarRating, .t-Form--large .t-Form-fieldContainer--floatingLabel.apex-item-wrapper--radiogrou'
||'p .apex-item-group, .t-Form--large .t-Form-fieldContainer--floatingLabel.apex-item-wrapper--radiogroup .apex-item-mdeditor, .t-Form--large .t-Form-fieldContainer--floatingLabel.apex-item-wrapper--radiogroup .md-Editor, .t-Form--large .t-Form-fieldCon'
||'tainer--floatingLabel.apex-item-wrapper--star-rating .a-MDEdito'))
,p_page_component_map=>'03'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(695903119148586472)
,p_plug_name=>'Meus agendamentos'
,p_region_name=>'RegionMeusAgendamentos'
,p_region_template_options=>'#DEFAULT#:t-Region--stacked:t-Region--scrollBody:margin-left-md:margin-right-md'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>20
,p_include_in_reg_disp_sel_yn=>'Y'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(438403068495020601)
,p_plug_name=>'Buttons'
,p_parent_plug_id=>wwv_flow_imp.id(695903119148586472)
,p_region_template_options=>'#DEFAULT#:t-Region--removeHeader js-removeLandmark:t-Region--noUI:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>10
,p_plug_display_point=>'SUB_REGIONS'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(505346207119668819)
,p_name=>'Meus Protocolos'
,p_parent_plug_id=>wwv_flow_imp.id(695903119148586472)
,p_template=>wwv_flow_imp.id(401075721993715737)
,p_display_sequence=>20
,p_region_template_options=>'#DEFAULT#:t-Region--removeHeader js-removeLandmark:t-Region--noBorder:t-Region--scrollBody:margin-top-md'
,p_component_template_options=>'#DEFAULT#:t-Cards--displaySubtitle:t-Cards--basic:t-Cards--3cols:t-Cards--animRaiseCard:t-Report--hideNoPagination'
,p_display_point=>'SUB_REGIONS'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT CASE WHEN URLTELEMEDICINA IS NOT NULL THEN ''<b>Clique aqui para iniciar a Teleconsulta      </b>'' ',
'            WHEN URLTELEMEDICINA IS NULL     THEN ''<b>Especialidade:    </b>'' || ESPECIALIDADE',
'       END CARD_TITLE,',
'       CASE WHEN URLTELEMEDICINA IS NOT NULL THEN ''<span style="color:#00b700"> ''                                  || ''Telemedicina agendada para ''|| dataConfirmadaCompleta ||'' </span> ''',
'            WHEN IDCRMSTATUS = 1             THEN ''<span style="color:#757575;font-size: 13px;font-weight: 600;"> ''|| STATUS ||''</span> '' --ABERTO',
'            WHEN IDCRMSTATUS = 4             THEN ''<span style="color:#4CAF50;font-size: 13px;font-weight: 600;"> ''|| STATUS ||''</span> '' --AGENDADO',
'            WHEN IDCRMSTATUS IN (5)       THEN ''<span style="color:#FF9800;font-size: 13px;font-weight: 600;"> ''|| STATUS ||''</span> '' --AGUARDANDO AGENDAMENTO',
'            WHEN IDCRMSTATUS IN (6,14)             THEN CASE',
'                                                    WHEN IDTIPOSOLICITACAO IN (41, 42) THEN',
unistr('                                                        ''<span style="color:#009688;font-size: 13px;font-weight: 600;"> OR\00C7AMENTO DISPON\00CDVEL! </span> '''),
'                                                    ELSE',
unistr('                                                        ''<span style="color:#009688;font-size: 13px;font-weight: 600;"> DISPON\00CDVEL PARA CONFIRMA\00C7\00C3O! </span> '' --009688'),
'                                                    END',
'            ELSE ''<span style="color:#9E9E9E;font-size: 13px;font-weight: 600;"> ''|| STATUS ||''</span> ''',
'       END||',
'       ',
'       CASE WHEN DATACONFIRMADA IS NOT NULL THEN ',
'        ''<br><b> <span style="color: #4CAF50;font-size: 14px;font-weight: 600;"> Data Agendamento: ''      || DATACONFIRMADACOMPLETA||''</span> </b>''',
'       END CARD_SUBTITLE,',
'            ',
'       IDCONSULTA, ',
'       ',
'       ''<b>Protocolo: </b>''             || NUMEROPROTOCOLO        ||''<br>''||',
'       ''<b>Abertura do Protocolo: </b>'' || dataInclusaoProtocolo  ||''<br>''||',
unistr('	   ''<b>Usu\00E1rio: </b>''               || BENEFICIARIO           ||''<br>''||'),
'       ''<b>CPF: </b>''                   || FNC_MASK_CNPJ_CPF(CPF) ||''<br>''||',
'       ',
'       CASE WHEN IDCRMSTATUS IN (4,2) AND URLTELEMEDICINA IS NULL THEN',
unistr('        ''<b>Informa\00E7\00E3o do parceiro: </b>'' || prestadorCompleto   ||''<br>'''),
'       END ||',
'',
'       CASE WHEN IDCRMSTATUS IN (4,2) AND :GLOBAL_GATEWAY_PAGTO = 1 THEN',
'        CASE WHEN tipoPgtoProtocolo = ''S'' AND statusPgtoProtocolo = ''S'' THEN ''<span class="fa fa-check-circle-o"       style="color:#00b700";> PAGO RMS''                            || ''</span>'' ',
unistr('             WHEN tipoPgtoProtocolo = ''L'' AND statusPgtoProtocolo = ''N'' THEN ''<span class="fa fa-check-circle-o"       style="color:#00b700";> CLIENTE REALIZAR\00C1 PAGAMENTO NO LOCAL''|| ''</span>'' '),
unistr('                                                                        ELSE ''<span class="fa fa-exclamation-circle-o" style="color:#e8db04";> PAGAMENTO N\00C3O INFORMADO''             || ''</span>'' '),
'        END',
'       END CARD_TEXT,',
'       ',
'       '''' CARD_SUBTEXT,      ',
'	    CASE',
'            WHEN URLTELEMEDICINA IS NOT NULL THEN',
'               CASE WHEN trunc(dataConfirmada) != trunc(sysdate) THEN ',
'                    APEX_PAGE.GET_URL (P_APPLICATION => :APP_ID',
'                                      ,P_ITEMS       => ''P3_DATACONFIRMADA2''',
'                                      ,P_VALUES      => 0',
'                                      ,P_PAGE        => 3)',
'               ELSE ',
'                    URLTELEMEDICINA',
'               END',
'            WHEN IDCRMSTATUS IN (4,6,14) THEN',
'                    APEX_PAGE.GET_URL (P_APPLICATION => :APP_ID',
'                                      ,P_ITEMS       => ''P10_PROTOCOLO,P10_ID_PROTOCOLO''',
'                                      ,P_VALUES      => NUMEROPROTOCOLO || '','' || IDPROTOCOLO',
'                                      ,P_PAGE        => 10)',
'       END CARD_LINK',
'',
'  FROM VW_AGENDAMENTOS_PORTAL',
'    --WHERE (STATUS NOT IN (''FECHADO'',''CANCELADO'') OR (IDCRMSTATUS IN (4,8) AND URLTELEMEDICINA IS NOT NULL) OR (IDCRMSTATUS = 2 AND URLTELEMEDICINA IS NOT NULL AND trunc(dataConfirmada) >= trunc(sysdate))) ',
'    /* ',
'        AJUSTE FEITO POR: KAUE CASTELANI',
'        DEMANDA: 86a68a9hg',
'    */ ',
'   WHERE (STATUS NOT IN (''FECHADO'') OR (IDCRMSTATUS IN (4) AND URLTELEMEDICINA IS NOT NULL) OR (IDCRMSTATUS = 2 AND URLTELEMEDICINA IS NOT NULL AND trunc(dataConfirmada) >= trunc(sysdate))) ',
'',
'   AND ((:P3_FILTRO_BENEFICIARIO IS NOT NULL ',
'     AND IDCLIENTEBENEFICIARIO = :P3_FILTRO_BENEFICIARIO) ',
'	 OR (:P3_FILTRO_BENEFICIARIO IS NULL ',
'	  AND IDCLIENTEBENEFICIARIO IN (SELECT ID',
'                                      FROM VW_BENEFICIARIO_PORTAL',
'                                     WHERE ID_CLIENTE_BENEFICIARIO_TITULAR = :GLOBAL_ID_CLIENTE_BENEFICIARIO',
'                                    UNION',
'                                    SELECT ID',
'                                      FROM VW_BENEFICIARIO_PORTAL',
'                                     WHERE ID = :GLOBAL_ID_CLIENTE_BENEFICIARIO)))',
'      ',
'   AND ((:P3_NUM_PROTOCOLO IS NOT NULL ',
'     AND NUMEROPROTOCOLO LIKE ''%'' || :P3_NUM_PROTOCOLO || ''%'') ',
'	 OR (:P3_NUM_PROTOCOLO IS NULL))',
'      ',
'   AND ((:P3_SITUACAO IS NOT NULL ',
'     AND IDCRMSTATUS IN (SELECT COLUMN_VALUE',
'                           FROM TABLE(STRING_CONVERSION_K.STRING_TO_ROWS(:P3_SITUACAO, '':'')))) ',
'     OR (:P3_SITUACAO IS NULL))',
'',
' ORDER BY NUMEROPROTOCOLO DESC'))
,p_ajax_enabled=>'Y'
,p_lazy_loading=>false
,p_query_row_template=>wwv_flow_imp.id(401091584415715749)
,p_query_num_rows=>15
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_no_data_found=>'<div class="dados" style="text-align: center; font-size: 15px; " > Nenhum protocolo foi encontrado. </div>'
,p_query_num_rows_type=>'NEXT_PREVIOUS_LINKS'
,p_pagination_display_position=>'BOTTOM_RIGHT'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(184891954016546163)
,p_query_column_id=>1
,p_column_alias=>'CARD_TITLE'
,p_column_display_sequence=>10
,p_column_heading=>'Card Title'
,p_column_format=>'PCT_GRAPH:::'
,p_display_as=>'WITHOUT_MODIFICATION'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(184891726719546162)
,p_query_column_id=>2
,p_column_alias=>'CARD_SUBTITLE'
,p_column_display_sequence=>80
,p_column_heading=>'Card Subtitle'
,p_column_format=>'PCT_GRAPH:::'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_display_as=>'WITHOUT_MODIFICATION'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(184890099708546156)
,p_query_column_id=>3
,p_column_alias=>'IDCONSULTA'
,p_column_display_sequence=>70
,p_column_heading=>'Idconsulta'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(184891330766546160)
,p_query_column_id=>4
,p_column_alias=>'CARD_TEXT'
,p_column_display_sequence=>30
,p_column_heading=>'Card Text'
,p_column_format=>'PCT_GRAPH:::'
,p_display_as=>'WITHOUT_MODIFICATION'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(184890436665546158)
,p_query_column_id=>5
,p_column_alias=>'CARD_SUBTEXT'
,p_column_display_sequence=>60
,p_column_heading=>'Card Subtext'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(184890869058546159)
,p_query_column_id=>6
,p_column_alias=>'CARD_LINK'
,p_column_display_sequence=>40
,p_column_heading=>'Card Link'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(245548680565218022)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(438403068495020601)
,p_button_name=>'BTN_PAGAMENTOS'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--large:t-Button--iconRight:t-Button--gapRight'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>unistr('Meus pagamentos - Pre\00E7o Fixo')
,p_button_position=>'NEXT'
,p_button_redirect_url=>'f?p=&APP_ID.:109:&SESSION.::&DEBUG.:::'
,p_button_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT 1',
'  FROM RMS_COPART_PAGAMENTO_PROTOCOLO CPP',
'  ,    RMS_IUGU_FATURA FAT',
'  ,    CRM_PROTOCOLO   PROT',
' WHERE CPP.ID_PROTOCOLO             = PROT.ID_PROTOCOLO',
'   AND CPP.ID_IUGU_FATURA           = FAT.ID',
'   AND CPP.ID_CLIENTE_BENEFICIARIO  = :GLOBAL_ID_CLIENTE_BENEFICIARIO'))
,p_button_condition_type=>'EXISTS'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(184892727306546165)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(438403068495020601)
,p_button_name=>'BTN_ATENDIMENTO'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--large:t-Button--iconRight:t-Button--gapRight'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'Novo agendamento'
,p_button_position=>'NEXT'
,p_button_redirect_url=>'f?p=&APP_ID.:64:&SESSION.::&DEBUG.:::'
,p_button_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT 1',
'  FROM DUAL',
' WHERE PKG_RMS_COPART.FNC_REDE_CREDENCIADA(:GLOBAL_ID_CONTRATO_PLANO) = 1'))
,p_button_condition_type=>'EXISTS'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(184893075591546166)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(438403068495020601)
,p_button_name=>'BTN_LIMPAR'
,p_button_static_id=>'botaoLimparPesquisa'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--large:t-Button--simple:t-Button--iconRight:t-Button--gapLeft:t-Button--gapRight'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Limpar pesquisa'
,p_button_position=>'NEXT'
,p_icon_css_classes=>'fa-check-circle-o'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(184893461508546167)
,p_button_sequence=>50
,p_button_plug_id=>wwv_flow_imp.id(438403068495020601)
,p_button_name=>'BTN_PESQUISAR'
,p_button_static_id=>'btnPesquisar'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--large:t-Button--iconRight:t-Button--gapLeft'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'Pesquisar'
,p_button_position=>'NEXT'
,p_icon_css_classes=>'fa-search'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(184893880369546167)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(438403068495020601)
,p_button_name=>'BTN_VOLTAR'
,p_button_static_id=>'botaoHome'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--large:t-Button--simple:t-Button--iconLeft:t-Button--hoverIconPush:t-Button--gapTop:t-Button--gapBottom'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Voltar'
,p_button_position=>'PREVIOUS'
,p_button_alignment=>'RIGHT'
,p_button_redirect_url=>'f?p=&APP_ID.:6:&SESSION.::&DEBUG.:6::'
,p_icon_css_classes=>'fa-arrow-left'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(184895679639546175)
,p_branch_name=>'BTN_LIMPAR_PESQUISA'
,p_branch_action=>'f?p=&APP_ID.:3:&SESSION.::&DEBUG.:3::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_when_button_id=>wwv_flow_imp.id(184893075591546166)
,p_branch_sequence=>40
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(183277725105206294)
,p_name=>'P3_INFORMACOES_ADICIONAIS'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(695903119148586472)
,p_prompt=>'Informacoes Adicionais'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_display_when_type=>'NEVER'
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(184887754065546146)
,p_name=>'P3_NUM_PROTOCOLO'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(695903119148586472)
,p_prompt=>'Busque pelo protocolo'
,p_placeholder=>'- Digite aqui -'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_template_options=>'#DEFAULT#'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(184888197244546148)
,p_name=>'P3_MOBILE'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(695903119148586472)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(184888549868546149)
,p_name=>'P3_SITUACAO'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(695903119148586472)
,p_prompt=>unistr('Busque pela situa\00E7\00E3o')
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT DISTINCT STATUS,',
'       IDCRMSTATUS',
'  FROM VW_AGENDAMENTOS_PORTAL',
' WHERE STATUS NOT IN (''FECHADO'', ''CANCELADO'') ',
'',
'   AND ((:P3_FILTRO_BENEFICIARIO IS NOT NULL ',
'     AND IDCLIENTEBENEFICIARIO = :P3_FILTRO_BENEFICIARIO) ',
'	 OR (:P3_FILTRO_BENEFICIARIO IS NULL ',
'	  AND IDCLIENTEBENEFICIARIO IN (SELECT ID',
'                                      FROM VW_BENEFICIARIO_PORTAL',
'                                     WHERE ID_CLIENTE_BENEFICIARIO_TITULAR = :GLOBAL_ID_CLIENTE_BENEFICIARIO',
'                                    UNION',
'                                    SELECT ID',
'                                      FROM VW_BENEFICIARIO_PORTAL',
'                                     WHERE ID = :GLOBAL_ID_CLIENTE_BENEFICIARIO)))',
'      ',
'   AND ((:P3_NUM_PROTOCOLO IS NOT NULL ',
'     AND NUMEROPROTOCOLO LIKE ''%'' || :P3_NUM_PROTOCOLO || ''%'') ',
'	 OR (:P3_NUM_PROTOCOLO IS NULL))',
'      ',
'   AND ((:P3_SITUACAO IS NOT NULL ',
'     AND IDCRMSTATUS IN (SELECT COLUMN_VALUE',
'                           FROM TABLE(STRING_CONVERSION_K.STRING_TO_ROWS(:P3_SITUACAO, '':'')))) ',
'     OR (:P3_SITUACAO IS NULL))'))
,p_lov_display_null=>'YES'
,p_lov_null_text=>unistr('- Todas as Situa\00E7\00F5es -')
,p_cHeight=>1
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_item_comment=>wwv_flow_string.join(wwv_flow_t_varchar2(
'/*SELECT INITCAP(NOME_STATUS),',
'       ID_CRM_STATUS',
'  FROM CRM_STATUS',
' WHERE ID_CRM_STATUS IN (1, 2, 4, 5, 8, 7)',
'ORDER BY NOME_STATUS*/'))
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(184888977674546150)
,p_name=>'P3_FILTRO_BENEFICIARIO'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(695903119148586472)
,p_prompt=>unistr('Busque por benefici\00E1rio')
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT NOME_BENEFICIARIO D,',
'       ID_BNEFICIARIO    R',
'  FROM ( SELECT CPF_MASCARA||'' - ''||NOME NOME_BENEFICIARIO,',
'                ID                       ID_BNEFICIARIO',
'           FROM VW_BENEFICIARIO_PORTAL',
'          WHERE ID_CLIENTE_BENEFICIARIO_TITULAR = :GLOBAL_ID_CLIENTE_BENEFICIARIO',
'          UNION ',
'         SELECT CPF_MASCARA||'' - ''||NOME NOME_BENEFICIARIO,',
'                ID                       ID_BNEFICIARIO',
'           FROM VW_BENEFICIARIO_PORTAL',
'          WHERE ID = :GLOBAL_ID_CLIENTE_BENEFICIARIO',
'       )',
'ORDER BY ID_BNEFICIARIO  '))
,p_lov_display_null=>'YES'
,p_lov_null_text=>'- Todos -'
,p_cHeight=>1
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(184889411094546150)
,p_name=>'P3_PAGE_RETORNO'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(695903119148586472)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(263263070616646095)
,p_name=>'P3_DATACONFIRMADA2'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(505346207119668819)
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(184894708946546173)
,p_name=>'ADCheckMobile'
,p_event_sequence=>30
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'ready'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(184895155251546174)
,p_event_id=>wwv_flow_imp.id(184894708946546173)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attribute_01=>'checkMobile();'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(184894243965546172)
,p_name=>'ADEscondeRelatorio'
,p_event_sequence=>40
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'ready'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(133132064310368091)
,p_name=>'AD_CLOSE_DIALOG'
,p_event_sequence=>50
,p_triggering_element_type=>'JAVASCRIPT_EXPRESSION'
,p_triggering_element=>'window'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosecanceldialog'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(133132174050368092)
,p_event_id=>wwv_flow_imp.id(133132064310368091)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(505346207119668819)
,p_attribute_01=>'N'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(263263157016646096)
,p_name=>'AD_VALIDA_TEMPO_CONSULTA'
,p_event_sequence=>60
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_imp.id(505346207119668819)
,p_condition_element=>'P3_DATACONFIRMADA2'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'0'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterrefresh'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(263263291055646097)
,p_event_id=>wwv_flow_imp.id(263263157016646096)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attribute_01=>'fncRetorno()'
);
wwv_flow_imp.component_end;
end;
/
