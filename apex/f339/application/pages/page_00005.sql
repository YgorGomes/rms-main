prompt --application/pages/page_00005
begin
--   Manifest
--     PAGE: 00005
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
 p_id=>5
,p_name=>'RMS-TELECONSULTA-CAIXA'
,p_alias=>'TELECONSULTA-CAIXA'
,p_step_title=>'teleconsulta caixa'
,p_warn_on_unsaved_changes=>'N'
,p_autocomplete_on_off=>'OFF'
,p_html_page_header=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<script>',
'',
'function mascara(t, mask){',
'     var i = t.value.length;',
'     var saida = mask.substring(1,0);',
'     var texto = mask.substring(i)',
'     if (texto.substring(0,1) != saida){',
'         t.value += texto.substring(0,1);',
'     }',
' }',
'',
'',
'function createButton() {',
'    ',
'          setTimeout(function(){',
'                            Swal.fire({',
'                                        title:              ''Deseja realmente Agendar sua Consulta?'',',
'                                        icon:               ''question'',',
'                                        confirmButtonColor: ''#42be31'',',
'                                        confirmButtonText:  ''Sim'',',
'                                        showCancelButton:   true,',
'                                        cancelButtonColor:  ''#0065B7'',',
unistr('                                        cancelButtonText:   ''N\00E3o''}).then((result) => { if (result.value) {             '),
'                                                                                                           apex.submit(''criarRegistro'');',
'                                                                                                         }',
'                                                                                     }',
'                                                                        );',
'                                 },4000);',
'}',
'    ',
'',
'function fncGeraSala(){',
'',
'    var verificaSalaWhereby = document.getElementById(''P13_ID_REUNIAO_WHEREBY'').value;',
'    var verificaSalaTopMed  = document.getElementById(''P13_ID_USUARIO_TOPMED'').value;',
'    var envioJson           = document.getElementById(''P13_JSON_ENVIO'').value;',
'    var retorno             = document.getElementById(''P13_RETORNO'').value;',
'    var url                 = document.getElementById(''P0_URL_SALA'').value;',
'    var key                 = document.getElementById(''P0_KEY_SALA'').value;',
'',
'    if (verificaSalaWhereby == '''' && verificaSalaTopMed == '''' && retorno == '''' && envioJson != '''') {',
'',
'        var xhr          = new XMLHttpRequest();',
'        xhr.open("POST", url, true);',
'        xhr.setRequestHeader("Content-Type", "application/json");',
'        xhr.setRequestHeader(''x-api-key'', key);',
'        xhr.onreadystatechange = function () {',
'                                                if (xhr.readyState === 4 && xhr.status === 200) {',
'                                                    var json = JSON.parse(xhr.responseText);',
'                                                    ',
'                                                    document.getElementById(''P13_ID_REUNIAO_WHEREBY'').value    = json.idReuniao;',
'                                                    document.getElementById(''P13_ID_USUARIO_TOPMED'').value     = json.idUsuario;',
'                                                    document.getElementById(''P13_URL_SALA'').value              = json.urlSalaReuniao;',
'                                                    document.getElementById(''P13_JSON_RETORNO'').value          = xhr.responseText;',
'                                                }',
'                                             };',
'',
'        var data = JSON.stringify(JSON.parse(envioJson));',
'        xhr.send(data);',
'    }',
'}',
'',
'</script>'))
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
unistr('/*Espa\00E7o entre o Card e a Regi\00E3o*/'),
'.t-Cards {',
'    list-style: none;',
'    padding: 0;',
'    margin: -8px;',
'    overflow: hidden;',
'    flex-wrap: wrap;',
'    margin-top: 5px;',
'    margin-bottom: 5px;',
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
'#DIVButton {',
'    background-color: #0065b7;',
'    border: transparent;',
'    color: #FFFFFF;',
'    font-size: 13px;',
'    vertical-align: middle;',
'    width: 100px;',
'    height: 30px;',
'    border-radius: 8px 0px 8px 8px;',
'    margin-right: 5px;',
'    margin-bottom: 5px;',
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
'    color: #0065b7;',
'    font-weight: 400;',
'    border: 0px;',
'}',
'',
'#P4_DSP_ESPECIALIDADE_DISPLAY{',
'	    padding: 0px;',
'    margin-top: 0px;',
'    background-color: transparent;',
'    font-size: 18px;',
'    color: #0065b7;',
'    font-weight: 400;',
'    border: 0px;',
'}',
'',
'#P4_DSP_PRESTADOR_DISPLAY{',
'    padding-left: 0px;',
'    background-color: transparent;',
'    border: transparent;',
'    font-size: 18px;',
'    font-weight: 400;',
'    margin-top: -20px;',
'    margin-bottom: -12px;',
'}',
'',
'.t-Card-wrap {',
'    border-radius: 8px;',
'    background-color: #fff;',
'    box-shadow: 0 -1px 0 rgba(0,0,0,.05) inset;',
'    border-color: #E1E1E1;',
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
,p_step_template=>wwv_flow_imp.id(401022533482715687)
,p_page_template_options=>'#DEFAULT#'
,p_page_component_map=>'03'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(434185529970477187)
,p_plug_name=>'Titulo'
,p_region_template_options=>'#DEFAULT#:t-Region--removeHeader:t-Region--noUI:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>1
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_grid_column_span=>10
,p_plug_display_column=>2
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="titulo" color="0065b7" style="',
'    color: #0065b7;',
'    font-size: 28px;',
'    line-height: initial;',
'    font-weight: 400;',
'    text-align: center;',
'"> Teleconsulta</div>'))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(434185630488477188)
,p_plug_name=>'Subtitulo'
,p_parent_plug_id=>wwv_flow_imp.id(434185529970477187)
,p_region_template_options=>'#DEFAULT#:t-Region--removeHeader:t-Region--noUI:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>10
,p_plug_display_point=>'SUB_REGIONS'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="corpo" style="',
'    margin-bottom: 20px;',
'    margin-top: 25px;',
'    padding: 30px;',
'    border-radius: 2px;',
'    box-shadow: 0px 0px 4px 0 rgba(0, 0, 0, 0.21);',
'    background-color: #ffffff;',
'    font-family: &quot;Graphik Regular&quot;, Helvetica, Sans-serif;',
'    font-size: 13px;',
'    line-height: 30px;',
'    border: 1px solid #dad8d8;',
'">',
unistr('<h4>  <font color="#0065b7"><strong> O que \00E9 a teleconsulta? </strong></font> </h4>'),
unistr('Trata-se de uma modalidade da telemedicina em que a consulta m\00E9dica e demais atendimento s\00E3o feitos \00E0 dist\00E2ncia, com aux\00EDlio dos recursos tecnol\00F3gicos. Isso significa que os profissionais da sa\00FAde n\00E3o precisam estar no mesmo local que o paciente para')
||unistr(' atend\00EA-los. <br>'),
'',
unistr('Assim, especialidades m\00E9dicas como cardiologia, dermatologia, pneumologia, neurologia e radiologia podem ter seus servi\00E7os praticados de modo remoto, seja por meio da telefonia fixa e m\00F3vel ou, ainda, pelas novas tecnologias de comunica\00E7\00E3o online, co')
||unistr('mo aplicativos e plataformas de videoconfer\00EAncia dispon\00EDveis em computadores, tablets ou smartphones com acesso \00E0 internet. <br><br>'),
'',
unistr('A teleconsulta pode ser feita entre o m\00E9dico e o paciente o entre o m\00E9dico e outro profissional da sa\00FAde, a fim de obter uma segunda opini\00E3o sobre o diagn\00F3stico ou tratamento mais indicado, trocar experi\00EAncias, receber orienta\00E7\00F5es sobre um procedimen')
||unistr('to ou para esclarecer d\00FAvidas que envolvem a \00E1rea da medicina.<br>'),
'',
unistr('O Conselho Federal de Medicina (CFM) autorizou a pr\00E1tica da Telemedicina no Brasil durante o per\00EDodo de combate ao Coronav\00EDrus. A autoriza\00E7\00E3o ocorreu no dia 19 de mar\00E7o, sob <strong><a style="color: #333333;" href="http://portal.cfm.org.br/images/PDF')
||unistr('/2020_oficio_telemedicina.pdf" target="_blank">Of\00EDcio CFM n\00BA 1756/2020</a></strong>'),
'',
'<br><br>',
unistr('<h4>  <font color="#0065b7"><strong> Redu\00E7\00E3o do tempo de espera e deslocamento </strong></font></h4>'),
unistr('Tanto para pacientes que residem em \00E1reas remotas, distantes dos centros urbanos, quanto para aqueles que n\00E3o conseguem comparecer a consultas m\00E9dicas devido ao pouco tempo dispon\00EDvel durante a rotina, o sistema facilita o acompanhamento profissional')
||', em qualquer lugar que estejam. <br><br>',
'',
'',
'<h4>  <font color="#0065b7"><strong> Respeite os dados do seu paciente </strong></font></h4>',
'Tanto o <strong><a style="color: #333333;" href="http://portal.cfm.org.br/" target="_blank">Conselho Federal de Medicina (CFM)</a></strong> quanto a <strong><a style="color: #333333;" href="https://amplimed.com.br/lei-geral-protecao-dados-area-medica'
||unistr('/" target="_blank">Lei Geral de Prote\00E7\00E3o de Dados (LGPD)</a> </strong> responsabilizam as cl\00EDnicas m\00E9dicas pela seguran\00E7a de dados dos pacientes. Logo, o atendimento humanizado pressup\00F5e prote\00E7\00E3o integral a quem procura por consulta. Utilize sistemas')
||unistr(' seguros e especializados na \00E1rea da sa\00FAde. ')))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(466186660249811015)
,p_plug_name=>unistr('Nova Solicita\00E7\00E3o de Agendamento')
,p_region_template_options=>'#DEFAULT#:t-Region--removeHeader:t-Region--noBorder:t-Region--scrollBody:t-Form--slimPadding:t-Form--large:margin-bottom-none'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>30
,p_include_in_reg_disp_sel_yn=>'Y'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(430267013259177007)
,p_plug_name=>'Informe a Data e Hora da sua consulta'
,p_parent_plug_id=>wwv_flow_imp.id(466186660249811015)
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--stacked:t-Region--scrollBody:margin-top-sm'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>71
,p_plug_display_point=>'SUB_REGIONS'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(441715990788131916)
,p_name=>'Selecione o Paciente para Agendamento'
,p_parent_plug_id=>wwv_flow_imp.id(466186660249811015)
,p_template=>wwv_flow_imp.id(401075721993715737)
,p_display_sequence=>20
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--stacked:t-Region--hiddenOverflow:margin-top-sm'
,p_component_template_options=>'#DEFAULT#:t-Cards--compact:t-Cards--displayInitials:t-Cards--4cols:t-Cards--animColorFill'
,p_display_point=>'SUB_REGIONS'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT NOME                                            CARD_TITLE,',
'       SUBSTR(UPPER(NOME),1,2)                         CARD_INITIALS,',
'       ''<strong>CPF:   </strong>''          || CPF||'' <br>''||',
'       ''<strong>Data Nascimento: </strong>''|| DATA_NASCIMENTO||'' <br>''||',
'       ''<strong>Sexo: </strong>''           || CASE WHEN SEXO = ''M'' THEN ''Masculino''',
'                                                   WHEN SEXO = ''F'' THEN ''Feminino''',
'                                              END ||''<br>''||',
'       ''<strong> Tipo do Cadastro: </strong>''|| CASE WHEN ID_TITULAR IS NULL THEN ''Titular ''',
'                                                                             ELSE ''Dependente ''',
'                                                END ||',
'                                                ',
'       CASE WHEN ID_GRAU_PARENTESCO IS NOT NULL THEN',
'       ''<br> <strong> Grau de Parentesco: </strong>''|| INITCAP(GRAU_PARENTESCO)',
'       END                                             CARD_TEXT,',
'       ',
'       CASE WHEN :P5_ID_BENEFICIARIO IS NULL THEN',
'        ''<a href="#" alt="''||ID||''" class="selecionarBeneficiario"> <button id="DIVButton" type="button">Selecionar</button>  </a>''',
'       END                                             CARD_SUBTEXT,',
'       ID',
'  FROM (SELECT BENE.NOME                   NOME,',
'               FNC_MASK_CNPJ_CPF(BENE.CPF) CPF,',
'               BENE.SEXO,',
'               BENE.DATA_NASCIMENTO,',
'               BENE.ID,',
'               1 ORDEM,',
'               BENE.ID_TITULAR,',
'               BENE.ID_GRAU_PARENTESCO,',
'               GRPA.DESCRICAO GRAU_PARENTESCO',
'          FROM CRM_BENEFICIARIO    BENE,',
'               RMS_GRAU_PARENTESCO GRPA',
'         WHERE GRPA.ID(+) = BENE.ID_GRAU_PARENTESCO',
'           AND BENE.ID = 1',
'        UNION ALL',
'        SELECT BENE_DEP.NOME                   NOME,',
'               FNC_MASK_CNPJ_CPF(BENE_DEP.CPF) CPF,',
'               BENE_DEP.SEXO,',
'               BENE_DEP.DATA_NASCIMENTO,',
'               BENE_DEP.ID,',
'               2 ORDEM,',
'               BENE_DEP.ID_TITULAR,',
'               BENE_DEP.ID_GRAU_PARENTESCO,',
'               GRPA.DESCRICAO GRAU_PARENTESCO',
'          FROM CRM_BENEFICIARIO    BENE_DEP,',
'               RMS_GRAU_PARENTESCO GRPA',
'         WHERE GRPA.ID(+)          = BENE_DEP.ID_GRAU_PARENTESCO',
'           AND BENE_DEP.ID_TITULAR = 1',
'        ORDER BY ORDEM, NOME)',
' WHERE ((:P5_ID_BENEFICIARIO IS NOT NULL',
'     AND ID = :P5_ID_BENEFICIARIO)',
'     OR (:P5_ID_BENEFICIARIO IS NULL))'))
,p_ajax_enabled=>'Y'
,p_ajax_items_to_submit=>'P5_ID_BENEFICIARIO'
,p_lazy_loading=>false
,p_query_row_template=>wwv_flow_imp.id(401091584415715749)
,p_query_num_rows=>15
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_show_nulls_as=>'-'
,p_query_num_rows_type=>'ROW_RANGES'
,p_pagination_display_position=>'BOTTOM_RIGHT'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(407196578229624088)
,p_query_column_id=>1
,p_column_alias=>'CARD_TITLE'
,p_column_display_sequence=>2
,p_column_heading=>'Card Title'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(407195791574624085)
,p_query_column_id=>2
,p_column_alias=>'CARD_INITIALS'
,p_column_display_sequence=>5
,p_column_heading=>'Card Initials'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(407197031295624089)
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
 p_id=>wwv_flow_imp.id(407195369122624084)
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
 p_id=>wwv_flow_imp.id(407196203797624086)
