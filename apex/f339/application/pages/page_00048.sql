prompt --application/pages/page_00048
begin
--   Manifest
--     PAGE: 00048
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
 p_id=>48
,p_name=>'RMS-DETALHAMENTO DA COMPRA'
,p_alias=>'BFN-DETALHAMENTO-DA-COMPRA'
,p_page_mode=>'MODAL'
,p_step_title=>'Confirme os dados'
,p_autocomplete_on_off=>'OFF'
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'.ValorTotal{',
'    font-size: 21px;',
'    margin-left: 50px;',
'}',
'',
'.Produto{',
'    margin-left: -15px;',
'}',
'',
'.t-Region .t-Region-body {',
'    font-size: 17px;',
'    margin-left: 12px;',
'}',
'',
'.t-Region .t-Region-body {',
'    padding: 16px;',
'    padding-top: 0px;',
'}'))
,p_step_template=>wwv_flow_imp.id(251255879017003865)
,p_page_template_options=>'#DEFAULT#'
,p_dialog_height=>'600'
,p_dialog_width=>'1000'
,p_page_component_map=>'23'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(245140259804877233)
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
 p_id=>wwv_flow_imp.id(245140460380877235)
,p_plug_name=>'Dados'
,p_region_template_options=>'#DEFAULT#:t-Region--removeHeader:t-Region--textContent:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>20
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_display_column=>4
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(245141990538877250)
,p_plug_name=>'Produto'
,p_region_template_options=>'#DEFAULT#:t-Region--removeHeader:t-Region--textContent:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>40
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_display_column=>4
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="Produto">',
' <p><p><b>Produto:</b> &P48_DSP_PRODUTO..',
'</div>',
''))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(251224310256174970)
,p_plug_name=>'LISTA_PAGAMENTO'
,p_region_template_options=>'#DEFAULT#:margin-right-lg'
,p_component_template_options=>'t-WizardSteps--displayLabels'
,p_plug_template=>wwv_flow_imp.id(401048254937715723)
,p_plug_display_sequence=>40
,p_plug_display_point=>'REGION_POSITION_01'
,p_list_id=>wwv_flow_imp.id(251222094020174959)
,p_plug_source_type=>'NATIVE_LIST'
,p_list_template_id=>wwv_flow_imp.id(401135012686715776)
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(251251192364907058)
,p_plug_name=>'Valor Total'
,p_region_template_options=>'#DEFAULT#:t-Region--removeHeader:t-Region--textContent:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>60
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_grid_column_span=>4
,p_plug_display_column=>6
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="ValorTotal">',
' <p><p><b>Valor Total</b> R$ &P48_DSP_VALOR_PRODUTO..',
'</div>'))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(282634060396395773)
,p_plug_name=>'selos'
,p_region_template_options=>'#DEFAULT#:t-Region--removeHeader:t-Region--textContent:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>70
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_grid_column_span=>5
,p_plug_display_column=>7
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div>',
'<img src="#APP_IMAGES#selopci.png" width="150px" height="69px"  /> <img src="#APP_IMAGES#selossl.png" width="148px" height="69px" />',
'</div>'))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(531496622665622553)
,p_plug_name=>unistr('Cart\00E3o Selecionado')
,p_region_name=>'RegionCartoes'
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--textContent:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>50
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_grid_column_span=>6
,p_plug_display_column=>4
,p_location=>'WEB_SOURCE'
,p_web_src_module_id=>wwv_flow_imp.id(243373320700161551)
,p_query_where=>'IDCARTAOFORMAPAGAMENTO = :P48_ID_FORMA_PAGAMENTO'
,p_source_post_processing=>'WHERE_ORDER_BY_CLAUSE'
,p_lazy_loading=>false
,p_plug_source_type=>'NATIVE_CARDS'
,p_plug_query_num_rows_type=>'SCROLL'
,p_plug_query_no_data_found=>unistr('Nenhum cart\00E3o cadastrado')
,p_show_total_row_count=>false
);
wwv_flow_imp_page.create_card(
 p_id=>wwv_flow_imp.id(255551916606201624)
,p_region_id=>wwv_flow_imp.id(531496622665622553)
,p_layout_type=>'ROW'
,p_title_adv_formatting=>false
,p_title_column_name=>'NOMETITULAR'
,p_sub_title_adv_formatting=>false
,p_sub_title_column_name=>'NUMEROEXIBICAO'
,p_body_adv_formatting=>false
,p_second_body_adv_formatting=>false
,p_icon_source_type=>'URL'
,p_icon_image_url=>'#APP_IMAGES#&BANDEIRA..png'
,p_icon_css_classes=>'iconeCartao'
,p_icon_position=>'START'
,p_media_adv_formatting=>false
,p_pk1_column_name=>'IDCARTAOFORMAPAGAMENTO'
);
wwv_flow_imp_shared.create_web_source_comp_param(
 p_id=>wwv_flow_imp.id(255552985675201629)
,p_page_id=>48
,p_web_src_param_id=>wwv_flow_imp.id(243379008800208676)
,p_page_plug_id=>wwv_flow_imp.id(531496622665622553)
,p_value_type=>'ITEM'
,p_value=>'GLOBAL_ID_BENEFICIARIO_IUGU'
);
wwv_flow_imp_shared.create_web_source_comp_param(
 p_id=>wwv_flow_imp.id(255553536483201630)
,p_page_id=>48
,p_web_src_param_id=>wwv_flow_imp.id(243376440945174845)
,p_page_plug_id=>wwv_flow_imp.id(531496622665622553)
,p_value_type=>'NULL'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(245140364012877234)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(245140259804877233)
,p_button_name=>'BTN_FINALIZAR_COMPRA'
,p_button_action=>'REDIRECT_URL'
,p_button_template_options=>'#DEFAULT#:t-Button--iconLeft'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'Finalizar Compra'
,p_button_position=>'BELOW_BOX'
,p_button_alignment=>'RIGHT'
,p_button_redirect_url=>'javascript:fncConfirmaPgto(''EFETIVAR_COBRANCA'', ''&P48_DSP_VALOR_PRODUTO.'');'
,p_icon_css_classes=>'fa-check'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(245149603912021616)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(245140259804877233)
,p_button_name=>'BTN_VOLTAR'
,p_button_static_id=>'btnVoltar'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--danger:t-Button--simple:t-Button--iconLeft:t-Button--hoverIconPush:t-Button--gapRight'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'Voltar'
,p_button_position=>'BELOW_BOX'
,p_button_alignment=>'LEFT'
,p_button_redirect_url=>'f?p=&APP_ID.:39:&SESSION.::&DEBUG.:39::'
,p_icon_css_classes=>'fa-arrow-left'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(245141154293877242)
,p_branch_name=>'BTN_FINALIZAR_COMPRA'
,p_branch_action=>'f?p=&APP_ID.:20:&SESSION.::&DEBUG.:20:P20_ID_BENEFICIARIO:&GLOBAL_ID_CLIENTE_BENEFICIARIO.&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>10
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(245141437451877244)
,p_name=>'P48_DSP_PRODUTO'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(245140460380877235)
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT PRODUTO',
'  FROM RMS_PRODUTO',
' WHERE ID = :P48_ID_PRODUTO'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(245141529308877245)
,p_name=>'P48_ID_PRODUTO'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(245140460380877235)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(245142062802877251)
,p_name=>'P48_DSP_VALOR_PRODUTO'
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(245140460380877235)
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT FNC_MASCARA_MONETARIA(CPPR.VALOR_VENDA) VALOR',
'  FROM RMS_CONTRATO_PLANO_PRODUTO CPPR,',
'       RMS_PRODUTO                PROD',
' WHERE PROD.ID                = CPPR.ID_PRODUTO',
'   AND CPPR.STATUS            = 1',
'   AND PROD.ID                = :P48_ID_PRODUTO',
'   AND CPPR.ID_CONTRATO_PLANO = 108'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(245150864360077779)
,p_name=>'P48_ID_FORMA_PAGAMENTO'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(245140460380877235)
,p_use_cache_before_default=>'NO'
,p_item_default=>'P48_ID_FORMA_PAGAMENTO'
,p_item_default_type=>'ITEM'
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(245140921423877239)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'PRC_REALIZA_COBRANCA'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'',
' V_RETORNO     NUMBER;',
' V_PRODUTO     VARCHAR2(255);',
' V_VALOR_VENDA VARCHAR2(255);',
'',
'BEGIN',
'',
'SELECT PRODUTO,',
'       FNC_MASCARA_MONETARIA(CPPR.VALOR_VENDA)',
'  INTO V_PRODUTO,',
'       V_VALOR_VENDA',
'  FROM RMS_CONTRATO_PLANO_PRODUTO CPPR,',
'       RMS_PRODUTO                PROD',
' WHERE PROD.ID                = CPPR.ID_PRODUTO',
'   AND CPPR.STATUS            = 1',
'   AND PROD.ID                = :P48_ID_PRODUTO',
'   AND CPPR.ID_CONTRATO_PLANO = 108;',
'',
' PKG_INTEGRACOES_IUGU.PRC_COBRANCA_DIRETA_IUGU(P_ID_CLIENTE_BENEFICIARIO   => :GLOBAL_ID_CLIENTE_BENEFICIARIO,',
'                                               P_ID_CARTAO_FORMA_PAGAMENTO => :P48_ID_FORMA_PAGAMENTO,',
'                                               P_ITENS_DESCRICAO           => V_PRODUTO||'' R$ ''||V_VALOR_VENDA,',
'                                               P_ITENS_QUANTIDADE          => 1,',
'                                               P_ITENS_PRECO_CENTAVOS      => REPLACE(V_VALOR_VENDA,'',''),',
'                                               P_PARCELA                   => 1,',
'                                               P_DESCONTO_CENTAVOS         => 0,',
'                                               PO_RETORNO                  => V_RETORNO);',
'',
'  IF V_RETORNO = 0 THEN',
'   RAISE_APPLICATION_ERROR(-20001,''Falha ao realizar o pagamento'');',
'  END IF;',
'',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_process_error_message=>'Falha ao realizar o pagamento, tente novamente mais tarde.'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when=>'EFETIVAR_COBRANCA'
,p_process_when_type=>'REQUEST_IN_CONDITION'
,p_process_success_message=>'Pagamento realizado com sucesso.'
,p_internal_uid=>126008488220835056
);
wwv_flow_imp.component_end;
end;
/
