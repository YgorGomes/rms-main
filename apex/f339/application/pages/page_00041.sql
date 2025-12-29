prompt --application/pages/page_00041
begin
--   Manifest
--     PAGE: 00041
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
 p_id=>41
,p_name=>'AJUDA 2'
,p_alias=>'AJUDA-2'
,p_step_title=>'AJUDA 2'
,p_autocomplete_on_off=>'OFF'
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'#btnVoltar{',
'     width: 160px;',
'}',
'',
'/*Fundo em Cinza*/',
'.t-Region-bodyWrap {',
'    background-color: #f2f2f2!important;',
'}',
'',
'/*Fundo do Collapse em branco*/',
'.t-Region--hideShow.is-expanded>.t-Region-bodyWrap {',
'    display: block;',
'    height: auto;',
'    background-color: #0000!important;',
'}',
'',
'/*Title da region da collapse*/',
'.t-Region--hideShow>.t-Region-header .t-Region-headerItems--title {',
'    padding-left: .8rem;',
'    color: #333333;',
'    font-size: 15px;',
'    font-weight: 600;',
'}',
'',
'#RegionAjuda_heading{',
'    font-size: 25px;',
'    font-weight: 600;',
'    margin-bottom: 10px;',
'    color: #333333;',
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
'}'))
,p_step_template=>wwv_flow_imp.id(403879592100264662)
,p_page_template_options=>'#DEFAULT#'
,p_page_component_map=>'03'
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(422039323779624321)
,p_name=>'Ajuda'
,p_region_name=>'RegionAjuda'
,p_template=>wwv_flow_imp.id(401073818017715736)
,p_display_sequence=>20
,p_include_in_reg_disp_sel_yn=>'Y'
,p_region_template_options=>'#DEFAULT#'
,p_component_template_options=>'#DEFAULT#:t-Report--altRowsDefault:t-Report--rowHighlight'
,p_grid_column_span=>11
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT TOP.DESCRICAO_TOPICO, TIT.DESCRICAO_TOPICO_ITEM, TID.DESCRICAO_TOPICO_DETALHE',
'  FROM RMS_TOPICO TOP',
'      ,RMS_TOPICO_ITEM TIT',
'      , RMS_TOPICO_ITEM_DETALHE TID',
' WHERE TOP.ID = TIT.ID_TOPICO',
'   AND TID.ID_TOPICO_ITEM = TIT.ID',
'   AND TOP.ID_CLIENTE = 549',
'   AND TOP.STATUS = ''A''',
'ORDER BY TOP.ID, TIT.ID, TID.ID'))
,p_ajax_enabled=>'Y'
,p_lazy_loading=>false
,p_query_row_template=>wwv_flow_imp.id(401104597576715756)
,p_query_num_rows=>10000
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(265427018995338354)
,p_query_column_id=>1
,p_column_alias=>'DESCRICAO_TOPICO'
,p_column_display_sequence=>10
,p_column_heading=>'Descricao Topico'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(265427096297338355)
,p_query_column_id=>2
,p_column_alias=>'DESCRICAO_TOPICO_ITEM'
,p_column_display_sequence=>20
,p_column_heading=>'Descricao Topico Item'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(265427176870338356)
,p_query_column_id=>3
,p_column_alias=>'DESCRICAO_TOPICO_DETALHE'
,p_column_display_sequence=>30
,p_column_heading=>'Descricao Topico Detalhe'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(232737029980217360)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(422039323779624321)
,p_button_name=>'BTN_VOLTAR'
,p_button_static_id=>'btnVoltar'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--primary:t-Button--iconLeft:t-Button--hoverIconPush:t-Button--gapRight:t-Button--gapTop'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>' Voltar '
,p_button_position=>'CLOSE'
,p_button_alignment=>'RIGHT'
,p_button_redirect_url=>'f?p=&APP_ID.:6:&SESSION.::&DEBUG.:6::'
,p_icon_css_classes=>'fa-home'
,p_grid_new_row=>'Y'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(232737353956217364)
,p_name=>'P41_TOPICO_1'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(422039323779624321)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(232737772300217367)
,p_name=>'P41_TOPICO_2'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(422039323779624321)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(232738157936217367)
,p_name=>'P41_TOPICO_3'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(422039323779624321)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(232738581063217368)
,p_name=>'P41_TOPICO_4'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(422039323779624321)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(232738999363217368)
,p_name=>'P41_TOPICO_5'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(422039323779624321)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(232739361716217368)
,p_name=>'P41_TOPICO_6'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(422039323779624321)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(232739784995217368)
,p_name=>'P41_TOPICO_7'
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(422039323779624321)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(232740225187217369)
,p_name=>'P41_TOPICO_8'
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_imp.id(422039323779624321)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(232740550854217369)
,p_name=>'P41_TOPICO_9'
,p_item_sequence=>90
,p_item_plug_id=>wwv_flow_imp.id(422039323779624321)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(232740988142217369)
,p_name=>'P41_TOPICO_10'
,p_item_sequence=>100
,p_item_plug_id=>wwv_flow_imp.id(422039323779624321)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(232741363009217369)
,p_name=>'P41_TOPICO_11'
,p_item_sequence=>110
,p_item_plug_id=>wwv_flow_imp.id(422039323779624321)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp.component_end;
end;
/