,p_query_column_id=>5
,p_column_alias=>'ID'
,p_column_display_sequence=>1
,p_column_heading=>'Id'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(447263282502736613)
,p_plug_name=>unistr('Possui alguma informa\00E7\00E3o adicional referente a sua solicita\00E7\00E3o? Caso tenha preencha abaixo')
,p_parent_plug_id=>wwv_flow_imp.id(466186660249811015)
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--stacked:t-Region--scrollBody:t-Form--noPadding:t-Form--large:margin-top-sm:margin-left-none:margin-right-none'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>141
,p_plug_display_point=>'SUB_REGIONS'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(447993543449826379)
,p_plug_name=>'Prestador'
,p_region_name=>'divPrestador'
,p_parent_plug_id=>wwv_flow_imp.id(466186660249811015)
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--stacked:t-Region--scrollBody:margin-top-sm:margin-left-none:margin-right-none'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>10
,p_plug_display_point=>'SUB_REGIONS'
,p_plug_display_condition_type=>'ITEM_IS_NOT_NULL'
,p_plug_display_when_condition=>'P5_ID_PRESTADOR'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(447995759267826401)
,p_plug_name=>unistr('Possui algum sintoma que n\00E3o foi citado? Caso tenha preencha abaixo')
,p_parent_plug_id=>wwv_flow_imp.id(466186660249811015)
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--stacked:t-Region--scrollBody:t-Form--stretchInputs:margin-top-sm:margin-left-none:margin-right-sm'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>81
,p_plug_display_point=>'SUB_REGIONS'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(466451647550141179)
,p_plug_name=>unistr('Quais s\00E3o seus sintomas?')
,p_parent_plug_id=>wwv_flow_imp.id(466186660249811015)
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:i-h190:t-Region--stacked:t-Region--scrollBody:t-Form--stretchInputs:margin-top-sm:margin-left-none:margin-right-sm'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>61
,p_plug_display_point=>'SUB_REGIONS'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(515756327337749506)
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
'                  text: ''&P5_MSG_RETORNO.''',
'              })',
'</script>'))
,p_plug_display_condition_type=>'FUNCTION_BODY'
,p_plug_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
' IF :P5_RETORNO != ''1'' THEN',
'  RETURN TRUE;',
' END IF;',
'END;'))
,p_plug_display_when_cond2=>'PLSQL'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(407197354258624090)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(441715990788131916)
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
 p_id=>wwv_flow_imp.id(407202113830624093)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(447263282502736613)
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
' WHERE ID = :P5_ID',
'   AND STATUS NOT IN (''E'',''C'')'))
,p_button_condition_type=>'EXISTS'
,p_icon_css_classes=>'fa-refresh'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(407201739158624093)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(447263282502736613)
,p_button_name=>'Voltar'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--large:t-Button--primary:t-Button--iconLeft:t-Button--hoverIconPush:t-Button--gapLeft:t-Button--gapTop:t-Button--gapBottom'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'Voltar'
,p_button_position=>'BELOW_BOX'
,p_button_alignment=>'LEFT'
,p_button_execute_validations=>'N'
,p_icon_css_classes=>'fa-arrow-left'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(407202504300624094)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(447263282502736613)
,p_button_name=>'Criar'
,p_button_action=>'DEFINED_BY_DA'
,p_button_template_options=>'#DEFAULT#:t-Button--large:t-Button--success:t-Button--iconLeft:t-Button--hoverIconPush:t-Button--gapRight:t-Button--gapTop:t-Button--gapBottom'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'Agendar Consulta'
,p_button_position=>'BELOW_BOX'
,p_button_alignment=>'RIGHT'
,p_warn_on_unsaved_changes=>null
,p_button_condition=>'P5_ID'
,p_button_condition_type=>'ITEM_IS_NULL'
,p_icon_css_classes=>'fa-plus-circle'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(407214787595624104)
,p_branch_name=>'BTN_VOLTAR'
,p_branch_action=>'f?p=&APP_ID.:12:&SESSION.::&DEBUG.:RP::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>10
,p_branch_condition_type=>'REQUEST_EQUALS_CONDITION'
,p_branch_condition=>'Voltar'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(407215211834624104)
,p_branch_name=>'BTN_SUCESSO_AO_CRIAR'
,p_branch_action=>'f?p=&APP_ID.:12:&SESSION.::&DEBUG.:RP,12:P12_SITUACAO,P12_DSP_SITUACAO:2,Consulta Agendada&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>20
,p_branch_condition_type=>'FUNCTION_BODY'
,p_branch_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
' IF :P5_RETORNO = 1 THEN',
'  RETURN TRUE;',
' END IF;',
'END;'))
,p_branch_condition_text=>'PLSQL'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(407214430197624103)
,p_branch_name=>'BTN_ERRO_AO_CRIAR'
,p_branch_action=>'f?p=&APP_ID.:13:&SESSION.::&DEBUG.:RP::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>30
,p_branch_condition_type=>'FUNCTION_BODY'
,p_branch_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
' IF :P5_RETORNO = 0 THEN',
'  RETURN TRUE;',
' END IF;',
'END;'))
,p_branch_condition_text=>'PLSQL'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(407189318169624077)
,p_name=>'P5_DATA_CONSULTA'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(430267013259177007)
,p_prompt=>'Data da Consulta'
,p_placeholder=>'Ex: 01/01/2020'
,p_display_as=>'NATIVE_DATE_PICKER'
,p_cSize=>30
,p_cMaxlength=>10
,p_tag_attributes=>'onKeyPress="mascara(this,''##/##/####'');"'
,p_colspan=>2
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_template_options=>'#DEFAULT#'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'navigation_list_for', 'NONE',
  'show', 'button',
  'show_other_months', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(407189692856624078)
