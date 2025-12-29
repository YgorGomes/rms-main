prompt --application/pages/page_00030
begin
--   Manifest
--     PAGE: 00030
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
 p_id=>30
,p_name=>'RMS-ESCOLHER-BENIFICIARIO-TELECONSULTA'
,p_alias=>'PNB-ESCOLHER-BENIFICIARIO-TELECONSULTA'
,p_page_mode=>'MODAL'
,p_step_title=>unistr('Formul\00E1rio Telemedicina')
,p_warn_on_unsaved_changes=>'N'
,p_autocomplete_on_off=>'OFF'
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'#SelecionePaciente_heading{',
'    margin-top: -25px;',
'}',
'',
'#btnEnviarSolicitacao{',
'    width: 160px;',
'}',
'',
'#btnVoltarAgendamentos{',
'    width: 160px;',
'}',
'',
'.t-Form--large .t-Form-fieldContainer--floatingLabel .apex-item-textarea, .t-Form-fieldContainer--floatingLabel.t-Form-fieldContainer--large .apex-item-textarea {',
'    font-size: 15px;',
'    border-radius: 8px;',
'}',
'',
'.t-Form--large .t-Form-fieldContainer--floatingLabel .apex-item-select, .t-Form--large .t-Form-fieldContainer--floatingLabel .apex-item-text, .t-Form-fieldContainer--floatingLabel.t-Form-fieldContainer--large .apex-item-select, .t-Form-fieldContainer'
||'--floatingLabel.t-Form-fieldContainer--large .apex-item-text {',
'    font-size: 14px;',
'    background-color: #f2f2f2!important;',
'    border-radius: 8px;',
'}',
'',
'.t-Form--large .t-Form-fieldContainer--floatingLabel.apex-item-wrapper--baseline .t-Form-label, .t-Form--large .t-Form-fieldContainer--floatingLabel.apex-item-wrapper--checkbox .t-Form-label, .t-Form--large .t-Form-fieldContainer--floatingLabel.apex-'
||'item-wrapper--file .t-Form-label, .t-Form--large .t-Form-fieldContainer--floatingLabel.apex-item-wrapper--markdown-editor .t-Form-label, .t-Form--large .t-Form-fieldContainer--floatingLabel.apex-item-wrapper--mdeditor .t-Form-label, .t-Form--large .t'
||'-Form-fieldContainer--floatingLabel.apex-item-wrapper--pct-graph .t-Form-label, .t-Form--large .t-Form-fieldContainer--floatingLabel.apex-item-wrapper--radiogroup .t-Form-label, .t-Form--large .t-Form-fieldContainer--floatingLabel.apex-item-wrapper--'
||'shuttle .t-Form-label, .t-Form--large .t-Form-fieldContainer--floatingLabel.apex-item-wrapper--star-rating .t-Form-label, .t-Form--large .t-Form-fieldContainer--floatingLabel.apex-item-wrapper--yes-no .t-Form-label, .t-Form-fieldContainer--floatingLa'
||'bel.t-Form-fieldContainer--large.apex-item-wrapper--baseline .t-Form-label, .t-Form-fieldContainer--floatingLabel.t-Form-fieldContainer--large.apex-item-wrapper--checkbox .t-Form-label, .t-Form-fieldContainer--floatingLabel.t-Form-fieldContainer--lar'
||'ge.apex-item-wrapper--file .t-Form-label, .t-Form-fieldContainer--floatingLabel.t-Form-fieldContainer--large.apex-item-wrapper--markdown-editor .t-Form-label, .t-Form-fieldContainer--floatingLabel.t-Form-fieldContainer--large.apex-item-wrapper--mdedi'
||'tor .t-Form-label, .t-Form-fieldContainer--floatingLabel.t-Form-fieldContainer--large.apex-item-wrapper--pct-graph .t-Form-label, .t-Form-fieldContainer--floatingLabel.t-Form-fieldContainer--large.apex-item-wrapper--radiogroup .t-Form-label, .t-Form-'
||'fieldContainer--floatingLabel.t-Form-fieldContainer--large.apex-item-wrapper--shuttle .t-Form-label, .t-Form-fieldContainer--floatingLabel.t-Form-fieldContainer--large.apex-item-wrapper--star-rating .t-Form-label, .t-Form-fieldContainer--floatingLabe'
||'l.t-Form-fieldContainer--large.apex-item-wrapper--yes-no .t-Form-label {',
'    padding-left: 0;',
'    padding-right: 0;',
'    color: #CE1D1D;',
'    font-size: 15px;',
'    font-weight: 600;',
'}',
'',
'.t-Cards--compact .t-Card-desc {',
'    font-size: 14px;',
'    line-height: 17px;',
'}',
'',
'.t-Cards--compact .t-Card-title{',
'    font-size: 15px;',
'    margin: 0;',
'    font-weight: 600;',
'    color: #CE1D1D;',
'}',
'',
'#SolicitarAgendamento_heading{',
'    color: #CE1D1D;',
'    font-size: 22px;',
'    font-weight: 600;',
'    margin-left: 5px;',
'}',
'',
unistr('/*Retira espa\00E7amento do t\00EDtulo da regi\00E3o*/'),
'.t-Region-headerItems--title {',
'    flex-grow: 1;',
'    text-align: left;',
'    padding: 0px;',
'    padding-bottom: 0px;',
'    display: flex;',
'    align-items: center;',
'}',
'',
unistr('/*Bot\00E3oPaciente*/'),
'#DIVButton {',
'    background-color: #CE1D1D;',
'    border: transparent;',
'    color: #f0f0f0;',
'    font-size: 13px;',
'    vertical-align: middle;',
'    width: 100px;',
'    height: 30px;',
'    border-radius: 8px 0px 8px 8px;',
'    margin: 5px;',
'}',
'',
unistr('/*Bot\00E3o Selecione do Card alinhado a direita*/'),
'.t-Card-info {',
'    font-size: 1.1rem;',
'    line-height: 1.6rem;',
'    margin-top: 12px;',
'    overflow: hidden;',
'    text-overflow: ellipsis;',
'    text-align: right;',
'}',
'',
unistr('/*T\00EDtulos das regi\00F5es*/'),
'.t-Region-title {',
'    display: inline-block;',
'    margin: 0;',
'    font-size: 15px;',
'    font-weight: 600;',
'    margin-bottom: 10px;',
'    color: #CE1D1D;',
'}',
'',
'/*Card paciente*/',
'.t-Card-wrap {',
'    border-radius: 8px;',
'    background-color: #f2f2f2;',
'    box-shadow: 0 -1px 0 rgba(0,0,0,.05) inset;',
'    border-color: #E1E1E1;',
'}',
'',
unistr('/*Espa\00E7amento do Card Paciente*/'),
'.t-Card {',
'    margin: 15px;',
'}',
'',
'/*TitleCard Paciente*/',
'.t-Card-title {',
'    color: #1d3c85;',
'}',
'',
'/*SubtitleCard Paciente*/',
'.t-Card-desc {',
'    color: #CE1D1D;',
'}',
'',
'/*Retira linha do meio do Card*/',
'.t-Cards--compact .t-Card-titleWrap {',
'    box-shadow: 0 -1px 0 rgba(0, 0, 0, 0) inset;',
'}',
'',
'.col col-10 apex-col-auto{',
'    width: 81%;',
'}',
'',
'.col col-2 {',
'    width: 19%;',
'}',
'',
unistr('/*Retirando pagina\00E7\00E3o dos cards de Beneficiario*/'),
'.t-Report-pagination, .t-Report-pagination table, .t-Report-report {',
'    display: none;',
'}',
'',
'#P4_DSP_VALOR_DISPLAY{',
'    padding: 0px;',
'    margin-top: 0px;',
'    background-color: transparent;',
'    font-size: 18px;',
'    font-weight: 400;',
'    border: 0px;',
'    color: #1d3c85;',
'}',
'',
'#P4_DSP_ESPECIALIDADE_DISPLAY{',
'	    padding: 0px;',
'    margin-top: 0px;',
'    background-color: transparent;',
'    font-size: 18px;',
'    font-weight: 400;',
'    border: 0px;',
'    color: #1d3c85;',
'}',
'',
'#P4_DSP_PRESTADOR_DISPLAY {',
'    padding-left: 0px;',
'    background-color: transparent;',
'    border: transparent;',
'    font-size: 18px;',
'    font-weight: 400;',
'    margin-top: -20px;',
'    margin-bottom: -12px;',
'    color: #1d3c85;',
'}',
'',
'@media screen and (max-width: 360px) {',
'/*Check box um em baixo do outro*/',
'.apex-item-group--rc .apex-item-grid-row {',
'    display: inline-grid;',
'}',
'    ',
unistr('/*Check box preenchendo a regi\00E3o inteira Sintomas*/'),
'.apex-item-group--rc .apex-item-option:first-child:nth-last-child(6), .apex-item-group--rc .apex-item-option:first-child:nth-last-child(6)~.apex-item-option {',
'    width: 100%;',
'}',
'',
unistr('/*Check box preenchendo a regi\00E3o inteira Retorno*/'),
'.apex-item-group--rc .apex-item-option:first-child:nth-last-child(3), .apex-item-group--rc .apex-item-option:first-child:nth-last-child(3)~.apex-item-option {',
'    width: 100%;',
'}',
'',
unistr('/*Check box preenchendo a regi\00E3o inteira Dia semana*/'),
'.apex-item-group--rc .apex-item-option:first-child:nth-last-child(7), .apex-item-group--rc .apex-item-option:first-child:nth-last-child(7)~.apex-item-option, .apex-item-group--rc .apex-item-option:first-child:nth-last-child(8), .apex-item-group--rc .'
||'apex-item-option:first-child:nth-last-child(8)~.apex-item-option {',
'    width: 100%;',
'}',
'',
unistr('/*Check box preenchendo a regi\00E3o inteira Periodo*/'),
'.apex-item-group--rc .apex-item-option:first-child:nth-last-child(4), .apex-item-group--rc .apex-item-option:first-child:nth-last-child(4)~.apex-item-option, .apex-item-group--rc .apex-item-option:first-child:nth-last-child(5), .apex-item-group--rc .'
||'apex-item-option:first-child:nth-last-child(5)~.apex-item-option {',
'    width: 100%;',
'}',
'    ',
'.apex-item-group--rc .apex-item-option {',
'  float: inherit;',
'  display: block;',
'}',
'',
'.apex-item-group--rc .apex-item-option:first-child:nth-last-child(6), .apex-item-group--rc .apex-item-option:first-child:nth-last-child(6)~.apex-item-option {',
'width: 100%;',
'}',
'    ',
'.apex-item-group--rc .apex-item-option:first-child:nth-last-child(4), .apex-item-group--rc .apex-item-option:first-child:nth-last-child(4)~.apex-item-option, .apex-item-group--rc .apex-item-option:first-child:nth-last-child(5), .apex-item-group--rc .'
||'apex-item-option:first-child:nth-last-child(5)~.apex-item-option {',
'    width: 100%;',
'}',
'    ',
'.apex-item-group--rc .apex-item-option:first-child:nth-last-child(3), .apex-item-group--rc .apex-item-option:first-child:nth-last-child(3)~.apex-item-option {',
'    width: 100%;',
'}',
'    ',
'.t-Form--large .t-Form-fieldContainer--floatingLabel .t-Form-label, .t-Form-fieldContainer--floatingLabel.t-Form-fieldContainer--large .t-Form-label {',
'    font-size: 14px;',
'    line-height: 55px;',
'    padding: 0px 12px;',
'}',
'    ',
'#P4_ESCOLHER_CIDADE_LABEL {',
'    font-size: 12px;',
'}',
'}',
'',
'@media screen and (max-width: 320px){',
'.t-Form--large .t-Form-fieldContainer--floatingLabel .t-Form-label, .t-Form-fieldContainer--floatingLabel.t-Form-fieldContainer--large .t-Form-label {',
'    font-size: 11px;',
'    line-height: 55px;',
'    padding: 0px 12px;',
'}',
'}',
'',
'.i-h190>.t-Region-bodyWrap>.t-Region-body {',
'    height: 190px!important;',
'}',
'',
'#R9857693840802150_cards{',
'    margin-top: 10px;',
'    margin-bottom: 10px;',
'}'))
,p_step_template=>wwv_flow_imp.id(251255879017003865)
,p_page_template_options=>'#DEFAULT#'
,p_dialog_height=>'800'
,p_dialog_width=>'1200'
,p_page_component_map=>'03'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(219638386515972139)
,p_plug_name=>'Buttons'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(401049327609715723)
,p_plug_display_sequence=>10
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_display_point=>'REGION_POSITION_03'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(465797962854146891)
,p_plug_name=>unistr('Orienta\00E7\00E3o e Telemedicina')
,p_region_name=>'SolicitarAgendamento'
,p_region_template_options=>'#DEFAULT#:t-Region--showIcon:t-Region--stacked:t-Region--scrollBody:t-Form--slimPadding:t-Form--large:margin-bottom-none'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>30
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_grid_column_span=>11
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(441327293392467792)
,p_name=>unistr('Selecione o Paciente para Orienta\00E7\00E3o/Telemedicina')
,p_region_name=>'SelecionePaciente'
,p_parent_plug_id=>wwv_flow_imp.id(465797962854146891)
,p_template=>wwv_flow_imp.id(401075721993715737)
,p_display_sequence=>20
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--textContent:t-Region--hiddenOverflow:margin-top-lg'
,p_component_template_options=>'#DEFAULT#:t-Cards--compact:t-Cards--4cols:t-Cards--animRaiseCard:t-Report--hideNoPagination'
,p_display_point=>'SUB_REGIONS'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT NOME                                                   CARD_TITLE,',
'       SUBSTR(UPPER(NOME),1,2)                                CARD_INITIALS,',
'       ''<strong>CPF:   </strong>''      || CPF||'' <br>''||',
'       ''<strong>Nascimento: </strong>'' || DATA_NASCIMENTO CARD_TEXT,',
'       ',
'       CASE WHEN :P30_ID_BENEFICIARIO IS NULL THEN',
'        ''<a href="#" alt="''||ID||''" class="selecionarBeneficiario"> <button id="DIVButton" type="button">Selecionar</button>  </a>''',
'       END                                                    CARD_SUBTEXT,',
'       ID',
'  FROM (SELECT CLBE.NOME                   NOME,',
'               FNC_MASK_CNPJ_CPF(CLBE.CPF) CPF,',
'               CLBE.SEXO,',
'               CLBE.DATA_NASCIMENTO,',
'               CLBE.ID,',
'               1 ORDEM,',
'               CLBE.ID_BENEFICIARIO_TIPO,',
'               CLBE.ID_GRAU_PARENTESCO,',
'               GRPA.DESCRICAO GRAU_PARENTESCO',
'          FROM RMS_CLIENTE_BENEFICIARIO CLBE,',
'               RMS_GRAU_PARENTESCO      GRPA',
'         WHERE GRPA.ID(+) = CLBE.ID_GRAU_PARENTESCO',
'           AND CLBE.CPF   = :GLOBAL_APP_USER',
'        UNION ALL',
'        SELECT CLBE_DEP.NOME                   NOME,',
'               FNC_MASK_CNPJ_CPF(CLBE_DEP.CPF) CPF,',
'               CLBE_DEP.SEXO,',
'               CLBE_DEP.DATA_NASCIMENTO,',
'               CLBE_DEP.ID,',
'               2 ORDEM,',
'               CLBE_DEP.ID_BENEFICIARIO_TIPO,',
'               CLBE_DEP.ID_GRAU_PARENTESCO,',
'               GRPA.DESCRICAO GRAU_PARENTESCO',
'          FROM RMS_CLIENTE_BENEFICIARIO CLBE_DEP,',
'               RMS_GRAU_PARENTESCO      GRPA',
'         WHERE GRPA.ID(+)           = CLBE_DEP.ID_GRAU_PARENTESCO',
'           AND CLBE_DEP.CPF_TITULAR = :GLOBAL_APP_USER',
'        ORDER BY ORDEM, NOME)',
' WHERE ((:P30_ID_BENEFICIARIO IS NOT NULL',
'     AND ID = :P30_ID_BENEFICIARIO)',
'     OR (:P30_ID_BENEFICIARIO IS NULL))'))
,p_ajax_items_to_submit=>'P30_ID_BENEFICIARIO'
,p_lazy_loading=>false
,p_query_row_template=>wwv_flow_imp.id(401091584415715749)
,p_query_num_rows=>15
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_show_nulls_as=>'-'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(367506890642687038)
,p_query_column_id=>1
,p_column_alias=>'CARD_TITLE'
,p_column_display_sequence=>2
,p_column_heading=>'Card Title'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(367507314126687039)
,p_query_column_id=>2
,p_column_alias=>'CARD_INITIALS'
,p_column_display_sequence=>5
,p_column_heading=>'Card Initials'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(367507663000687040)
,p_query_column_id=>3
,p_column_alias=>'CARD_TEXT'
,p_column_display_sequence=>3
,p_column_heading=>'Card Text'
,p_column_format=>'PCT_GRAPH:::'
,p_disable_sort_column=>'N'
,p_display_as=>'WITHOUT_MODIFICATION'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(367508062876687040)
,p_query_column_id=>4
,p_column_alias=>'CARD_SUBTEXT'
,p_column_display_sequence=>4
,p_column_heading=>'Card Subtext'
,p_column_format=>'PCT_GRAPH:::'
,p_disable_sort_column=>'N'
,p_display_as=>'WITHOUT_MODIFICATION'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(367508518856687040)
,p_query_column_id=>5
,p_column_alias=>'ID'
,p_column_display_sequence=>1
,p_column_heading=>'Id'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(447604846054162255)
,p_plug_name=>'Prestador'
,p_region_name=>'divPrestador'
,p_parent_plug_id=>wwv_flow_imp.id(465797962854146891)
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--stacked:t-Region--scrollBody:margin-top-sm:margin-left-none:margin-right-none'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>10
,p_plug_display_point=>'SUB_REGIONS'
,p_plug_display_condition_type=>'ITEM_IS_NOT_NULL'
,p_plug_display_when_condition=>'P30_ID_PRESTADOR'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(515367629942085382)
,p_plug_name=>'dialogErro'
,p_region_template_options=>'#DEFAULT#:t-Region--removeHeader:t-Region--noUI:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>151
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<script>',
'    Swal.fire({',
'                  icon: ''error'',',
'                  title: ''Oops...'',',
unistr('                  text: ''Favor preencher os campos obrigat\00F3rios'''),
'              })',
'</script>'))
,p_plug_display_condition_type=>'VAL_OF_ITEM_IN_COND_EQ_COND2'
,p_plug_display_when_condition=>'P30_RETORNO'
,p_plug_display_when_cond2=>'0'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(367509322046687043)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(441327293392467792)
,p_button_name=>'Cancelar'
,p_button_action=>'DEFINED_BY_DA'
,p_button_template_options=>'#DEFAULT#:t-Button--large:t-Button--danger:t-Button--iconLeft:t-Button--hoverIconPush'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>unistr('Cancelar Solicita\00E7\00E3o')
,p_button_position=>'BELOW_BOX'
,p_button_alignment=>'RIGHT'
,p_warn_on_unsaved_changes=>null
,p_button_condition_type=>'NEVER'
,p_icon_css_classes=>'fa-times-circle'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(220332805531632043)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(219638386515972139)
,p_button_name=>'BTN_MENU_PRINCIPAL'
,p_button_static_id=>'btnVoltarMenu'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--primary:t-Button--iconLeft:t-Button--hoverIconPush'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'Voltar'
,p_button_position=>'BOTTOM'
,p_button_alignment=>'LEFT'
,p_button_redirect_url=>'f?p=&APP_ID.:6:&SESSION.::&DEBUG.:6::'
,p_icon_css_classes=>'fa-arrow-left'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(367533045016687102)
,p_branch_name=>'BTN_CHAMA_TELECONSULTA'
,p_branch_action=>'f?p=&APP_ID.:20:&SESSION.::&DEBUG.:20:P20_ID_BENEFICIARIO:&P30_ID_BENEFICIARIO.&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>10
,p_branch_condition_type=>'REQUEST_EQUALS_CONDITION'
,p_branch_condition=>'CHAMAR_TELECONSULTA'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(367533928916687103)
,p_branch_name=>'BTN_VOLTAR'
,p_branch_action=>'f?p=&APP_ID.:&P30_PAGE_RETORNO.:&SESSION.::&DEBUG.:RP::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>20
,p_branch_condition_type=>'REQUEST_EQUALS_CONDITION'
,p_branch_condition=>'Voltar'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(367509636702687043)
,p_name=>'P30_RETORNO'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(441327293392467792)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(367510038415687047)
,p_name=>'P30_OUT_NUM_PROTOCOLO'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(441327293392467792)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(367510437699687047)
,p_name=>'P30_MENSAGEM'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(441327293392467792)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(367510852168687047)
,p_name=>'P30_NUM_PROTOCOLO'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(441327293392467792)
,p_prompt=>unistr('N\00BA Protocolo')
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_tag_attributes=>'readonly'
,p_display_when=>'P30_ID'
,p_display_when_type=>'ITEM_IS_NOT_NULL'
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_template_options=>'#DEFAULT#'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(367511263200687048)
,p_name=>'P30_STATUS'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(441327293392467792)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(367511642287687048)
,p_name=>'P30_ID'
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(441327293392467792)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(367512078927687048)
,p_name=>'P30_ID_BENEFICIARIO'
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_imp.id(441327293392467792)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(367512515017687048)
,p_name=>'P30_ID_PRESTADOR_ESPECIALIDADE'
,p_item_sequence=>90
,p_item_plug_id=>wwv_flow_imp.id(441327293392467792)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(367515756992687053)
,p_name=>'P30_ID_PRESTADOR'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(447604846054162255)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(367516225350687054)
,p_name=>'P30_DSP_PRESTADOR'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(447604846054162255)
,p_use_cache_before_default=>'NO'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT PRSE.DESCRICAO||'' ''||NVL(PRES.NOME_FANTASIA,PRES.RAZAO_SOCIAL)||chr(13)||chr(13)||chr(10)||'' ''||',
'       PRES.LOGRADOURO||'',''||PRES.NUMERO||'' ''||PRES.COMPLEMENTO||'' - ''||PRES.BAIRRO||'' - ''||PRES.CIDADE||'' - ''||PRES.UF PRESTADOR',
'  FROM RMS_PRESTADOR          PRES,',
'       RMS_PRESTADOR_SEGMENTO PRSE',
' WHERE PRSE.ID = PRES.ID_PRESTADOR_SEGMENTO',
'   AND PRES.ID = :P30_ID_PRESTADOR;'))
,p_source_type=>'QUERY'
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
 p_id=>wwv_flow_imp.id(367516609551687054)
