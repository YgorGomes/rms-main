prompt --application/pages/page_00055
begin
--   Manifest
--     PAGE: 00055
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
 p_id=>55
,p_name=>'RMS-INFO-PROTOCOLO'
,p_alias=>'RMS-INFO-PROTOCOLO'
,p_page_mode=>'MODAL'
,p_step_title=>'RMS-INFO-PROTOCOLO'
,p_autocomplete_on_off=>'OFF'
,p_javascript_code=>wwv_flow_string.join(wwv_flow_t_varchar2(
'function abrirLink() {',
'    window.open(apex.item("P52_COMO").getValue(), ''_blank'');',
'}'))
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'.apex-item-checkbox .apex-item-option input+label {',
'    pointer-events: none;',
'}   ',
'#P52_VALOR_DISPLAY {',
'    font-weight: 600;',
'    color: #9E9E9E;',
'    font-size: 35px;',
'    text-decoration: line-through;',
'}',
'#P52_VALOR_RMS_DISPLAY {',
'    font-weight: 600;',
'    color: #CE1D1D;',
'    font-size: 35px;',
'',
'}'))
,p_step_template=>wwv_flow_imp.id(251255879017003865)
,p_page_template_options=>'#DEFAULT#'
,p_dialog_height=>'800'
,p_dialog_width=>'1200'
,p_page_component_map=>'17'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(273301590700951520)
,p_plug_name=>'&P55_PRESTADOR.'
,p_region_template_options=>'#DEFAULT#:t-Region--stacked:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>20
,p_include_in_reg_disp_sel_yn=>'Y'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(273302188605951526)
,p_plug_name=>'Campos'
,p_parent_plug_id=>wwv_flow_imp.id(273301590700951520)
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--removeHeader:t-Region--noBorder:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>10
,p_plug_display_point=>'SUB_REGIONS'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(221075580225472323)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(273302188605951526)
,p_button_name=>'como'
,p_button_action=>'REDIRECT_URL'
,p_button_template_options=>'#DEFAULT#:t-Button--danger:t-Button--link:t-Button--pill:t-Button--padLeft'
,p_button_template_id=>wwv_flow_imp.id(401137767114715783)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Como chegar?'
,p_button_alignment=>'RIGHT'
,p_button_redirect_url=>'javascript:abrirLink()'
,p_grid_new_row=>'N'
,p_grid_new_column=>'Y'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(221075197956472322)
,p_button_sequence=>110
,p_button_plug_id=>wwv_flow_imp.id(273302188605951526)
,p_button_name=>'Agendar'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--large:t-Button--stretch:t-Button--gapTop:t-Button--gapBottom'
,p_button_template_id=>wwv_flow_imp.id(401137767114715783)
,p_button_image_alt=>'Agendar'
,p_button_alignment=>'RIGHT'
,p_button_redirect_url=>'f?p=&APP_ID.:4:&SESSION.::&DEBUG.::P4_ID_PRESTADOR,P4_ID_PRESTADOR_ESPECIALIDADE:&P55_ID_PRESTADOR.,&P55_ID_PRESTADOR_ESPECIALIDADE.'
,p_grid_new_row=>'N'
,p_grid_column=>10
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(221072838439472317)
,p_name=>'P55_ID_ESPECIALIDADE'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(273301590700951520)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(221073237049472319)
,p_name=>'P55_ID_PRESTADOR'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(273301590700951520)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(221073675975472319)
,p_name=>'P55_ID_PRESTADOR_ESPECIALIDADE'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(273301590700951520)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(221074044503472320)
,p_name=>'P55_PRESTADOR'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(273301590700951520)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(221074491932472320)
,p_name=>'P55_COMO'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(273301590700951520)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(221075981295472323)
,p_name=>'P55_ESPECIALIDADE'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(273302188605951526)
,p_prompt=>'Especialidade:'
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
 p_id=>wwv_flow_imp.id(221076364280472324)
,p_name=>'P55_ENDERECO'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(273302188605951526)
,p_prompt=>unistr('Endere\00E7o:')
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_colspan=>4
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
 p_id=>wwv_flow_imp.id(221076788244472324)
