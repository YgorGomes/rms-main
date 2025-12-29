prompt --application/pages/page_00040
begin
--   Manifest
--     PAGE: 00040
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
 p_id=>40
,p_name=>'COPIA AJUDA'
,p_alias=>'COPIA-AJUDA'
,p_step_title=>'COPIA AJUDA'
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
,p_page_component_map=>'10'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(422017352162308927)
,p_plug_name=>'Ajuda'
,p_region_name=>'RegionAjuda'
,p_region_template_options=>'#DEFAULT#:t-Region--textContent:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>20
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_grid_column_span=>11
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(422017461764308928)
,p_plug_name=>'&P40_TOPICO_1.'
,p_parent_plug_id=>wwv_flow_imp.id(422017352162308927)
,p_region_template_options=>'#DEFAULT#:is-collapsed:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401058683154715728)
,p_plug_display_sequence=>10
,p_plug_display_point=>'SUB_REGIONS'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(419684381108344260)
,p_plug_name=>'DETALHES -  P40_TOPICO_1'
,p_parent_plug_id=>wwv_flow_imp.id(422017461764308928)
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--removeHeader:t-Region--noBorder:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>10
,p_plug_display_point=>'SUB_REGIONS'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'  CURSOR C_DADOS_ITEM IS',
'	SELECT ID,',
'	       DESCRICAO_TOPICO_ITEM',
'		FROM RMS_TOPICO_ITEM ',
'	 WHERE ID_TOPICO = 3;   			',
'BEGIN',
'	sys.htp.p(''<br>'');',
'	sys.htp.p(''<!DOCTYPE html>'');',
'	sys.htp.p(''<html><head><style>'');',
'	sys.htp.p(''#customers {font-family: open sans,helvetica neue,Helvetica,Arial,sans-serif; border-collapse: collapse; width: 100%; }'');',
'	sys.htp.p(''#customers td, #customers th { border: 1px solid #ddd; padding: 4px; font-size: 1.2rem }'');',
'	sys.htp.p(''#customers tr:nth-child(even){background-color: #f2f2f2;}'');',
'	sys.htp.p(''#customers tr:hover {background-color: #ddd;}'');',
'	sys.htp.p(''#customers th { padding-top: 2px; padding-bottom: 2px; text-align: left; background-color: #1d3c85; color: white; }'');',
'	sys.htp.p(''h4 { font-size: 1.2rem; font-style: italic;  padding-left: 60; }'');',
'	sys.htp.p(''</style></head><body>'');	',
'	sys.htp.p(''<table id="customers">'');',
'	',
'	FOR C1 IN C_DADOS_ITEM LOOP',
unistr('	  --CABE\00C7ALHO'),
'	  sys.htp.p(''	<tr>'');',
'		sys.htp.p(''<th>''||C1.DESCRICAO_TOPICO_ITEM ||''</th>'');',
'	  sys.htp.p(''	</tr>'');',
'		  --DETALHE',
'	    FOR C2 IN ( SELECT ID,DESCRICAO_TOPICO_DETALHE FROM RMS_TOPICO_ITEM_DETALHE WHERE ID_TOPICO_ITEM = C1.ID) LOOP',
'			  sys.htp.p(''<tr>'');',
'			  sys.htp.p(''<td>''||C2.DESCRICAO_TOPICO_DETALHE||''</td>'');',
'			  sys.htp.p(''</tr>'');	',
'			END LOOP;',
'	  END LOOP;		',
'	sys.htp.p(''</table>'');',
'	sys.htp.p(''</body>'');',
'	sys.htp.p(''</html>'');',
'END;'))
,p_plug_source_type=>'NATIVE_PLSQL'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(232715007455901976)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(422017352162308927)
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
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(232715409415901984)
,p_name=>'P40_TOPICO_1'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(422017352162308927)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(232715790929901990)
,p_name=>'P40_TOPICO_2'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(422017352162308927)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(232716222181901990)
,p_name=>'P40_TOPICO_3'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(422017352162308927)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(232716609869901990)
,p_name=>'P40_TOPICO_4'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(422017352162308927)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(232717006017901990)
,p_name=>'P40_TOPICO_5'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(422017352162308927)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(232717424536901991)
,p_name=>'P40_TOPICO_6'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(422017352162308927)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(232717774420901991)
,p_name=>'P40_TOPICO_7'
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(422017352162308927)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(232718169148901991)
,p_name=>'P40_TOPICO_8'
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_imp.id(422017352162308927)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(232718614767901991)
,p_name=>'P40_TOPICO_9'
,p_item_sequence=>90
,p_item_plug_id=>wwv_flow_imp.id(422017352162308927)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(232718990357901991)
,p_name=>'P40_TOPICO_10'
,p_item_sequence=>100
,p_item_plug_id=>wwv_flow_imp.id(422017352162308927)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(232719430601901992)
,p_name=>'P40_TOPICO_11'
,p_item_sequence=>110
,p_item_plug_id=>wwv_flow_imp.id(422017352162308927)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(232726365447902054)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'PRC_HEAD_TOPICO'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
unistr('  --Orienta\00E7\00E3o - Servi\00E7os P\00FAblicos de Sa\00FAde'),
'  SELECT DESCRICAO_TOPICO',
'    INTO :P40_TOPICO_1',
'    FROM RMS_TOPICO',
'   WHERE ID = 3;',
unistr('	 --O benef\00EDcio atende emerg\00EAncia e urg\00EAncia?'),
'  SELECT DESCRICAO_TOPICO',
'    INTO :P40_TOPICO_2',
'    FROM RMS_TOPICO',
'   WHERE ID = 4;',
unistr('	 --O que a Assist\00EAncia Cuidar Mais oferece?'),
'  SELECT DESCRICAO_TOPICO',
'    INTO :P40_TOPICO_3',
'    FROM RMS_TOPICO',
'   WHERE ID = 5;',
unistr('	 --Eu recebo algum cart\00E3o ou carteirinha?'),
'  SELECT DESCRICAO_TOPICO',
'    INTO :P40_TOPICO_4',
'    FROM RMS_TOPICO',
'   WHERE ID = 6;	 ',
'	 --Dependentes',
'  SELECT DESCRICAO_TOPICO',
'    INTO :P40_TOPICO_5',
'    FROM RMS_TOPICO',
'   WHERE ID = 7;',
'	 --Agendamento de consultas e exames presenciais',
'	SELECT DESCRICAO_TOPICO',
'    INTO :P40_TOPICO_6',
'    FROM RMS_TOPICO',
'   WHERE ID = 8;',
'	 --Rede Credenciada',
'	SELECT DESCRICAO_TOPICO',
'    INTO :P40_TOPICO_7',
'    FROM RMS_TOPICO',
'   WHERE ID = 9;',
'	 --Atendimento de Telemedicina',
'	SELECT DESCRICAO_TOPICO',
'    INTO :P40_TOPICO_8',
'    FROM RMS_TOPICO',
'   WHERE ID = 10;',
'	--Desconto em medicamentos',
'	SELECT DESCRICAO_TOPICO',
'    INTO :P40_TOPICO_9',
'    FROM RMS_TOPICO',
'   WHERE ID = 11;',
unistr('	 --Seguro de doen\00E7as Graves'),
'	SELECT DESCRICAO_TOPICO',
'    INTO :P40_TOPICO_10',
'    FROM RMS_TOPICO',
'   WHERE ID = 12;',
'	 	 --Ouvidoria',
'	SELECT DESCRICAO_TOPICO',
'    INTO :P40_TOPICO_11',
'    FROM RMS_TOPICO',
'   WHERE ID = 13;		 ',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>113593932244859871
);
wwv_flow_imp.component_end;
end;
/
