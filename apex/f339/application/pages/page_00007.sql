prompt --application/pages/page_00007
begin
--   Manifest
--     PAGE: 00007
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
 p_id=>7
,p_name=>'RMS-PORTAL-BENE-RELATORIO DEPENDENTES'
,p_page_mode=>'MODAL'
,p_step_title=>'Dependentes cadastrados'
,p_autocomplete_on_off=>'OFF'
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'/*CARD Title*/',
'.t-Card-title {',
'    color: #850707;',
'}',
'',
'/*CARD - Background*/',
'.t-Cards--basic .t-Card-wrap {',
'    display: flex;',
'    flex-direction: column;',
'    overflow: hidden;',
'    border-radius: 8px;',
'    border-color: #E1E1E1;',
'}',
'',
'#DIVButtonP7{',
'    background-color: #EC0000;',
'    border: transparent;',
'    color: #F0F0F0;',
'    font-size: 13px;',
'    vertical-align: middle;',
'    width: 120px;',
'    height: 30px;',
'    border-radius: 8px 0px 8px 8px;',
'    font-weight: 700;',
'}',
'',
'/*Botao Selecionar*/',
'.ButtonSelecione{',
'   text-align: right;',
'}'))
,p_step_template=>wwv_flow_imp.id(251255879017003865)
,p_page_template_options=>'#DEFAULT#'
,p_dialog_height=>'800'
,p_dialog_width=>'1200'
,p_page_comment=>wwv_flow_string.join(wwv_flow_t_varchar2(
'#btnVoltar{',
'    width: 160px;',
'}',
'',
'',
'',
'#RegionDependentes_heading{',
'    font-size: 22px;',
'    font-weight: 600;',
'    margin-bottom: 10px;',
'    color: #333333;',
'}',
'',
'/*TitleCards*/',
'.t-Cards--basic .t-Card-title {',
'    font-size: 15px;',
'    line-height: 2rem;',
'    margin: 0;',
'    overflow: hidden;',
'    margin-top: 20px;',
'    text-overflow: ellipsis;',
'    font-weight: bold;',
'    color: #333333;',
'}',
'',
'/*SubTitleCards*/',
'.t-Card-desc {',
'    color: #333333;',
'}',
'',
unistr('/*Espa\00E7o entre o title e a region*/'),
'.t-Region-headerItems--title {',
'    flex-grow: 1;',
'    text-align: left;',
'    padding: 1.5rem;',
'    padding-bottom: 15px;',
'    display: flex;',
'    align-items: center;',
'}',
'',
'.t-Region-body>.t-Cards {',
'    margin: 0;',
'    margin-top: 15px;',
'    margin-bottom: 15px;',
'}',
'',
'',
'',
'.t-Cards--basic .t-Card-icon {',
'    position: absolute;',
'    right: 16px;',
'    top: 12px;',
'    width: 32px;',
'    height: 32px;',
'    line-height: 32px;',
'}',
'',
'.t-Card-info {',
'    font-size: 1.1rem;',
'    line-height: 1.6rem;',
'    margin-top: 12px;',
'    overflow: hidden;',
'    text-overflow: ellipsis;',
'}',
'',
'.t-Cards--basic .t-Card-titleWrap {',
'    display: flex;',
'    flex-direction: column;',
'    justify-content: center;',
'    padding: 0px 64px 12px 16px;',
'    min-height: 50px;',
'    box-shadow: 0 -1px 0 rgba(0,0,0,0) inset;',
'}'))
,p_page_component_map=>'03'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(219637793360972133)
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
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(445354555160943867)
,p_name=>'Dependentes'
,p_region_name=>'RegionDependentes'
,p_template=>wwv_flow_imp.id(401075721993715737)
,p_display_sequence=>30
,p_include_in_reg_disp_sel_yn=>'Y'
,p_region_template_options=>'#DEFAULT#:t-Region--stacked:t-Region--hiddenOverflow'
,p_component_template_options=>'#DEFAULT#:t-Cards--basic:t-Cards--displayInitials:t-Cards--3cols:t-Cards--animRaiseCard'
,p_grid_column_span=>11
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT NOME                                                                                                  CARD_TITLE,',
'       ID,',
'       ''<strong>CPF:   </strong>''          || CPF_MASCARA||'' <br>''||',
'       ''<strong>Data Nascimento: </strong>''|| DATA_NASCIMENTO||'' <br>''||',
'       ''<strong>Sexo: </strong>''           || CASE WHEN SEXO = ''M'' THEN ''Masculino''',
'                                                   WHEN SEXO = ''F'' THEN ''Feminino''',
'                             END||',
'       CASE WHEN ID_GRAU_PARENTESCO IS NOT NULL THEN',
'       ''<br> <strong> Grau de Parentesco: </strong>''|| INITCAP(DESCRICAO)',
'       END                                                                                                   CARD_TEXT,',
'       UPPER(SUBSTR(NOME_INICIAIS,1,2))                                                                      CARD_INITIALS,',
'       ''<div class="ButtonSelecione"> <button id="DIVButtonP7" type="button">Editar</button> </div>''     CARD_SUBTEXT',
'  FROM VW_BENEFICIARIO_PORTAL',
' where ID_CLIENTE_BENEFICIARIO_TITULAR = :GLOBAL_ID_CLIENTE_BENEFICIARIO',
'ORDER BY NOME'))
,p_ajax_enabled=>'Y'
,p_lazy_loading=>false
,p_query_row_template=>wwv_flow_imp.id(401091584415715749)
,p_query_num_rows=>15
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_show_nulls_as=>'-'
,p_query_no_data_found=>'<div class="dados" style="text-align: center; font-size: 15px; " > Nenhum dependente cadastrado. </div>'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(405465088104759923)
,p_query_column_id=>1
,p_column_alias=>'CARD_TITLE'
,p_column_display_sequence=>3
,p_column_heading=>'Card Title'
,p_column_format=>'PCT_GRAPH:::'
,p_display_as=>'WITHOUT_MODIFICATION'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(405464280530759923)
,p_query_column_id=>2
,p_column_alias=>'ID'
,p_column_display_sequence=>2
,p_column_heading=>'Id'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(405463889363759922)
,p_query_column_id=>3
,p_column_alias=>'CARD_TEXT'
,p_column_display_sequence=>1
,p_column_heading=>'Card Text'
,p_column_format=>'PCT_GRAPH:::'
,p_display_as=>'WITHOUT_MODIFICATION'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(405464704321759923)
,p_query_column_id=>4
,p_column_alias=>'CARD_INITIALS'
,p_column_display_sequence=>4
,p_column_heading=>'Card Initials'
,p_column_format=>'PCT_GRAPH:::'
,p_display_as=>'WITHOUT_MODIFICATION'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(405449442962589231)
,p_query_column_id=>5
,p_column_alias=>'CARD_SUBTEXT'
,p_column_display_sequence=>5
,p_column_heading=>'Card Subtext'
,p_column_format=>'PCT_GRAPH:::'
,p_column_link=>'f?p=&APP_ID.:8:&SESSION.::&DEBUG.:8:P8_ID:#ID#'
,p_column_linktext=>'#CARD_SUBTEXT#'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_display_as=>'WITHOUT_MODIFICATION'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(405466498185759957)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(219637793360972133)
,p_button_name=>'CANCEL'
,p_button_static_id=>'btnVoltar'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--danger:t-Button--simple:t-Button--iconLeft:t-Button--hoverIconPush:t-Button--gapRight:t-Button--gapTop'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'Voltar'
,p_button_position=>'BOTTOM'
,p_button_alignment=>'LEFT'
,p_button_execute_validations=>'N'
,p_icon_css_classes=>'fa-arrow-left'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(405466103940759957)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(219637793360972133)
,p_button_name=>'Criar'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--danger:t-Button--iconLeft:t-Button--hoverIconPush'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'Novo Dependente'
,p_button_position=>'BOTTOM'
,p_button_alignment=>'RIGHT'
,p_button_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
' ',
' IF PKG_RMS_PORTAL.FNC_REGRA_DEPENDENTES(:GLOBAL_ID_CLIENTE_BENEFICIARIO) = 1 THEN',
'  RETURN TRUE;',
' ELSE',
'  RETURN FALSE;',
' END IF;',
'',
'END;'))
,p_button_condition2=>'PLSQL'
,p_button_condition_type=>'FUNCTION_BODY'
,p_icon_css_classes=>'fa-plus-circle'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(405468676143759964)
,p_branch_name=>'BTN_CRIAR'
,p_branch_action=>'f?p=&APP_ID.:8:&SESSION.::&DEBUG.:RP,8::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_when_button_id=>wwv_flow_imp.id(405466103940759957)
,p_branch_sequence=>10
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(405469074515759965)
,p_branch_name=>'BTN_VOLTAR'
,p_branch_action=>'f?p=&APP_ID.:&P7_PAGE_RETORNO.:&SESSION.::&DEBUG.:RP::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_when_button_id=>wwv_flow_imp.id(405466498185759957)
,p_branch_sequence=>20
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(405467699060759959)
,p_name=>'AD_teste_dialog'
,p_event_sequence=>10
,p_triggering_element_type=>'JAVASCRIPT_EXPRESSION'
,p_triggering_element=>'window'
,p_triggering_condition_type=>'JAVASCRIPT_EXPRESSION'
,p_triggering_expression=>'window'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
);
wwv_flow_imp.component_end;
end;
/