,p_name=>'P55_FORMAS'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(273302188605951526)
,p_prompt=>'Formas de Pagamento:'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT FORMA_PAGAMENTO',
'  FROM RMS_PRESTADOR',
' WHERE ID = :P55_ID_PRESTADOR'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_CHECKBOX'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT DESCRICAO, ID',
'  FROM RMS_FORMA_PAGAMENTO',
' WHERE STATUS = ''A'''))
,p_colspan=>6
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_of_columns', '2')).to_clob
,p_multi_value_type=>'SEPARATED'
,p_multi_value_separator=>':'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(221077164716472325)
,p_name=>'P55_ACESSIBILIDADE'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(273302188605951526)
,p_prompt=>'Acessibilidade:'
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
 p_id=>wwv_flow_imp.id(221077536929472325)
,p_name=>'P55_ESTACIONAMENTO'
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(273302188605951526)
,p_prompt=>'Estacionamento:'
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
 p_id=>wwv_flow_imp.id(221077967952472325)
,p_name=>'P55_EXAME'
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_imp.id(273302188605951526)
,p_prompt=>'Realiza Exames no local:'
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
 p_id=>wwv_flow_imp.id(221078339968472325)
,p_name=>'P55_VALOR'
,p_item_sequence=>90
,p_item_plug_id=>wwv_flow_imp.id(273302188605951526)
,p_prompt=>'Valor comum:'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_colspan=>3
,p_field_template=>wwv_flow_imp.id(401136623207715780)
,p_item_template_options=>'#DEFAULT#'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(221078813290472325)
,p_name=>'P55_VALOR_RMS'
,p_item_sequence=>100
,p_item_plug_id=>wwv_flow_imp.id(273302188605951526)
,p_prompt=>'Valor RMS:'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_colspan=>3
,p_field_template=>wwv_flow_imp.id(401136623207715780)
,p_item_template_options=>'#DEFAULT#'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(221079176803472342)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'prcCarregaDados'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select ''R$'' || fnc_mascara_monetaria(pe.vlr_clinica) ',
'    ,  ''R$'' || fnc_mascara_monetaria (pe.vlr_clinica_redemais) ',
'    ,  initcap(nvl(p.nome_fantasia, p.razao_social))',
'    ,  initcap(e.nome)               ',
'    ,  replace(initcap(p.logradouro || '', '' || p.numero || '' - '' || p.complemento || '' - '' || p.bairro ||',
'       '' '' || p.cidade) || ''-'' || upper(p.uf), '' -  - '', '' - '') ',
unistr('    , decode(p.acessibilidade, ''S'', ''Sim'', ''N\00E3o'') '),
unistr('    , decode(p.estacionamento, ''S'', ''Sim'', ''N\00E3o'') '),
unistr('    , decode(p.realiza_exame, ''S'', ''Sim'', ''N\00E3o'')   '),
'    , (select ''https://www.google.com/maps/dir/'' || c.logradouro || ''/'' ||',
'               lower(replace((p.logradouro || '','' || p.numero || '','' ||',
'                             p.cidade || '','' || p.uf),',
'                             '' '',',
'                             ''+'' ))',
'                        from temp_busca_cordenadas c',
'                      where c.login_usuario = :GLOBAL_APP_USER) link',
' --Into query',
'    into :P55_VALOR',
'    , :P55_VALOR_RMS',
'    , :P55_PRESTADOR',
'    , :P55_ESPECIALIDADE',
'    , :P55_ENDERECO',
'    , :P55_ACESSIBILIDADE',
'    , :P55_ESTACIONAMENTO',
'    , :P55_EXAME  ',
'    , :P55_COMO',
' --  ',
'  from rms_prestador p,',
'       rms_prestador_especialidade pe,',
'       rms_especialidade e,',
'       rms_especialidade_categoria ec',
'where p.id = pe.id_prestador',
'  and pe.id_especialidade = e.id',
'  and ec.id               = e.id_especialidade_categoria',
'  --filtros',
'  and e.id                = :P55_ID_ESPECIALIDADE',
'  and p.id                = :P55_ID_PRESTADOR',
'  and pe.id               = :P55_ID_PRESTADOR_ESPECIALIDADE;',
''))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>101946743600430159
);
wwv_flow_imp.component_end;
end;
/