,p_name=>'P30_DSP_ESPECIALIDADE'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(447604846054162255)
,p_use_cache_before_default=>'NO'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ESPE.NOME',
'  FROM RMS_PRESTADOR_ESPECIALIDADE PRES,',
'       RMS_ESPECIALIDADE           ESPE',
' WHERE ESPE.ID = PRES.ID_ESPECIALIDADE',
'   AND PRES.ID = :P30_ID_PRESTADOR_ESPECIALIDADE'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_display_when=>'P30_ID_PRESTADOR'
,p_display_when_type=>'ITEM_IS_NOT_NULL'
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_template_options=>'#DEFAULT#:t-Form-fieldContainer--large'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(367516956991687055)
,p_name=>'P30_DSP_VALOR'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(447604846054162255)
,p_use_cache_before_default=>'NO'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ''R$ ''||FNC_MASCARA_MONETARIA(VLR_CLINICA_REDEMAIS)',
'  FROM RMS_PRESTADOR_ESPECIALIDADE PRES,',
'       RMS_ESPECIALIDADE           ESPE',
' WHERE ESPE.ID = PRES.ID_ESPECIALIDADE',
'   AND PRES.ID = :P30_ID_PRESTADOR_ESPECIALIDADE'))
,p_source_type=>'QUERY'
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
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(367524116766687089)
,p_validation_name=>'VLD_BENEFICIARIO'
,p_validation_sequence=>50
,p_validation=>'P30_ID_BENEFICIARIO'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>'Favor escolher o Paciente.'
,p_validation_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'IF :REQUEST = ''CREATE'' AND :P30_ID_PRESTADOR IS NULL THEN',
' RETURN TRUE;',
'END IF;'))
,p_validation_condition2=>'PLSQL'
,p_validation_condition_type=>'FUNCTION_BODY'
,p_associated_item=>wwv_flow_imp.id(367512078927687048)
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(367530554223687098)
,p_name=>'AD_SELECIONA_BENEFICIARIO'
,p_event_sequence=>60
,p_triggering_element_type=>'JQUERY_SELECTOR'
,p_triggering_element=>'.selecionarBeneficiario'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'click'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(367531129116687098)
,p_event_id=>wwv_flow_imp.id(367530554223687098)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P30_ID_BENEFICIARIO'
,p_attribute_01=>'$("#P30_ID_BENEFICIARIO").val($(this.triggeringElement).attr(''alt''));'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(367531600989687099)
,p_event_id=>wwv_flow_imp.id(367530554223687098)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P30_ID_BENEFICIARIO'
,p_attribute_01=>'N'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(367532046468687099)
,p_event_id=>wwv_flow_imp.id(367530554223687098)
,p_event_result=>'TRUE'
,p_action_sequence=>30
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_SET_VALUE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P30_ESCOLHER_CIDADE'
,p_attribute_01=>'STATIC_ASSIGNMENT'
,p_attribute_02=>'S'
,p_attribute_09=>'N'
,p_wait_for_result=>'Y'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(367532632237687099)
,p_event_id=>wwv_flow_imp.id(367530554223687098)
,p_event_result=>'TRUE'
,p_action_sequence=>40
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_SUBMIT_PAGE'
,p_attribute_01=>'CHAMAR_TELECONSULTA'
,p_attribute_02=>'N'
);
wwv_flow_imp.component_end;
end;
/