,p_name=>'P5_HORA_CONSULTA'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(430267013259177007)
,p_prompt=>'Hora'
,p_placeholder=>'Ex: 00:00'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_tag_attributes=>'onKeyPress="mascara(this,''##:##'');"'
,p_begin_on_new_line=>'N'
,p_colspan=>1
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
 p_id=>wwv_flow_imp.id(407190140619624078)
,p_name=>'P5_RETORNO'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(430267013259177007)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(407190499226624078)
,p_name=>'P5_JSON_ENVIO'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(430267013259177007)
,p_use_cache_before_default=>'NO'
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(407190951600624078)
,p_name=>'P5_ID_USUARIO_TOPMED'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(430267013259177007)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(407191332034624079)
,p_name=>'P5_ID_REUNIAO_WHEREBY'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(430267013259177007)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(407191670779624079)
,p_name=>'P5_URL_SALA'
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(430267013259177007)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(407192062932624079)
,p_name=>'P5_JSON_RETORNO'
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_imp.id(430267013259177007)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(407192759891624080)
,p_name=>'P5_ID_PRESTADOR'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(447993543449826379)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(407193196832624080)
,p_name=>'P5_DSP_PRESTADOR'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(447993543449826379)
,p_use_cache_before_default=>'NO'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT PRSE.DESCRICAO||'' ''||NVL(PRES.NOME_FANTASIA,PRES.RAZAO_SOCIAL) RAZAO_SOCIAL',
'  FROM RMS_PRESTADOR          PRES,',
'       RMS_PRESTADOR_SEGMENTO PRSE',
' WHERE PRSE.ID = PRES.ID_PRESTADOR_SEGMENTO',
'   AND PRES.ID = :P5_ID_PRESTADOR;'))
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
 p_id=>wwv_flow_imp.id(407193617720624080)
