prompt --application/pages/page_00053
begin
--   Manifest
--     PAGE: 00053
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
 p_id=>53
,p_name=>'COPIA PAG 4'
,p_alias=>'COPIA-PAG-4'
,p_step_title=>'COPIA PAG 4'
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
'    color: #1d3c85;',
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
'}',
'',
'/*Icones Nav*/',
'.IconHome {',
'    background-image: url(#APP_IMAGES#home.png);',
'    width: 27px!important;',
'    height: 27px!important;',
'    background-size: 25px 25px;',
'    background-repeat: no-repeat;',
'    background-position: center;',
'}',
'',
'.IconTeleconsulta {',
'    background-image: url(#APP_IMAGES#teleconsulta.png);',
'    width: 27px!important;',
'    height: 27px!important;',
'    background-size: 25px 25px;',
'    background-repeat: no-repeat;',
'    background-position: center;',
'}',
'',
'.IconConsultas {',
'    background-image: url(#APP_IMAGES#consultas.png);',
'    width: 27px!important;',
'    height: 27px!important;',
'    background-size: 25px 25px;',
'    background-repeat: no-repeat;',
'    background-position: center;',
'}',
'',
'.IconExames {',
'    background-image: url(#APP_IMAGES#exames.png);',
'    width: 27px!important;',
'    height: 27px!important;',
'    background-size: 25px 25px;',
'    background-repeat: no-repeat;',
'    background-position: center;',
'}',
'',
'.IconAgendamentos {',
'    background-image: url(#APP_IMAGES#agendamento.png);',
'    width: 27px!important;',
'    height: 27px!important;',
'    background-size: 25px 25px;',
'    background-repeat: no-repeat;',
'    background-position: center;',
'}',
'',
'.IconNotificacoes {',
'    background-image: url(#APP_IMAGES#notificacoes.png);',
'    width: 27px!important;',
'    height: 27px!important;',
'    background-size: 25px 25px;',
'    background-repeat: no-repeat;',
'    background-position: center;',
'}',
'',
'.IconCarteirinha {',
'    background-image: url(#APP_IMAGES#carteirinha.png);',
'    width: 27px!important;',
'    height: 27px!important;',
'    background-size: 25px 25px;',
'    background-repeat: no-repeat;',
'    background-position: center;',
'}',
'',
'.IconPerfil {',
'    background-image: url(#APP_IMAGES#perfil.png);',
'    width: 27px!important;',
'    height: 27px!important;',
'    background-size: 25px 25px;',
'    background-repeat: no-repeat;',
'    background-position: center;',
'}',
'',
'.IconDependentes {',
'    background-image: url(#APP_IMAGES#perfil.png);',
'    width: 27px!important;',
'    height: 27px!important;',
'    background-size: 25px 25px;',
'    background-repeat: no-repeat;',
'    background-position: center;',
'}',
'',
'.IconAjuda {',
'    background-image: url(#APP_IMAGES#ajuda.png);',
'    width: 27px!important;',
'    height: 27px!important;',
'    background-size: 25px 25px;',
'    background-repeat: no-repeat;',
'    background-position: center;',
'}',
'',
'.IconMedicamentosFarmacias {',
'    background-image: url(#APP_IMAGES#medicamentos.png);',
'    width: 27px!important;',
'    height: 27px!important;',
'    background-size: 25px 25px;',
'    background-repeat: no-repeat;',
'    background-position: center;',
'}',
'',
'#SolicitarAgendamento_heading{',
'    color: #333333;',
'    font-size: 22px;',
'    font-weight: 600;',
'    margin-left: 5px;',
'}',
'',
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
'    background-color: #ec0000;',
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
'    color: #333333;',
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
'    color: #333333;',
'}',
'',
'/*SubtitleCard Paciente*/',
'.t-Card-desc {',
'    color: #333333;',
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
,p_step_template=>wwv_flow_imp.id(403879592100264662)
,p_page_template_options=>'#DEFAULT#'
,p_page_component_map=>'03'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(492144653442797069)
,p_plug_name=>'Solicitar Agendamento'
,p_region_name=>'SolicitarAgendamento'
,p_region_template_options=>'#DEFAULT#:t-Region--showIcon:t-Region--noBorder:t-Region--scrollBody:t-Form--slimPadding:t-Form--large:margin-bottom-none'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>30
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_grid_column_span=>11
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(467673983981117970)
,p_name=>'Selecione o Paciente para Agendamento'
,p_region_name=>'SelecionePaciente'
,p_parent_plug_id=>wwv_flow_imp.id(492144653442797069)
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
'       CASE WHEN :P53_ID_BENEFICIARIO IS NULL THEN',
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
' WHERE ((:P53_ID_BENEFICIARIO IS NOT NULL',
'     AND ID = :P53_ID_BENEFICIARIO)',
'     OR (:P53_ID_BENEFICIARIO IS NULL))'))
,p_ajax_items_to_submit=>'P53_ID_BENEFICIARIO'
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
 p_id=>wwv_flow_imp.id(220259600661310701)
,p_query_column_id=>1
,p_column_alias=>'CARD_TITLE'
,p_column_display_sequence=>2
,p_column_heading=>'Card Title'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(220259935078310702)
,p_query_column_id=>2
,p_column_alias=>'CARD_INITIALS'
,p_column_display_sequence=>5
,p_column_heading=>'Card Initials'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(220260347598310702)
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
 p_id=>wwv_flow_imp.id(220260780121310703)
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
 p_id=>wwv_flow_imp.id(220261148122310703)
