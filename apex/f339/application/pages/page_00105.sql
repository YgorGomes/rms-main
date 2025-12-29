prompt --application/pages/page_00105
begin
--   Manifest
--     PAGE: 00105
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
 p_id=>105
,p_name=>unistr('Participa\00E7\00E3o sorteio')
,p_alias=>unistr('ACEITE-CAPITALIZA\00C7\00C3O')
,p_page_mode=>'MODAL'
,p_step_title=>unistr('Participa\00E7\00E3o do sorteio')
,p_autocomplete_on_off=>'OFF'
,p_step_template=>wwv_flow_imp.id(251255879017003865)
,p_page_template_options=>'#DEFAULT#'
,p_page_component_map=>'16'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(172257486814483412)
,p_plug_name=>'items'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(401048254937715723)
,p_plug_display_sequence=>40
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(172257647238483414)
,p_plug_name=>'Numero da Sorte cadastrado'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(401048254937715723)
,p_plug_display_sequence=>30
,p_include_in_reg_disp_sel_yn=>'Y'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<style>',
'.justify {',
'  text-align: justify;',
'}',
'</style>',
'<p align=center style="text-align:center"><strong><u><span style="font-size:',
'11.0pt;font-weight:normal">&GLOBAL_NOME_USUARIO.<o:p></o:p></span></u></strong></p>',
'',
unistr('<p align=center style="text-align:center"><strong>N\00FAmero da Sorte: <b>&P105_NUMERO_SORTE.</b></p>')))
,p_plug_display_condition_type=>'ITEM_IS_NOT_NULL'
,p_plug_display_when_condition=>'P105_NUMERO_SORTE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(303181811098573378)
,p_plug_name=>'Termo'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(401048254937715723)
,p_plug_display_sequence=>20
,p_include_in_reg_disp_sel_yn=>'Y'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<style>',
'.justify {',
'  text-align: justify;',
'}',
'</style>',
'<p align=center style="text-align:center"><strong><u><span style="font-size:',
'11.0pt;font-weight:normal">Participe do Nosso Sorteio Mensal!<o:p></o:p></span></u></strong></p>',
'',
unistr('<p class="justify">Ao aderir ao nosso pacote de benef\00EDcios, voc\00EA ter\00E1 a oportunidade de concorrer a um sorteio mensal com o valor especificado nas condi\00E7\00F5es gerais do produto. Esses sorteios ocorrer\00E3o no \00FAltimo s\00E1bado de cada m\00EAs, a partir do m\00EAs seg')
||unistr('uinte \00E0 sua ades\00E3o.</p>'),
unistr('<p class="justify">Este sorteio faz parte de um t\00EDtulo de capitaliza\00E7\00E3o de pagamento \00FAnico, na modalidade incentivo, emitido pela MAPFRE CAPITALIZA\00C7\00C3O S/A., CNPJ 09.382.998/0001-00, com o processo SUSEP n\00B0 15414.901717/2019-02. Voc\00EA ter\00E1 direito a pa')
||unistr('rticipar de 12 sorteios mensais ao longo de todo o per\00EDodo de vig\00EAncia da campanha ou enquanto seu benef\00EDcio estiver ativo. Al\00E9m disso, o valor do pr\00EAmio anunciado \00E9 l\00EDquido de imposto de renda.</p>'),
unistr('<p class="justify">Para mais detalhes sobre os sorteios mensais, consulte as condi\00E7\00F5es gerais e o regulamento completo, no menu "Dados Pessoais" ou no \00EDcone "Condi\00E7\00F5es Gerais, no rodap\00E9 desta plataforma.'),
'',
'                   <br>',
unistr('    Para visualizar seu n\00FAmero da sorte, basta clicar no bot\00E3o abaixo.'),
'</p>',
'',
'',
'',
'',
'',
'',
'',
''))
,p_plug_display_condition_type=>'ITEM_IS_NULL'
,p_plug_display_when_condition=>'P105_NUMERO_SORTE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(303181953666573380)
,p_plug_name=>unistr('Bot\00F5es')
,p_parent_plug_id=>wwv_flow_imp.id(303181811098573378)
,p_region_template_options=>'#DEFAULT#:t-Region--removeHeader:t-Region--textContent:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>10
,p_plug_display_point=>'SUB_REGIONS'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(175988709394268274)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(303181953666573380)
,p_button_name=>'BTN_PARTICIPAR_SORTEIO'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--large:t-Button--danger:t-Button--iconRight:t-Button--hoverIconPush:t-Button--stretch:t-Button--gapTop:t-Button--gapBottom'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>unistr('Veja aqui seu n\00FAmero da sorte')
,p_icon_css_classes=>'fa-check'
,p_grid_new_row=>'Y'
,p_grid_column_span=>5
,p_grid_column=>4
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(175989720083268348)
,p_branch_name=>'RTN_HOME'
,p_branch_action=>'f?p=&APP_ID.:6:&SESSION.::&DEBUG.:::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>10
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(172256846525483406)
,p_name=>'P105_DATA_NASC'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(172257486814483412)
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select ',
'    data_nascimento',
'from rms_cliente_beneficiario',
'where id = :GLOBAL_ID_CLIENTE_BENEFICIARIO'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(172257209303483409)
,p_name=>'P105_NUMERO_SORTE'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(172257486814483412)
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(172257618312483413)
,p_name=>'P105_SERIE'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(172257486814483412)
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(200799094283555416)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'PRC_CLIENTE_ACEITE'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'PKG_RMS_CAPITALIZACAO.PRC_INCLUI_BENEFICIARIO (:GLOBAL_ID_CLIENTE_BENEFICIARIO, ',
'                                               :GLOBAL_ID_CONTRATO_PLANO,',
'                                               :P105_DATA_NASC,',
'                                               :GLOBAL_ID_BENEFICIARIO_TIPO,',
'                                               :GLOBAL_APP_USER,',
'                                               :P105_NUMERO_SORTE,',
'                                               :P105_SERIE);',
''))
,p_process_clob_language=>'PLSQL'
,p_process_error_message=>'#SQLERRM_TEXT#'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(175988709394268274)
,p_process_success_message=>wwv_flow_string.join(wwv_flow_t_varchar2(
unistr('N\00FAmero da sorte &P105_NUMERO_SORTE. gerado com sucesso.'),
'',
''))
,p_internal_uid=>81666661080513233
,p_process_comment=>unistr('Benefici\00E1rio foi cadastrado com \00EAxito e seu n\00FAmero da sorte est\00E1 dispon\00EDvel.')
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(183259581068601725)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'BUSCA_NUMERO_SORTE'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'begin',
'select ',
'      NUMERO_SORTE,',
'      SEQUENCIAL',
'into  :P105_NUMERO_SORTE,',
'      :P105_SERIE',
'from RMS_CAPTALIZACAO_RANGE_TMP',
'where id_beneficiario = :GLOBAL_ID_CLIENTE_BENEFICIARIO;',
'',
'exception ',
'     when no_data_found',
'       then null;',
'       ',
'    WHEN TOO_MANY_ROWS THEN',
unistr('        -- Tratar o caso onde mais de uma linha \00E9 retornada'),
'        DBMS_OUTPUT.PUT_LINE(''Mais de uma linha foi encontrada.'');',
'        :P105_NUMERO_SORTE := NULL;',
'        :P105_SERIE := NULL;',
'end;'))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>64127147865559542
);
wwv_flow_imp.component_end;
end;
/