,p_name=>'P5_DSP_ESPECIALIDADE'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(447993543449826379)
,p_use_cache_before_default=>'NO'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ESPE.NOME',
'  FROM RMS_PRESTADOR_ESPECIALIDADE PRES,',
'       RMS_ESPECIALIDADE           ESPE',
' WHERE ESPE.ID = PRES.ID_ESPECIALIDADE',
'   AND PRES.ID = :P5_ID_PRESTADOR_ESPECIALIDADE'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_display_when=>'P5_ID_PRESTADOR'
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
 p_id=>wwv_flow_imp.id(407194000851624081)
,p_name=>'P5_DSP_VALOR'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(447993543449826379)
,p_use_cache_before_default=>'NO'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ''R$ ''||FNC_MASCARA_MONETARIA(VLR_CLINICA_REDEMAIS)',
'  FROM RMS_PRESTADOR_ESPECIALIDADE PRES,',
'       RMS_ESPECIALIDADE           ESPE',
' WHERE ESPE.ID = PRES.ID_ESPECIALIDADE',
'   AND PRES.ID = :P5_ID_PRESTADOR_ESPECIALIDADE'))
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
 p_id=>wwv_flow_imp.id(407194696354624081)
,p_name=>'P5_SINTOMAS'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(466451647550141179)
,p_prompt=>'Sintomas'
,p_display_as=>'NATIVE_CHECKBOX'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT NOME,',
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
 p_id=>wwv_flow_imp.id(407197760716624090)