,p_query_column_id=>5
,p_column_alias=>'ID'
,p_column_display_sequence=>1
,p_column_heading=>'Id'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(473220674964722661)
,p_plug_name=>unistr('Qual a melhor maneira de darmos o retorno da sua solicita\00E7\00E3o?')
,p_parent_plug_id=>wwv_flow_imp.id(492144653442797069)
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--noBorder:t-Region--scrollBody:t-Form--noPadding:t-Form--large:margin-top-sm:margin-left-none:margin-right-none'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>101
,p_plug_display_point=>'SUB_REGIONS'
,p_plug_display_condition_type=>'NEVER'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(473221275695722667)
,p_plug_name=>unistr('Possui alguma informa\00E7\00E3o adicional referente a sua solicita\00E7\00E3o? Caso tenha___ preencha abaixo')
,p_parent_plug_id=>wwv_flow_imp.id(492144653442797069)
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--noBorder:t-Region--hiddenOverflow:t-Form--noPadding:t-Form--large:margin-top-sm:margin-left-none:margin-right-none'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>121
,p_plug_display_point=>'SUB_REGIONS'
,p_plug_display_condition_type=>'NEVER'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(473951536642812433)
,p_plug_name=>'Prestador'
,p_region_name=>'divPrestador'
,p_parent_plug_id=>wwv_flow_imp.id(492144653442797069)
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--stacked:t-Region--scrollBody:margin-top-sm:margin-left-none:margin-right-none'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>10
,p_plug_display_point=>'SUB_REGIONS'
,p_plug_display_condition_type=>'ITEM_IS_NOT_NULL'
,p_plug_display_when_condition=>'P53_ID_PRESTADOR'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(473953752460812455)
,p_plug_name=>unistr('Possui algum sintoma que n\00E3o foi citado? Caso tenha___ preencha abaixo')
,p_parent_plug_id=>wwv_flow_imp.id(492144653442797069)
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--stacked:t-Region--scrollBody:t-Form--stretchInputs:margin-top-sm:margin-left-none:margin-right-sm'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>81
,p_plug_display_point=>'SUB_REGIONS'
,p_plug_display_condition_type=>'NEVER'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(492409640743127233)
,p_plug_name=>unistr('Quais s\00E3o seus sintomas?')
,p_parent_plug_id=>wwv_flow_imp.id(492144653442797069)
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--noBorder:t-Region--scrollBody:t-Form--stretchInputs:margin-top-sm:margin-bottom-none:margin-left-none:margin-right-sm'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>61
,p_plug_display_point=>'SUB_REGIONS'
,p_plug_display_condition_type=>'NEVER'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(492409701612127234)
,p_plug_name=>'Para um melhor atendimento___ informe os dados abaixo'
,p_parent_plug_id=>wwv_flow_imp.id(492144653442797069)
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--noBorder:t-Region--scrollBody:t-Form--noPadding:t-Form--large:margin-top-sm:margin-left-none:margin-right-none'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>111
,p_plug_display_point=>'SUB_REGIONS'
,p_plug_display_condition_type=>'NEVER'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(492409832120127235)
,p_plug_name=>'Procure por Especialidades ou Exames'
,p_parent_plug_id=>wwv_flow_imp.id(492144653442797069)
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--noBorder:t-Region--scrollBody:margin-top-sm:margin-right-none'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>40
,p_plug_display_point=>'SUB_REGIONS'
,p_plug_display_condition_type=>'NEVER'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(516715271506950132)
,p_plug_name=>unistr('Selecione a Prefer\00EAncia de seu Atendimento?')
,p_parent_plug_id=>wwv_flow_imp.id(492144653442797069)
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--noBorder:t-Region--scrollBody:margin-top-sm:margin-left-none:margin-right-sm'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>91
,p_plug_display_point=>'SUB_REGIONS'
,p_plug_display_condition_type=>'NEVER'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(541714320530735560)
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
,p_plug_display_when_condition=>'P53_RETORNO'
,p_plug_display_when_cond2=>'0'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(220261594244310703)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(467673983981117970)
,p_button_name=>'BTN_VOLTAR'
,p_button_static_id=>'btnVoltarAgendamentos'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--iconLeft:t-Button--hoverIconPush'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Voltar'
,p_button_position=>'BELOW_BOX'
,p_button_alignment=>'LEFT'
,p_button_redirect_url=>'f?p=&APP_ID.:3:&SESSION.::&DEBUG.:::'
,p_icon_css_classes=>'fa-arrow-left'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(220261968621310705)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(467673983981117970)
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
 p_id=>wwv_flow_imp.id(220266971785310710)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(473221275695722667)
