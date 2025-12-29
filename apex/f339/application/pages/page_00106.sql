prompt --application/pages/page_00106
begin
--   Manifest
--     PAGE: 00106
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
 p_id=>106
,p_name=>'Assistencias'
,p_alias=>'ASSISTENCIAS'
,p_step_title=>'Assistencias'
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
'    apex.item("P106_MOBILE").setValue(1);',
'  }',
' else {',
'     apex.item("P106_MOBILE").setValue(0);',
'  }',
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
'*/'))
,p_step_template=>wwv_flow_imp.id(403879592100264662)
,p_page_template_options=>'#DEFAULT#'
,p_page_component_map=>'03'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(762199775168556737)
,p_plug_name=>unistr('Minhas Assist\00EAncias')
,p_region_name=>'RegionMeusAgendamentos'
,p_region_template_options=>'#DEFAULT#:t-Region--stacked:t-Region--scrollBody:margin-left-md:margin-right-md'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>20
,p_include_in_reg_disp_sel_yn=>'Y'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(504699724514990866)
,p_plug_name=>'Buttons'
,p_parent_plug_id=>wwv_flow_imp.id(762199775168556737)
,p_region_template_options=>'#DEFAULT#:t-Region--removeHeader js-removeLandmark:t-Region--noUI:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>10
,p_plug_display_point=>'SUB_REGIONS'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(571642863139639084)
,p_name=>'Meus Expedientes'
,p_parent_plug_id=>wwv_flow_imp.id(762199775168556737)
,p_template=>wwv_flow_imp.id(401075721993715737)
,p_display_sequence=>20
,p_region_template_options=>'#DEFAULT#:t-Region--removeHeader js-removeLandmark:t-Region--noBorder:t-Region--scrollBody:margin-top-md'
,p_component_template_options=>'#DEFAULT#:t-Cards--displaySubtitle:t-Cards--basic:t-Cards--3cols:t-Cards--animRaiseCard:t-Report--hideNoPagination'
,p_display_point=>'SUB_REGIONS'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT E.TIPO_SERVICO CARD_TITLE,',
'',
'       CASE WHEN E.STATUS = ''ANDAMENTO'' THEN ''<span style="color:#FF9800;font-size: 13px;font-weight: 600;"> ''|| ''EM ANDAMENTO'' ||''</span> '' --EM ANDAMENTO',
'            WHEN (E.STATUS = ''FINALIZADO'' OR E.STATUS = ''CONCLUIDA'') THEN ''<span style="color:#4CAF50;font-size: 13px;font-weight: 600;"> ''|| ''FINALIZADO'' ||''</span> '' --FINALIZADO',
'            ELSE ''<span style="color:#9E9E9E;font-size: 13px;font-weight: 600;"> ''|| ''STATUS'' ||''</span> ''',
'       END CARD_SUBTITLE,',
'            ',
'       E.ID ID_ASSISTENCIA, ',
'       ',
unistr('       ''<b>Opera\00E7\00E3o: </b>''                      || E.OPERACAO                                             ||''<br>''||'),
unistr('       ''<b>Abertura da Assist\00EAncia: </b>''       || TO_CHAR(E.DATA_ABERTURA, ''DD/MM/YYYY HH24:MI:SS'')      ||''<br>''||'),
unistr('       ''<b>Finaliza\00E7\00E3o da Assist\00EAncia: </b>''    || TO_CHAR(E.DATA_FINALIZACAO, ''DD/MM/YYYY HH24:MI:SS'')   ||''<br>''||'),
unistr('	   ''<b>N\00BA Assist\00EAncia: </b>''                || E.NR_ASSISTENCIA                                       ||''<br>''||'),
unistr('       ''<b>N\00BA Expediente: </b>''                 || E.NR_EXPEDIENTE                                        ||''<br>''||'),
unistr('       ''<b>Servi\00E7o: </b>''                       || E.SERVICO                                              ||''<br>'' CARD_TEXT,'),
'       ',
'       '''' CARD_SUBTEXT, ',
'	   '''' CARD_LINK',
'',
'  FROM RMS_EXPEDIENTE            E,',
'       RMS_API_EXPEDIENTE_TEMP   AET,',
'       RMS_EXPEDIENTE_ARQUIVO    EA,     ',
'       RMS_CLIENTE_BENEFICIARIO  CB',
' WHERE E.ID                      = AET.ID_EXPEDIENTE',
'   AND AET.ID_EXPEDIENTE_ARQUIVO = EA.ID_EXPEDIENTE_ARQUIVO',
'   AND LPAD(E.CPF_PLACA, 11, 0)  = CB.CPF',
'   /*AND CB.CPF                    = :CPF',
'   AND CB.ID_CLIENTE             = :ID_CLIENTE',
'   AND CB.ID_CLIENTE_CONTRATO    = :ID_CLIENTE_CONTRATO*/',
'   ',
'   --AND STATUS NOT IN (''FECHADO'', ''CANCELADO'')',
'  ',
'   AND ((:P106_FILTRO_BENEFICIARIO IS NOT NULL ',
'     AND CB.ID = :P106_FILTRO_BENEFICIARIO) ',
'	 OR (:P106_FILTRO_BENEFICIARIO IS NULL ',
'	  AND CB.ID IN (SELECT ID',
'                      FROM VW_BENEFICIARIO_PORTAL',
'                     WHERE ID_CLIENTE_BENEFICIARIO_TITULAR = :GLOBAL_ID_CLIENTE_BENEFICIARIO',
'                    UNION',
'                    SELECT ID',
'                      FROM VW_BENEFICIARIO_PORTAL',
'                     WHERE ID = :GLOBAL_ID_CLIENTE_BENEFICIARIO)))',
'                     ',
'   AND ((:P106_SITUACAO IS NOT NULL ',
'     AND E.STATUS IN (SELECT COLUMN_VALUE',
'                           FROM TABLE(STRING_CONVERSION_K.STRING_TO_ROWS(:P106_SITUACAO, '':'')))) ',
'     OR (:P106_SITUACAO IS NULL))                      ',
'    ',
' ORDER BY E.DATA_ABERTURA DESC'))
,p_ajax_enabled=>'Y'
,p_lazy_loading=>false
,p_query_row_template=>wwv_flow_imp.id(401091584415715749)
,p_query_num_rows=>15
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_no_data_found=>unistr('<div class="dados" style="text-align: center; font-size: 15px; " > Nenhuma assist\00EAncia foi encontrada. </div>')
,p_query_num_rows_type=>'NEXT_PREVIOUS_LINKS'
,p_pagination_display_position=>'BOTTOM_RIGHT'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(185431738485012488)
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
 p_id=>wwv_flow_imp.id(185432218299012490)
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
 p_id=>wwv_flow_imp.id(131738984023137697)