,p_name=>'P5_MSG_RETORNO'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(441715990788131916)
,p_use_cache_before_default=>'NO'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
unistr('SELECT CASE WHEN :P5_RETORNO = ''0''    THEN ''Favor preencher os campos obrigat\00F3rios'''),
unistr('            WHEN :P5_RETORNO = ''2''    THEN ''Paciente n\00E3o encontrado'''),
unistr('            WHEN :P5_RETORNO = ''3''    THEN ''Data ou Hora da consulta inv\00E1lida.'''),
unistr('            WHEN :P5_RETORNO = ''4''    THEN ''Data da Consulta n\00E3o pode ser menor do que a Data Atual.'''),
'            WHEN :P5_RETORNO IS NULL  THEN ''''',
unistr('            ELSE ''Dados preenchidos inv\00E1lidos, verifique todas as informa\00E7\00F5es preenchidas'''),
'       END MSG_RETORNO',
'  FROM DUAL;'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(407198198825624090)
,p_name=>'P5_PAGE_RETORNO'
,p_item_sequence=>110
,p_item_plug_id=>wwv_flow_imp.id(441715990788131916)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(407198581841624091)
,p_name=>'P5_OUT_NUM_PROTOCOLO'
,p_item_sequence=>120
,p_item_plug_id=>wwv_flow_imp.id(441715990788131916)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(407199052518624091)
,p_name=>'P5_MENSAGEM'
,p_item_sequence=>130
,p_item_plug_id=>wwv_flow_imp.id(441715990788131916)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(407199388013624091)
,p_name=>'P5_NUM_PROTOCOLO'
,p_item_sequence=>140
,p_item_plug_id=>wwv_flow_imp.id(441715990788131916)
,p_display_as=>'NATIVE_HIDDEN'
,p_display_when=>'P5_ID'
,p_display_when_type=>'ITEM_IS_NOT_NULL'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(407199807078624092)
,p_name=>'P5_STATUS'
,p_item_sequence=>150
,p_item_plug_id=>wwv_flow_imp.id(441715990788131916)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(407200170243624092)
,p_name=>'P5_ID'
,p_item_sequence=>160
,p_item_plug_id=>wwv_flow_imp.id(441715990788131916)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(407200652669624092)
,p_name=>'P5_ID_BENEFICIARIO'
,p_item_sequence=>170
,p_item_plug_id=>wwv_flow_imp.id(441715990788131916)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(407201039717624092)
,p_name=>'P5_ID_PRESTADOR_ESPECIALIDADE'
,p_item_sequence=>180
,p_item_plug_id=>wwv_flow_imp.id(441715990788131916)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(407202852791624094)
,p_name=>'P5_OBSERVACAO'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(447263282502736613)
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
 p_id=>wwv_flow_imp.id(407203604583624095)