,p_button_name=>'CREATE'
,p_button_static_id=>'btnEnviarSolicitacao'
,p_button_action=>'REDIRECT_URL'
,p_button_template_options=>'#DEFAULT#:t-Button--gapBottom'
,p_button_template_id=>wwv_flow_imp.id(401137767114715783)
,p_button_image_alt=>unistr('Enviar Solicita\00E7\00E3o')
,p_button_position=>'BELOW_BOX'
,p_button_alignment=>'RIGHT'
,p_button_redirect_url=>'javascript:saveButton(''CREATE'');'
,p_button_condition=>'P53_ID'
,p_button_condition_type=>'ITEM_IS_NULL'
,p_icon_css_classes=>'fa-plus-circle'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(220267399589310711)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(473221275695722667)
,p_button_name=>'Salvar'
,p_button_action=>'DEFINED_BY_DA'
,p_button_template_options=>'#DEFAULT#:t-Button--large:t-Button--success:t-Button--iconLeft:t-Button--hoverIconSpin'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'Salvar Protocolo'
,p_button_position=>'BELOW_BOX'
,p_button_alignment=>'RIGHT'
,p_warn_on_unsaved_changes=>null
,p_button_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT 1',
'  FROM BNF_PROTOCOLO',
' WHERE ID = :P53_ID',
'   AND STATUS NOT IN (''E'',''C'')'))
,p_button_condition_type=>'EXISTS'
,p_icon_css_classes=>'fa-refresh'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(220285883070310743)
,p_branch_name=>'BTN_CHAMA_AGENDAMENTO'
,p_branch_action=>'f?p=&APP_ID.:24:&SESSION.::&DEBUG.:24:P24_ID_BENEFICIARIO,P24_ESCOLHER_CIDADE,P24_ID_PRESTADOR_ESPECIALIDADE,P24_ID_PRESTADOR,P24_RETORNO,P24_TIPO_SOLICITACAO:&P53_ID_BENEFICIARIO.,S,&P53_ID_PRESTADOR_ESPECIALIDADE.,&P53_ID_PRESTADOR.,&P53_DSP_ESPECIALIDADE.,&P53_TIPO_SOLICITACAO.&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>10
,p_branch_condition_type=>'REQUEST_EQUALS_CONDITION'
,p_branch_condition=>'CHAMAR_AGENDAMENTO'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(220286655747310744)
,p_branch_name=>'BTN_VOLTAR'
,p_branch_action=>'f?p=&APP_ID.:&P53_PAGE_RETORNO.:&SESSION.::&DEBUG.:RP::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>20
,p_branch_condition_type=>'REQUEST_EQUALS_CONDITION'
,p_branch_condition=>'Voltar'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(220287046509310744)
,p_branch_name=>'BTN_SUCESSO_AO_CRIAR'
,p_branch_action=>'f?p=&APP_ID.:3:&SESSION.::&DEBUG.:RP,3:P3_SITUACAO,P3_PAGE_RETORNO:5,6&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>30
,p_branch_condition_type=>'REQUEST_IN_CONDITION'
,p_branch_condition=>'CREATE'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(220286315717310744)
,p_branch_name=>'BTN_ERRO_AO_CRIAR'
,p_branch_action=>'f?p=&APP_ID.:53:&SESSION.::&DEBUG.:RP::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>40
,p_branch_condition_type=>'FUNCTION_BODY'
,p_branch_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
' IF :P53_RETORNO = 0 THEN',
'  RETURN TRUE;',
' END IF;',
'END;'))
,p_branch_condition_text=>'PLSQL'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(220262395596310705)
,p_name=>'P53_RETORNO'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(467673983981117970)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(220262823458310707)
,p_name=>'P53_OUT_NUM_PROTOCOLO'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(467673983981117970)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(220263130096310707)
,p_name=>'P53_MENSAGEM'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(467673983981117970)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(220263589577310707)
,p_name=>'P53_NUM_PROTOCOLO'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(467673983981117970)
,p_prompt=>unistr('N\00BA Protocolo')
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_tag_attributes=>'readonly'
,p_display_when=>'P53_ID'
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
 p_id=>wwv_flow_imp.id(220263992197310707)
,p_name=>'P53_STATUS'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(467673983981117970)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(220264335204310708)
,p_name=>'P53_ID'
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(467673983981117970)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(220264751114310708)
,p_name=>'P53_ID_BENEFICIARIO'
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_imp.id(467673983981117970)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(220265176488310708)
,p_name=>'P53_ID_PRESTADOR_ESPECIALIDADE'
,p_item_sequence=>90
,p_item_plug_id=>wwv_flow_imp.id(467673983981117970)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(220265908972310709)
,p_name=>'P53_ID_CANAL_CONTATO'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(473220674964722661)
,p_prompt=>unistr('Escolha as op\00E7\00F5es')
,p_display_as=>'NATIVE_CHECKBOX'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT INITCAP(NOME_CANAL_CONTATO) NOME_CANAL_CONTATO, ',
'       ID_CANAL_CONTATO',
'  FROM CRM_CANAL_CONTATO',
' WHERE STATUS = 1',
'   AND TIPO_CANAL_CONTATO = ''RETORNO'''))
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_template_options=>'#DEFAULT#:t-Form-fieldContainer--large'
,p_lov_display_extra=>'NO'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_of_columns', '3')).to_clob
,p_multi_value_type=>'SEPARATED'
,p_multi_value_separator=>':'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(220266237290310709)
,p_name=>'P53_OUTRO_TELEFONE'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(473220674964722661)
,p_prompt=>unistr('Outro N\00FAmero de Telefone para Contato')
,p_placeholder=>unistr('Caso tenha outro n\00FAmero de Contato, digite aqui')
,p_display_as=>'PLUGIN_APEX MASK PLUGIN'
,p_cSize=>30
,p_cMaxlength=>12
,p_cHeight=>1
,p_colspan=>6
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_template_options=>'#DEFAULT#'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'attribute_01', '99-999999999',
  'attribute_02', 'N',
  'attribute_03', 'N',
  'attribute_04', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(220267751470310711)
,p_name=>'P53_OBSERVACAO'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(473221275695722667)
,p_prompt=>'Preencha aqui.'
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>30
,p_cHeight=>5
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_template_options=>'#DEFAULT#'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(220268460740310713)
,p_name=>'P53_TIPO_SOLICITACAO'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(473951536642812433)
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ESCA.TIPO_SOLICITACAO',
'  FROM RMS_PRESTADOR_ESPECIALIDADE PRES,',
'       RMS_ESPECIALIDADE           ESPE,',
'			 RMS_ESPECIALIDADE_CATEGORIA ESCA',
' WHERE ESPE.ID = PRES.ID_ESPECIALIDADE',
'   AND ESCA.ID = ESPE.ID_ESPECIALIDADE_CATEGORIA',
'	 AND PRES.ID =  :P53_ID_PRESTADOR_ESPECIALIDADE'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(220268887946310714)
,p_name=>'P53_ID_PRESTADOR'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(473951536642812433)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(220269305938310714)
,p_name=>'P53_DSP_PRESTADOR'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(473951536642812433)
,p_use_cache_before_default=>'NO'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT PRSE.DESCRICAO||'' ''||NVL(PRES.NOME_FANTASIA,PRES.RAZAO_SOCIAL)||chr(13)||chr(13)||chr(10)||'' ''||',
'       PRES.LOGRADOURO||'',''||PRES.NUMERO||'' ''||PRES.COMPLEMENTO||'' - ''||PRES.BAIRRO||'' - ''||PRES.CIDADE||'' - ''||PRES.UF PRESTADOR',
'  FROM RMS_PRESTADOR          PRES,',
'       RMS_PRESTADOR_SEGMENTO PRSE',
' WHERE PRSE.ID = PRES.ID_PRESTADOR_SEGMENTO',
'   AND PRES.ID = :P53_ID_PRESTADOR;'))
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
 p_id=>wwv_flow_imp.id(220269660640310715)