,p_query_column_id=>3
,p_column_alias=>'ID_ASSISTENCIA'
,p_column_display_sequence=>90
,p_column_heading=>'Id Assistencia'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(185432622040012491)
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
 p_id=>wwv_flow_imp.id(185433374344012495)
,p_query_column_id=>5
,p_column_alias=>'CARD_SUBTEXT'
,p_column_display_sequence=>60
,p_column_heading=>'Card Subtext'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(185433032042012493)
,p_query_column_id=>6
,p_column_alias=>'CARD_LINK'
,p_column_display_sequence=>40
,p_column_heading=>'Card Link'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(185434985136012501)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(504699724514990866)
,p_button_name=>'BTN_LIMPAR'
,p_button_static_id=>'botaoLimparPesquisa'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--large:t-Button--simple:t-Button--iconRight:t-Button--gapLeft:t-Button--gapRight'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Limpar pesquisa'
,p_button_position=>'NEXT'
,p_button_alignment=>'RIGHT'
,p_icon_css_classes=>'fa-check-circle-o'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(185435333887012502)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(504699724514990866)
,p_button_name=>'BTN_PESQUISAR'
,p_button_static_id=>'btnPesquisar'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--large:t-Button--iconRight:t-Button--gapLeft'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'Pesquisar'
,p_button_position=>'NEXT'
,p_button_alignment=>'RIGHT'
,p_icon_css_classes=>'fa-search'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(185435818512012502)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(504699724514990866)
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
 p_id=>wwv_flow_imp.id(185438672309012515)
,p_branch_name=>'BTN_LIMPAR_PESQUISA'
,p_branch_action=>'f?p=&APP_ID.:106:&SESSION.::&DEBUG.:106::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_when_button_id=>wwv_flow_imp.id(185434985136012501)
,p_branch_sequence=>40
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(131739128281137698)
,p_name=>'P106_MOBILE'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(762199775168556737)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(251185712243516440)
,p_name=>'P106_SITUACAO'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(762199775168556737)
,p_prompt=>unistr('Busque pela situa\00E7\00E3o')
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>'STATIC:Em Andamento;ANDAMENTO,Finalizado;FINALIZADO,Concluida;CONCLUIDA'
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
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(251186140049516441)
,p_name=>'P106_FILTRO_BENEFICIARIO'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(762199775168556737)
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
 p_id=>wwv_flow_imp.id(251186573469516441)
,p_name=>'P106_PAGE_RETORNO'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(762199775168556737)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(185436390467012510)
,p_name=>'ADCheckMobile'
,p_event_sequence=>30
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'ready'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(185436928420012512)
,p_event_id=>wwv_flow_imp.id(185436390467012510)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attribute_01=>'checkMobile();'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(185438217265012513)
,p_name=>'ADEscondeRelatorio'
,p_event_sequence=>40
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'ready'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(185437300579012513)
,p_name=>'AD_CLOSE_DIALOG'
,p_event_sequence=>50
,p_triggering_element_type=>'JAVASCRIPT_EXPRESSION'
,p_triggering_element=>'window'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosecanceldialog'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(185437799838012513)
,p_event_id=>wwv_flow_imp.id(185437300579012513)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(571642863139639084)
,p_attribute_01=>'N'
);
wwv_flow_imp.component_end;
end;
/