,p_name=>'P5_OUTROS_SINTOMAS'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(447995759267826401)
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
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(407206240313624098)
,p_name=>'AD_ATENDIDO_MESMO_MUNICIPIO'
,p_event_sequence=>10
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P5_ESCOLHER_CIDADE'
,p_condition_element=>'P5_ESCOLHER_CIDADE'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'S'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(407208683171624100)
,p_event_id=>wwv_flow_imp.id(407206240313624098)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_CLEAR'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P5_UF,P5_CIDADE,P5_BAIRRO'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(407209215148624100)
,p_event_id=>wwv_flow_imp.id(407206240313624098)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P5_DSP_UF,P5_DSP_CIDADE'
,p_attribute_01=>'N'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(407208239554624100)
,p_event_id=>wwv_flow_imp.id(407206240313624098)
,p_event_result=>'FALSE'
,p_action_sequence=>20
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P5_UF,P5_CIDADE'
,p_attribute_01=>'N'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(407207179187624099)
,p_event_id=>wwv_flow_imp.id(407206240313624098)
,p_event_result=>'FALSE'
,p_action_sequence=>30
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P5_DSP_CIDADE,P5_DSP_UF'
,p_attribute_01=>'N'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(407207748564624099)
,p_event_id=>wwv_flow_imp.id(407206240313624098)
,p_event_result=>'TRUE'
,p_action_sequence=>30
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P5_UF,P5_CIDADE'
,p_attribute_01=>'N'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(407206731034624099)
,p_event_id=>wwv_flow_imp.id(407206240313624098)
,p_event_result=>'TRUE'
,p_action_sequence=>40
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_EXECUTE_PLSQL_CODE'
,p_attribute_01=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'',
'BEGIN',
'SELECT BENE.UF,',
'       BENE.CIDADE,',
'       BENE.BAIRRO',
'  INTO :P5_DSP_UF,',
'       :P5_DSP_CIDADE,',
'       :P5_BAIRRO',
'  FROM CRM_BENEFICIARIO BENE',
' WHERE ID = :P5_ID_BENEFICIARIO;',
'EXCEPTION WHEN OTHERS THEN',
' NULL;',
'END;',
'',
'END;'))
,p_attribute_02=>'P5_ID_BENEFICIARIO'
,p_attribute_03=>'P5_DSP_UF,P5_DSP_CIDADE,P5_BAIRRO'
,p_attribute_04=>'N'
,p_attribute_05=>'PLSQL'
,p_wait_for_result=>'Y'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(407211521531624101)
,p_name=>'AD_DADOS_BENEFICIARIO'
,p_event_sequence=>50
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P5_ID_BENEFICIARIO'
,p_condition_element=>'P5_ID_BENEFICIARIO'
,p_triggering_condition_type=>'NOT_NULL'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(407211972239624101)
,p_event_id=>wwv_flow_imp.id(407211521531624101)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_SET_VALUE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P5_ESCOLHER_CIDADE'
,p_attribute_01=>'STATIC_ASSIGNMENT'
,p_attribute_02=>'S'
,p_attribute_09=>'N'
,p_wait_for_result=>'Y'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(407209602252624100)
,p_name=>'AD_SELECIONA_BENEFICIARIO'
,p_event_sequence=>60
,p_triggering_element_type=>'JQUERY_SELECTOR'
,p_triggering_element=>'.selecionarBeneficiario'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'click'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(407210061631624101)
,p_event_id=>wwv_flow_imp.id(407209602252624100)
,p_event_result=>'TRUE'
,p_action_sequence=>30
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P5_ID_BENEFICIARIO'
,p_attribute_01=>'$("#P5_ID_BENEFICIARIO").val($(this.triggeringElement).attr(''alt''));'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(407211099522624101)
,p_event_id=>wwv_flow_imp.id(407209602252624100)
,p_event_result=>'TRUE'
,p_action_sequence=>40
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P5_ID_BENEFICIARIO'
,p_attribute_01=>'N'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(407210573982624101)
,p_event_id=>wwv_flow_imp.id(407209602252624100)
,p_event_result=>'TRUE'
,p_action_sequence=>50
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_SET_VALUE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P5_ESCOLHER_CIDADE'
,p_attribute_01=>'STATIC_ASSIGNMENT'
,p_attribute_02=>'S'
,p_attribute_09=>'N'
,p_wait_for_result=>'Y'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(407212442153624102)
,p_name=>'AD_GERA_JSON'
,p_event_sequence=>80
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P5_DATA_CONSULTA,P5_HORA_CONSULTA'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
,p_da_event_comment=>'P13_DATA_CONSULTA,P13_HORA_CONSULTA'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(407213433656624103)
,p_event_id=>wwv_flow_imp.id(407212442153624102)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_EXECUTE_PLSQL_CODE'
,p_attribute_01=>wwv_flow_string.join(wwv_flow_t_varchar2(
'    DECLARE',
' V_DATA_INSERT  VARCHAR2(100);',
' V_DATA_INICIO  VARCHAR2(100);',
' V_DATA_FIM     VARCHAR2(100);',
' --',
' V_PREFIXO      VARCHAR2(255);',
' ',
'BEGIN',
'',
' IF :P5_DATA_CONSULTA IS NULL OR :P5_HORA_CONSULTA IS NULL THEN',
'  :P5_RETORNO := 0;',
' ELSE ',
'',
'  BEGIN',
unistr('   /*PREPARA\00C7\00C3O DO JSON*/'),
'   SELECT TO_CHAR(TO_DATE(SUBSTR(DATA_INICIO,1,10),''DD/MM/RRRR''),''RRRR-MM-DD'')||''T''||SUBSTR(DATA_INICIO,12,9)||''Z'' DATA_INICIO,',
'          TO_CHAR(TO_DATE(SUBSTR(DATA_FIM,1,10),''DD/MM/RRRR''),''RRRR-MM-DD'')||''T''||SUBSTR(DATA_FIM,12,9)||''Z''       DATA_FIM',
'     INTO V_DATA_INICIO,',
'          V_DATA_FIM',
'    FROM (',
'          SELECT TO_CHAR(TO_TIMESTAMP(:P5_DATA_CONSULTA||'' ''||:P5_HORA_CONSULTA, ''DD/MM/YYYY HH24:MI:SS''),''DD/MM/YYYY HH24:MI:SS'')                        DATA_INICIO,',
'                 TO_CHAR(TO_TIMESTAMP(:P5_DATA_CONSULTA||'' ''||:P5_HORA_CONSULTA, ''DD/MM/YYYY HH24:MI:SS'') + interval ''30'' minute,''DD/MM/YYYY HH24:MI:SS'') DATA_FIM',
'            FROM DUAL);',
'',
'   V_DATA_INSERT := TO_TIMESTAMP(:P5_DATA_CONSULTA||'' ''||:P5_HORA_CONSULTA, ''DD/MM/YYYY HH24:MI:SS'');',
'  EXCEPTION WHEN OTHERS THEN',
'   :P5_RETORNO := 3;',
'  END;',
'   ',
'   IF V_DATA_INSERT < LOCALTIMESTAMP THEN',
'     :P5_RETORNO    := 4;',
'     :P5_JSON_ENVIO := NULL;',
'   ELSE',
'   ',
'    :P5_JSON_ENVIO:= ''{',
'                         "cpf":            "11294119826",',
'                         "modoSala":       "normal",',
'                         "dataInicio":     "''||V_DATA_INICIO||''",',
'                         "dataFinal":      "''||V_DATA_FIM||''"',
'                       }'';',
'                       ',
'   :P5_RETORNO := NULL;',
'   ',
'   END IF;',
' ',
' END IF;',
' ',
'END;'))
,p_attribute_02=>'P5_DATA_CONSULTA,P5_HORA_CONSULTA,P5_ID_BENEFICIARIO'
,p_attribute_03=>'P5_RETORNO,P5_JSON_ENVIO'
,p_attribute_04=>'N'
,p_attribute_05=>'PLSQL'
,p_wait_for_result=>'Y'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(407212949095624102)
,p_event_id=>wwv_flow_imp.id(407212442153624102)
,p_event_result=>'TRUE'
,p_action_sequence=>30
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P5_JSON_ENVIO'
,p_attribute_01=>'N'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(407213935674624103)
,p_event_id=>wwv_flow_imp.id(407212442153624102)
,p_event_result=>'TRUE'
,p_action_sequence=>40
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P5_RETORNO'
,p_attribute_01=>'N'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(407204815090624096)
,p_name=>'AD_AGENDAR'
,p_event_sequence=>90
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_imp.id(407202504300624094)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'click'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(407205289510624097)
,p_event_id=>wwv_flow_imp.id(407204815090624096)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attribute_01=>'fncGeraSala();'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(407205794229624098)
,p_event_id=>wwv_flow_imp.id(407204815090624096)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attribute_01=>'createButton();'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(407203970169624095)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'PRC_BENE_BNF_PROTOCOLO_INCLUSAO'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'  PRC_BENE_BNF_TELECONSULTA(:P5_ID_BENEFICIARIO,',
'						    :P5_SINTOMAS,',
'						    :P5_OUTROS_SINTOMAS,',
'						    :P5_OBSERVACAO,',
'                            TO_CHAR(SYSDATE,''YYYY''),',
'                            :P5_DATA_CONSULTA,',
'                            :P5_HORA_CONSULTA,',
'                            :P5_JSON_ENVIO,',
'                            :P5_JSON_RETORNO,',
'                            :P5_ID_REUNIAO_WHEREBY,',
'                            :P5_ID_USUARIO_TOPMED,',
'                            :P5_URL_SALA,',
' 						    :GLOBAL_APP_USER,',
'						    SYSDATE,',
'						    :P5_ID,',
'                            :P5_OUT_NUM_PROTOCOLO,',
'                            :P5_RETORNO,',
'						    :P5_MENSAGEM);',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when=>'criarRegistro'
,p_process_when_type=>'REQUEST_EQUALS_CONDITION'
,p_internal_uid=>288071536966581912
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(407204354513624096)
,p_process_sequence=>20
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
' IF :P5_ESCOLHER_CIDADE = ''S'' THEN',
'  V_CIDADE := :P5_DSP_CIDADE;',
'  V_ESTADO := :P5_DSP_UF;',
' ELSIF :P5_ESCOLHER_CIDADE = ''N'' THEN',
'  V_CIDADE := :P5_CIDADE;',
'  V_ESTADO := :P5_UF;',
' END IF;',
' ',
' V_BAIRRO := :P5_BAIRRO;',
'',
'/*RAISE_APPLICATION_ERROR(-20001,NVL(:P5_DSP_UF,:P5_UF));*/',
'',
'PRC_BENE_BNF_PROTOCOLO_ALTERACAO(P_ID                        => :P5_ID,',
'                                 P_ID_BENEFICIARIO           => :P5_ID_BENEFICIARIO,',
'						         P_TIPO_RETORNO_BENEFICIARIO => :P5_TIPO_RETORNO,',
'								 P_EMAIL                     => :P5_EMAIL,',
'								 P_NUM_TELEFONE              => :P5_TELEFONE,',
'								 P_DIA_SEMANA                => :P5_DIA_SEMANA,',
'								 P_PERIODO                   => :P5_PERIODO,',
'								 P_SINTOMA                   => :P5_SINTOMAS,',
'								 P_OUTROS_SINTOMAS           => :P5_OUTROS_SINTOMAS,',
'								 P_ID_ESPECIALIDADE          => :P5_ESPECIALIDADE,',
'								 P_ESTADO                    => V_ESTADO,',
'								 P_CIDADE                    => V_CIDADE,',
'                                 P_BAIRRO                    => V_BAIRRO,',
'								 P_OBSERVACAO                => :P5_OBSERVACAO,',
'								 P_STATUS                    => :P5_STATUS,',
'                                 P_ATENDIDO_MESMA_CIDADE     => :P5_ESCOLHER_CIDADE,',
'						         P_USUARIO_ALTERACAO         => :GLOBAL_APP_USER,',
'								 P_DATA_ALTERACAO            => SYSDATE,',
'								 PO_MENSAGEM                 => :P5_MENSAGEM);',
'                                 ',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_type=>'NEVER'
,p_process_success_message=>'&P5_MENSAGEM.'
,p_internal_uid=>288071921310581913
);
wwv_flow_imp.component_end;
end;
/