,p_name=>'P53_DSP_ESPECIALIDADE'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(473951536642812433)
,p_use_cache_before_default=>'NO'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ESPE.NOME',
'  FROM RMS_PRESTADOR_ESPECIALIDADE PRES,',
'       RMS_ESPECIALIDADE           ESPE',
' WHERE ESPE.ID = PRES.ID_ESPECIALIDADE',
'   AND PRES.ID = :P53_ID_PRESTADOR_ESPECIALIDADE'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_display_when=>'P53_ID_PRESTADOR'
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
 p_id=>wwv_flow_imp.id(220270079773310715)
,p_name=>'P53_DSP_VALOR'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(473951536642812433)
,p_use_cache_before_default=>'NO'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ''R$ ''||FNC_MASCARA_MONETARIA(VLR_CLINICA_REDEMAIS)',
'  FROM RMS_PRESTADOR_ESPECIALIDADE PRES,',
'       RMS_ESPECIALIDADE           ESPE',
' WHERE ESPE.ID = PRES.ID_ESPECIALIDADE',
'   AND PRES.ID = :P53_ID_PRESTADOR_ESPECIALIDADE'))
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
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(220270818160310716)
,p_name=>'P53_OUTROS_SINTOMAS'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(473953752460812455)
,p_prompt=>'Preencha aqui.'
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>30
,p_cHeight=>3
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_template_options=>'#DEFAULT#'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(220271513015310716)
,p_name=>'P53_SINTOMAS'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(492409640743127233)
,p_prompt=>'Sintomas'
,p_display_as=>'NATIVE_CHECKBOX'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT INITCAP(NOME),',
'       ID',
'  FROM BNF_SINTOMA',
' WHERE STATUS = ''A''',
'ORDER BY NOME;'))
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_template_options=>'#DEFAULT#:t-Form-fieldContainer--large'
,p_lov_display_extra=>'YES'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_of_columns', '6')).to_clob
,p_multi_value_type=>'SEPARATED'
,p_multi_value_separator=>':'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(220272141304310717)
,p_name=>'P53_DIA_SEMANA'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(492409701612127234)
,p_prompt=>'Melhor dia para atendimento'
,p_display_as=>'NATIVE_CHECKBOX'
,p_lov=>unistr('STATIC2:Segunda-Feira;2,Ter\00E7a-Feira;3,Quarta-Feira;4,Quinta-Feira;5,Sexta-Feira;6,S\00E1bado;7,Todos os Dias;8')
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_template_options=>'#DEFAULT#:t-Form-fieldContainer--large'
,p_lov_display_extra=>'YES'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_of_columns', '7')).to_clob
,p_multi_value_type=>'SEPARATED'
,p_multi_value_separator=>':'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(220272592967310717)
,p_name=>'P53_PERIODO'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(492409701612127234)
,p_prompt=>unistr('Per\00EDodo da Consulta/ Exame')
,p_display_as=>'NATIVE_CHECKBOX'
,p_lov=>unistr('STATIC2:Manh\00E3 - 8:00 as 11:59;MANH\00C3,Tarde - 12:00 as 17:59;TARDE,Noite - 18:00 as 19:59;NOITE,Todos os Per\00EDodos;INDIFERENTE')
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_template_options=>'#DEFAULT#:t-Form-fieldContainer--large'
,p_lov_display_extra=>'NO'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_of_columns', '4')).to_clob
,p_multi_value_type=>'SEPARATED'
,p_multi_value_separator=>':'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(220273286836310718)
,p_name=>'P53_ESPECIALIDADE'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(492409832120127235)
,p_prompt=>unistr('C\00F3digo ou Especialidade')
,p_placeholder=>unistr('Digite o C\00F3digo ou Especialidade')
,p_display_as=>'NATIVE_AUTO_COMPLETE'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT TUSS||'' - ''||REPLACE(NOME,''-'')',
'  FROM RMS_ESPECIALIDADE ESPE',
' WHERE STATUS = ''A''',
'ORDER BY NOME'))
,p_cSize=>30
,p_display_when=>'P53_ID_PRESTADOR'
,p_display_when_type=>'ITEM_IS_NULL'
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'fetch_on_type', 'N',
  'match_type', 'CONTAINS_IGNORE',
  'min_chars', '3')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(220273718195310718)
,p_name=>'P53_ESCOLHER_CIDADE'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(492409832120127235)
,p_item_default=>'N'
,p_prompt=>unistr('Este Atendimento ser\00E1 no Munic\00EDpio em que Reside?')
,p_display_as=>'NATIVE_RADIOGROUP'
,p_lov=>unistr('STATIC2:Sim;S,N\00E3o;N')
,p_colspan=>3
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_template_options=>'#DEFAULT#:t-Form-fieldContainer--large'
,p_lov_display_extra=>'NO'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_of_columns', '2',
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(220274039387310718)
,p_name=>'P53_DSP_UF'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(492409832120127235)
,p_prompt=>'Estado'
,p_placeholder=>'Digite o Estado'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_tag_attributes=>'readonly'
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
 p_id=>wwv_flow_imp.id(220274455495310718)
,p_name=>'P53_UF'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(492409832120127235)
,p_prompt=>'Estado'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT DISTINCT ESTADO_IBGE DISPLAY,',
'       ESTADO_IBGE          RETURN',
'  FROM CRM_ESTADO_DISTRITO_IBGE',
'ORDER BY ESTADO_IBGE;'))
,p_lov_display_null=>'YES'
,p_lov_null_text=>'- Seleciona o Estado -'
,p_cHeight=>1
,p_begin_on_new_line=>'N'
,p_begin_on_new_field=>'N'
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(220274923649310719)
,p_name=>'P53_DSP_CIDADE'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(492409832120127235)
,p_prompt=>unistr('Munic\00EDpio')
,p_placeholder=>'Digite a Cidade'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_tag_attributes=>'readonly'
,p_begin_on_new_line=>'N'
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
 p_id=>wwv_flow_imp.id(220275263184310719)
