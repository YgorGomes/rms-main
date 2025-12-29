prompt --application/pages/page_00043
begin
--   Manifest
--     PAGE: 00043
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
 p_id=>43
,p_name=>'RMS-SELECIONE O PLANO'
,p_alias=>'BNF-SELECIONE-O-PLANO'
,p_page_mode=>'MODAL'
,p_step_title=>'Selecione o Produto'
,p_autocomplete_on_off=>'OFF'
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'.a-CardView-mainContent, .a-CardView-subContent, .a-CardView-subTitle, .a-CardView-title {',
'    font-size: 15px;',
'}',
'',
'.a-CardView-header {',
'    text-align: center;',
'    font-size: 17px;',
'    font-weight: 600;',
'}',
'',
'.a-CardView-media--cover .a-CardView-mediaImg {',
'    object-fit: contain;',
'}',
'',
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
 p_id=>wwv_flow_imp.id(243557484805073177)
,p_plug_name=>'Planos'
,p_region_template_options=>'#DEFAULT#:t-Region--removeHeader:t-Region--textContent:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>30
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_display_condition_type=>'NEVER'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(243557743428073179)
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
 p_id=>wwv_flow_imp.id(251223519224174967)
,p_plug_name=>'LISTA_PAGAMENTO'
,p_region_template_options=>'#DEFAULT#:margin-right-lg'
,p_component_template_options=>'#DEFAULT#:t-WizardSteps--displayLabels'
,p_plug_template=>wwv_flow_imp.id(401048254937715723)
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_01'
,p_list_id=>wwv_flow_imp.id(251222094020174959)
,p_plug_source_type=>'NATIVE_LIST'
,p_list_template_id=>wwv_flow_imp.id(401135012686715776)
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(251250246601907048)
,p_plug_name=>'Planos'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(401048498139715723)
,p_plug_display_sequence=>20
,p_include_in_reg_disp_sel_yn=>'Y'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT PROD.PRODUTO,',
'       PROD.DESCRICAO,',
'       FNC_MASCARA_MONETARIA(CPPR.VALOR_VENDA) VALOR_VENDA,',
'       sys.dbms_lob.getlength("ARQUIVO")       ARQUIVO,',
'       prod.ARQUIVO                            ARQUIVOBLOB,',
'       PROD.ID,',
'       PROD.FILENAME,',
'       PROD.MIMETYPE',
'  FROM RMS_CONTRATO_PLANO_PRODUTO CPPR,',
'       RMS_PRODUTO                PROD',
' WHERE PROD.ID                = CPPR.ID_PRODUTO',
'   AND CPPR.STATUS            = 1',
'   AND CPPR.ID_CONTRATO_PLANO = 108',
'ORDER BY CPPR.VALOR_VENDA'))
,p_lazy_loading=>false
,p_plug_source_type=>'NATIVE_CARDS'
,p_plug_query_num_rows_type=>'SCROLL'
,p_plug_query_no_data_found=>'Nenhum Produto encontrado.'
,p_show_total_row_count=>false
);
wwv_flow_imp_page.create_card(
 p_id=>wwv_flow_imp.id(251250962050907056)
,p_region_id=>wwv_flow_imp.id(251250246601907048)
,p_layout_type=>'GRID'
,p_grid_column_count=>5
,p_title_adv_formatting=>true
,p_title_html_expr=>'<div> &PRODUTO. <p> R$ &VALOR_VENDA. </div>'
,p_title_css_classes=>'cardTitle'
,p_sub_title_adv_formatting=>false
,p_body_adv_formatting=>false
,p_body_column_name=>'DESCRICAO'
,p_body_css_classes=>'cardDescricao'
,p_second_body_adv_formatting=>false
,p_media_adv_formatting=>false
,p_media_source_type=>'BLOB'
,p_media_blob_column_name=>'ARQUIVOBLOB'
,p_media_display_position=>'BODY'
,p_media_appearance=>'WIDESCREEN'
,p_media_sizing=>'COVER'
,p_media_css_classes=>'imagemCard'
,p_pk1_column_name=>'ID'
,p_mime_type_column_name=>'MIMETYPE'
);
wwv_flow_imp_page.create_card_action(
 p_id=>wwv_flow_imp.id(251251121862907057)
,p_card_id=>wwv_flow_imp.id(251250962050907056)
,p_action_type=>'FULL_CARD'
,p_display_sequence=>10
,p_link_target_type=>'REDIRECT_PAGE'
,p_link_target=>'f?p=&APP_ID.:39:&SESSION.::&DEBUG.:39:P48_ID_PRODUTO:&ID.'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(245139644594875390)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(243557743428073179)
,p_button_name=>'BTN_VOLTAR'
,p_button_static_id=>'btnVoltar'
,p_button_action=>'DEFINED_BY_DA'
,p_button_template_options=>'#DEFAULT#:t-Button--danger:t-Button--simple:t-Button--iconLeft:t-Button--hoverIconPush:t-Button--gapRight'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'Voltar'
,p_button_position=>'BELOW_BOX'
,p_button_alignment=>'LEFT'
,p_button_execute_validations=>'N'
,p_warn_on_unsaved_changes=>null
,p_icon_css_classes=>' fa-arrow-left'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(245140053753877231)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(243557743428073179)
,p_button_name=>'PROXIMO'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--iconRight:t-Button--hoverIconPush'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>unistr('Pr\00F3ximo')
,p_button_position=>'BELOW_BOX'
,p_button_alignment=>'RIGHT'
,p_button_condition_type=>'NEVER'
,p_icon_css_classes=>'fa-arrow-right'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(245140680196877237)
,p_branch_name=>'BTN_PROXIMO'
,p_branch_action=>'f?p=&APP_ID.:39:&SESSION.::&DEBUG.:39::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>10
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(245141641170877246)
,p_name=>'P43_PLANO'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(243557484805073177)
,p_prompt=>'Selecione o plano/Valor:'
,p_display_as=>'NATIVE_RADIOGROUP'
,p_lov=>unistr('STATIC2(,):Plano B\00E1sico: R$ 39,001Plano Padr\00E3o: R$ 79,002Plano Premium: R$ 99,903Plano Premium Plus: R$ 299,904')
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_template_options=>'#DEFAULT#:t-Form-fieldContainer--xlarge'
,p_lov_display_extra=>'NO'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'execute_validations', 'Y',
  'number_of_columns', '1',
  'page_action_on_selection', 'SUBMIT')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(245141739278877247)
,p_name=>'AD_BTN_VOLTAR'
,p_event_sequence=>10
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_imp.id(245139644594875390)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'click'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(245141777230877248)
,p_event_id=>wwv_flow_imp.id(245141739278877247)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_DIALOG_CANCEL'
);
wwv_flow_imp.component_end;
end;
/