,p_name=>'P53_CIDADE'
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(492409832120127235)
,p_prompt=>unistr('Munic\00EDpio')
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT DISTINCT DISTRITO_IBGE DISPLAY,',
'       DISTRITO_IBGE          RETURN',
'  FROM CRM_ESTADO_DISTRITO_IBGE',
' WHERE ESTADO_IBGE = :P53_UF',
'ORDER BY DISTRITO_IBGE'))
,p_lov_display_null=>'YES'
,p_lov_null_text=>'- Selecione a Cidade -'
,p_lov_cascade_parent_items=>'P53_UF'
,p_ajax_optimize_refresh=>'Y'
,p_cHeight=>1
,p_begin_on_new_line=>'N'
,p_begin_on_new_field=>'N'
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(220275660603310719)
,p_name=>'P53_BAIRRO'
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_imp.id(492409832120127235)
,p_prompt=>'Bairro'
,p_placeholder=>'Digite o Bairro'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_cMaxlength=>30
,p_begin_on_new_line=>'N'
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
 p_id=>wwv_flow_imp.id(220276352227310720)
,p_name=>'P53_PROFISSIONAL_SEXO_SOLICITADO'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(516715271506950132)
,p_prompt=>'Escolha o Sexo'
,p_display_as=>'NATIVE_CHECKBOX'
,p_named_lov=>'LOV_SEXO_PROFISSIONAL'
,p_lov=>'.'||wwv_flow_imp.id(405041734985258674)||'.'
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_of_columns', '3')).to_clob
,p_multi_value_type=>'SEPARATED'
,p_multi_value_separator=>':'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(220277292988310734)
,p_validation_name=>'VLD_ESTADO'
,p_validation_sequence=>20
,p_validation=>'P53_UF'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>'Favor preencher o Estado.'
,p_validation_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'IF :REQUEST = ''CREATE'' AND :P53_ID_PRESTADOR IS NULL THEN',
' RETURN TRUE;',
'END IF;'))
,p_validation_condition2=>'PLSQL'
,p_validation_condition_type=>'FUNCTION_BODY'
,p_associated_item=>wwv_flow_imp.id(220274455495310718)
,p_error_display_location=>'INLINE_WITH_FIELD'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(220277688950310734)
,p_validation_name=>'VLD_CIDADE'
,p_validation_sequence=>30
,p_validation=>'P53_CIDADE'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>'Favor preencher a Cidade'
,p_validation_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'IF :REQUEST = ''CREATE'' AND :P53_ID_PRESTADOR IS NULL THEN',
' RETURN TRUE;',
'END IF;'))
,p_validation_condition2=>'PLSQL'
,p_validation_condition_type=>'FUNCTION_BODY'
,p_associated_item=>wwv_flow_imp.id(220275263184310719)
,p_error_display_location=>'INLINE_WITH_FIELD'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(220278081925310734)
,p_validation_name=>'VLD_BAIRRO'
,p_validation_sequence=>40
,p_validation=>'P53_BAIRRO'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>'Favor preencher o Bairro'
,p_validation_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'IF :REQUEST = ''CREATE'' AND :P53_ID_PRESTADOR IS NULL THEN',
' RETURN TRUE;',
'END IF;'))
,p_validation_condition2=>'PLSQL'
,p_validation_condition_type=>'FUNCTION_BODY'
,p_associated_item=>wwv_flow_imp.id(220275660603310719)
,p_error_display_location=>'INLINE_WITH_FIELD'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(220276913751310734)
,p_validation_name=>'VLD_BENEFICIARIO'
,p_validation_sequence=>50
,p_validation=>'P53_ID_BENEFICIARIO'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>'Favor escolher o Paciente.'
,p_validation_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'IF :REQUEST = ''CREATE'' AND :P53_ID_PRESTADOR IS NULL THEN',
' RETURN TRUE;',
'END IF;'))
,p_validation_condition2=>'PLSQL'
,p_validation_condition_type=>'FUNCTION_BODY'
,p_associated_item=>wwv_flow_imp.id(220264751114310708)
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(220279209152310738)
,p_name=>'AD_ATENDIDO_MESMO_MUNICIPIO'
,p_event_sequence=>10
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P53_ESCOLHER_CIDADE'
,p_condition_element=>'P53_ESCOLHER_CIDADE'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'S'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(220279636720310739)
,p_event_id=>wwv_flow_imp.id(220279209152310738)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P53_DSP_UF,P53_DSP_CIDADE'
,p_attribute_01=>'N'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(220280186130310739)
,p_event_id=>wwv_flow_imp.id(220279209152310738)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_CLEAR'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P53_UF,P53_CIDADE,P53_BAIRRO'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(220280692440310739)
,p_event_id=>wwv_flow_imp.id(220279209152310738)
,p_event_result=>'FALSE'
,p_action_sequence=>20
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P53_UF,P53_CIDADE'
,p_attribute_01=>'N'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(220281130555310740)
,p_event_id=>wwv_flow_imp.id(220279209152310738)
,p_event_result=>'TRUE'
,p_action_sequence=>30
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P53_UF,P53_CIDADE'
,p_attribute_01=>'N'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(220281616625310740)
,p_event_id=>wwv_flow_imp.id(220279209152310738)
,p_event_result=>'FALSE'
,p_action_sequence=>30
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P53_DSP_CIDADE,P53_DSP_UF'
,p_attribute_01=>'N'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(220282061341310741)
,p_event_id=>wwv_flow_imp.id(220279209152310738)
,p_event_result=>'TRUE'
,p_action_sequence=>40
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_EXECUTE_PLSQL_CODE'
,p_attribute_01=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'',
'BEGIN',
'SELECT CLBE.UF,',
'       CLBE.CIDADE,',
'       CLBE.BAIRRO',
'  INTO :P53_DSP_UF,',
'       :P53_DSP_CIDADE,',
'       :P53_BAIRRO',
'  FROM RMS_CLIENTE_BENEFICIARIO CLBE',
' WHERE CLBE.ID = :P53_ID_BENEFICIARIO;',
'EXCEPTION WHEN OTHERS THEN',
' NULL;',
'END;',
'',
'END;'))
,p_attribute_02=>'P53_ID_BENEFICIARIO'
,p_attribute_03=>'P53_DSP_UF,P53_DSP_CIDADE,P53_BAIRRO'
,p_attribute_04=>'N'
,p_attribute_05=>'PLSQL'
,p_wait_for_result=>'Y'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(220282488113310741)
,p_name=>'AD_DADOS_BENEFICIARIO'
,p_event_sequence=>50
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P53_ID_BENEFICIARIO'
,p_condition_element=>'P53_ID_BENEFICIARIO'
,p_triggering_condition_type=>'NOT_NULL'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
,p_display_when_type=>'NEVER'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(220282995104310741)
,p_event_id=>wwv_flow_imp.id(220282488113310741)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_SET_VALUE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P53_ESCOLHER_CIDADE'
,p_attribute_01=>'STATIC_ASSIGNMENT'
,p_attribute_02=>'S'
,p_attribute_09=>'N'
,p_wait_for_result=>'Y'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(220283373511310741)
,p_name=>'AD_SELECIONA_BENEFICIARIO'
,p_event_sequence=>60
,p_triggering_element_type=>'JQUERY_SELECTOR'
,p_triggering_element=>'.selecionarBeneficiario'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'click'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(220283917674310742)
,p_event_id=>wwv_flow_imp.id(220283373511310741)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P53_ID_BENEFICIARIO'
,p_attribute_01=>'$("#P53_ID_BENEFICIARIO").val($(this.triggeringElement).attr(''alt''));'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(220284381737310742)
,p_event_id=>wwv_flow_imp.id(220283373511310741)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P53_ID_BENEFICIARIO'
,p_attribute_01=>'N'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(220284895876310742)
,p_event_id=>wwv_flow_imp.id(220283373511310741)
,p_event_result=>'TRUE'
,p_action_sequence=>30
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_SET_VALUE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P53_ESCOLHER_CIDADE'
,p_attribute_01=>'STATIC_ASSIGNMENT'
,p_attribute_02=>'S'
,p_attribute_09=>'N'
,p_wait_for_result=>'Y'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(220285363723310742)
,p_event_id=>wwv_flow_imp.id(220283373511310741)
,p_event_result=>'TRUE'
,p_action_sequence=>40
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_SUBMIT_PAGE'
,p_attribute_01=>'CHAMAR_AGENDAMENTO'
,p_attribute_02=>'N'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(220278377566310734)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'PRC_BENE_BNF_PROTOCOLO_INCLUSAO'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'V_DEPENDENTE                 VARCHAR2(4000);',
'V_UF                         VARCHAR2(2);',
'V_CIDADE                     VARCHAR2(50);',
'V_BAIRRO                     VARCHAR2(50);',
'V_TIPO_SOLICITACAO           NUMBER;',
'--                           ',
'V_EMAIL                      VARCHAR2(55);',
'V_CELULAR                    VARCHAR2(25);',
'V_TEL_RESIDENCIAL            VARCHAR2(25);',
'V_CEP                        VARCHAR2(8);',
'V_DATA_NASCIMENTO            DATE;',
'V_NOME                       VARCHAR2(255);',
'V_CPF                        VARCHAR2(11);',
'V_TIPO_BENEFICIARIO          NUMBER;',
'V_ID_CLIENTE                 NUMBER;',
'V_ID_CLIENTE_CONTRATO        NUMBER;',
'V_ID_CONTRATO_PLANO          NUMBER;',
'--                           ',
'V_NOME_ESPECIALIDADE         VARCHAR2(255);',
'V_TUSS                       VARCHAR2(55);',
'V_ID_ESPECIALIDADE           NUMBER;',
'V_ID_ESPECIALIDADE_CATEGORIA NUMBER;',
'V_TIPO_SOLICITACAO_CATEGORIA NUMBER;',
'V_ID_PROTOCOLO_TRANSACAO     NUMBER;',
'--',
'V_ID_PRESTADOR               NUMBER;',
'V_VALOR_REDEMAIS             NUMBER(16,2);',
'V_VALOR_PARTICULAR           NUMBER(16,2);',
'',
'BEGIN',
' ',
' IF :P53_DSP_UF IS NULL OR :P53_DSP_CIDADE IS NULL OR :P53_BAIRRO IS NULL THEN',
'  BEGIN',
'   SELECT CLBE.UF,',
'          CLBE.CIDADE,',
'          CLBE.BAIRRO,',
'	  EMAIL,',
'	  CELULAR,',
'	  TELEFONE_FIXO,',
'	  CEP,',
'	  DATA_NASCIMENTO,',
'	  NOME,',
'	  CPF,',
'	  ID_BENEFICIARIO_TIPO,',
'	  ID_CLIENTE,',
'	  ID_CLIENTE_CONTRATO,',
'	  ID_CONTRATO_PLANO',
'     INTO :P53_DSP_UF,',
'          :P53_DSP_CIDADE,',
'          :P53_BAIRRO,',
'	  V_EMAIL,',
'	  V_CELULAR,',
'	  V_TEL_RESIDENCIAL,',
'	  V_CEP,',
'	  V_DATA_NASCIMENTO,',
'	  V_NOME,',
'	  V_CPF,',
'	  V_TIPO_BENEFICIARIO,',
'	  V_ID_CLIENTE,',
'	  V_ID_CLIENTE_CONTRATO,',
'	  V_ID_CONTRATO_PLANO',
'     FROM RMS_CLIENTE_BENEFICIARIO CLBE',
'    WHERE CLBE.ID = :P53_ID_BENEFICIARIO;',
'   EXCEPTION WHEN OTHERS THEN',
'    :P53_RETORNO := 0;',
'   END;',
'   ',
' ELSE',
'  ',
'  V_BAIRRO := :P53_BAIRRO;',
'  V_CIDADE := :P53_DSP_CIDADE;',
'  V_UF     := :P53_DSP_UF;',
'        ',
' END IF;',
' ',
' IF :P53_ESPECIALIDADE IS NOT NULL THEN',
'',
'   V_TUSS               := UPPER(TRIM(SUBSTR(:P53_ESPECIALIDADE,1, INSTR(:P53_ESPECIALIDADE,''-'')-2)));',
'   V_NOME_ESPECIALIDADE := UPPER(TRIM(SUBSTR(:P53_ESPECIALIDADE,   INSTR(:P53_ESPECIALIDADE,''-'')+2)));',
'',
'  BEGIN',
'   SELECT ESPE.ID,',
'          ESCA.ID               ID_ESPECIALIDADE_CATEGORIA,',
'	  ESCA.TIPO_SOLICITACAO',
'     INTO V_ID_ESPECIALIDADE,',
'	  V_ID_ESPECIALIDADE_CATEGORIA,',
'	  V_TIPO_SOLICITACAO_CATEGORIA',
'     FROM RMS_ESPECIALIDADE           ESPE,',
'	  RMS_ESPECIALIDADE_CATEGORIA ESCA',
'    WHERE ESCA.ID = ESPE.ID_ESPECIALIDADE_CATEGORIA',
'      AND UPPER(TRIM(REPLACE(ESPE.NOME,''-''))) = V_NOME_ESPECIALIDADE',
'      AND ESPE.TUSS                           = V_TUSS',
'      AND ESPE.STATUS                         = ''A'';',
'  EXCEPTION WHEN OTHERS THEN',
unistr('   RAISE_APPLICATION_ERROR(-20001,''Especialidade ''||V_TUSS||'' -> ''||V_NOME_ESPECIALIDADE||'' n\00E3o encontrada.'');'),
'  END;',
'',
'   IF V_ID_ESPECIALIDADE IS NULL THEN  ',
unistr('    RAISE_APPLICATION_ERROR(-20001,'' Especialidade e TUSS n\00E3o existe.'');'),
'   END IF;',
'   ',
' ELSIF :P53_ID_PRESTADOR_ESPECIALIDADE IS NOT NULL THEN',
'   SELECT ESPE.ID,',
'          ESCA.ID               ID_ESPECIALIDADE_CATEGORIA,',
'	  ESCA.TIPO_SOLICITACAO,',
'          PRES.ID_PRESTADOR,',
'          PRES.VLR_CLINICA,',
'          PRES.VLR_CLINICA_REDEMAIS          ',
'     INTO V_ID_ESPECIALIDADE,',
'	  V_ID_ESPECIALIDADE_CATEGORIA,',
'	  V_TIPO_SOLICITACAO_CATEGORIA,',
'          V_ID_PRESTADOR,',
'          V_VALOR_PARTICULAR,',
'          V_VALOR_REDEMAIS',
'     FROM RMS_ESPECIALIDADE           ESPE,',
'	  RMS_ESPECIALIDADE_CATEGORIA ESCA,',
'          RMS_PRESTADOR_ESPECIALIDADE PRES',
'    WHERE PRES.ID_ESPECIALIDADE = ESPE.ID',
'      AND ESCA.ID               = ESPE.ID_ESPECIALIDADE_CATEGORIA',
'      AND PRES.ID               = :P53_ID_PRESTADOR_ESPECIALIDADE',
'      AND ESPE.STATUS           = ''A'';',
' END IF;',
'',
' BEGIN',
'  PKG_CRM_PROTOCOLO.PRC_CRIA_PROTOCOLO(P_ID_CANAL_CONTATO             => 3, --Portal',
'                                       P_ID_TIPO_SOLICITACAO          => V_TIPO_SOLICITACAO_CATEGORIA,',
'                                       P_ID_EMPRESA                   => 1, --RMS SYS',
'                                       P_CPF_BENEFICIARIO             => V_CPF,',
'                                       P_ID_BENEFICIARIO              => :P53_ID_BENEFICIARIO,',
'                                       P_NOME_BENEFICIARIO            => V_NOME,',
'                                       P_DATA_NASCIMENTO_BENEFICIARIO => V_DATA_NASCIMENTO,',
'                                       P_CEP_BENEFICIARIO             => V_CEP,',
'                                       P_TIPO_BENEFICIARIO            => V_TIPO_BENEFICIARIO,',
'                                       P_CLIENTE_BENEFICIARIO         => V_ID_CLIENTE,',
'                                       P_CONTRATO_BENEFICIARIO        => V_ID_CLIENTE_CONTRATO,',
'                                       P_PLANO_BENEFICIARIO           => V_ID_CONTRATO_PLANO,',
'                                       P_COMENTARIO                   => :P53_OBSERVACAO|| CASE WHEN :P53_OUTRO_TELEFONE IS NOT NULL THEN ''. Outro telefone informado: ''||:P53_OUTRO_TELEFONE END,',
'                                       P_ID_CANAL_CONTATO_RETORNO     => :P53_ID_CANAL_CONTATO,',
'                                       P_PREFERENCIA_HORARIO_RETORNO  => :P53_PERIODO,',
'                                       P_PREFERENCIA_DIA_RETORNO      => :P53_DIA_SEMANA,',
'                                       P_TEL_RESIDENCIAL              => V_TEL_RESIDENCIAL,',
'                                       P_CELULAR                      => V_CELULAR,',
'                                       P_WHATSAPP                     => NULL,',
'                                       P_EMAIL                        => V_EMAIL,',
'                                       P_ID_CRM_STATUS                => 5,',
'                                       P_APP_USER                     => :GLOBAL_APP_USER,',
'                                       P_ID_PROTOCOLO                 => :P53_ID);',
'  EXCEPTION WHEN OTHERS THEN',
unistr('   RAISE_APPLICATION_ERROR(-20001, ''N\00E3o foi poss\00EDvel criar o Protocolo, por favor verifique o erro ''|| SQLERRM);'),
'  END;',
'    ',
'  BEGIN',
'   PKG_CRM_PROTOCOLO.PRC_CRIA_TRANSACAO(P_ID_TIPO_SOLICITACAO           => V_TIPO_SOLICITACAO_CATEGORIA,',
'                                        P_ID_PROTOCOLO                  => :P53_ID,',
'                                        P_ID_ESPECIALIDADE              => V_ID_ESPECIALIDADE,',
'                                        P_ID_CATEGORIA                  => V_ID_ESPECIALIDADE_CATEGORIA,',
'                                        P_DIA_SEMANA_SOLICITADO         => :P53_DIA_SEMANA,',
'                                        P_SINTOMAS                      => :P53_SINTOMAS,',
'                                        P_UF_SOLICITADO                 => NVL(:P53_DSP_UF,:P53_UF),',
'                                        P_CIDADE_SOLICITADO             => NVL(:P53_DSP_CIDADE,:P53_CIDADE),',
'                                        P_BAIRRO_SOLICITADO             => :P53_BAIRRO,',
'                                        P_PERIODO_SOLICITADO            => :P53_PERIODO,',
'                                        P_DATA_CONFIRMADA               => NULL,',
'                                        P_HORA_CONFIRMADA               => NULL,',
'                                        P_VALOR_PARTICULAR              => V_VALOR_PARTICULAR,',
'                                        P_VALOR_RMS                     => V_VALOR_PARTICULAR,	',
'                                        P_ID_FORMA_PAGAMENTO_CONFIRMADO => NULL,',
'                                        P_ID_PROFISSIONAL_CONFIRMADO    => NULL,',
'                                        P_ID_PRESTADOR_CONFIRMADO       => V_ID_PRESTADOR,',
'                                        P_AREA_AFETADA_RECLAMACAO       => NULL,',
'                                        P_COMENTARIO_PACIENTE           => :P53_OBSERVACAO,',
'                                        P_COMENTARIO_PRESTADOR          => NULL,',
'                                        P_COMENTARIO_INTERNO            => :P53_OUTROS_SINTOMAS,',
'                                        P_TEMPO_ATENDIMENTO             => NULL,',
'                                        P_ID_CANCELAMENTO_MOTIVO        => NULL,',
'                                        P_ID_CRM_STATUS                 => 1,',
'                                        P_DATA_CRIACAO                  => SYSDATE,',
'                                        P_USUARIO_CRIACAO               => :GLOBAL_APP_USER,',
'                                        P_DATA_FECHAMENTO               => NULL,',
'                                        P_USUARIO_FECHAMENTO            => NULL,',
'                                        P_PROFISSIONAL_SEXO_SOLICITADO  => :P53_PROFISSIONAL_SEXO_SOLICITADO,',
'                                        P_ID_PROTOCOLO_TRANSACAO        => V_ID_PROTOCOLO_TRANSACAO);',
'   EXCEPTION WHEN OTHERS THEN',
unistr('    RAISE_APPLICATION_ERROR(-20001, ''N\00E3o foi poss\00EDvel criar a movimenta\00E7\00E3o, por favor verifique o erro ''|| SQLERRM);'),
'   END;',
'   ',
'   IF :P53_ID IS NOT NULL THEN',
'    SELECT NUMERO_PROTOCOLO',
'      INTO :P53_OUT_NUM_PROTOCOLO',
'      FROM CRM_PROTOCOLO',
'     WHERE ID_PROTOCOLO = :P53_ID;',
'   END IF;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when=>'CREATE'
,p_process_when_type=>'REQUEST_IN_CONDITION'
,p_process_success_message=>unistr('Seu Protocolo &P53_OUT_NUM_PROTOCOLO. foi gerado e entraremos em contato. Obrigado por utilizar nossos servi\00E7os.')
,p_internal_uid=>101145944363268551
,p_process_comment=>unistr('Seu Protocolo &P4_OUT_NUM_PROTOCOLO. foi gerado e entraremos em contato. Obrigado por utilizar nossos servi\00E7os.')
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(220278766437310737)
,p_process_sequence=>30
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'PRC_BENE_BNF_PROTOCOLO_ALTERACAO'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
' V_ESTADO VARCHAR2(2);',
' V_CIDADE VARCHAR2(55);',
' V_BAIRRO VARCHAR2(255);',
' ',
'BEGIN',
'',
' IF :P53_ESCOLHER_CIDADE = ''S'' THEN',
'  V_CIDADE := :P53_DSP_CIDADE;',
'  V_ESTADO := :P53_DSP_UF;',
' ELSIF :P53_ESCOLHER_CIDADE = ''N'' THEN',
'  V_CIDADE := :P53_CIDADE;',
'  V_ESTADO := :P53_UF;',
' END IF;',
' ',
' V_BAIRRO := :P53_BAIRRO;',
'',
'/*RAISE_APPLICATION_ERROR(-20001,NVL(:P53_DSP_UF,:P53_UF));*/',
'',
'PRC_BENE_BNF_PROTOCOLO_ALTERACAO(P_ID                        => :P53_ID,',
'                                 P_ID_BENEFICIARIO           => :P53_ID_BENEFICIARIO,',
'						         P_TIPO_RETORNO_BENEFICIARIO => :P53_TIPO_RETORNO,',
'								 P_EMAIL                     => :P53_EMAIL,',
'								 P_NUM_TELEFONE              => :P53_TELEFONE,',
'								 P_DIA_SEMANA                => :P53_DIA_SEMANA,',
'								 P_PERIODO                   => :P53_PERIODO,',
'								 P_SINTOMA                   => :P53_SINTOMAS,',
'								 P_OUTROS_SINTOMAS           => :P53_OUTROS_SINTOMAS,',
'								 P_ID_ESPECIALIDADE          => :P53_ESPECIALIDADE,',
'								 P_ESTADO                    => V_ESTADO,',
'								 P_CIDADE                    => V_CIDADE,',
'                                 P_BAIRRO                    => V_BAIRRO,',
'								 P_OBSERVACAO                => :P53_OBSERVACAO,',
'								 P_STATUS                    => :P53_STATUS,',
'                                 P_ATENDIDO_MESMA_CIDADE     => :P53_ESCOLHER_CIDADE,',
'						         P_USUARIO_ALTERACAO         => :APP_USER,',
'								 P_DATA_ALTERACAO            => SYSDATE,',
'								 PO_MENSAGEM                 => :P53_MENSAGEM);',
'                                 ',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_type=>'NEVER'
,p_process_success_message=>'&P53_MENSAGEM.'
,p_internal_uid=>101146333234268554
);
wwv_flow_imp.component_end;
end;
/
