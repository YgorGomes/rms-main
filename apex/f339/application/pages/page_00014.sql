prompt --application/pages/page_00014
begin
--   Manifest
--     PAGE: 00014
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
 p_id=>14
,p_name=>'RMS-AJUDA'
,p_alias=>'PNB-AJUDA'
,p_step_title=>'Ajuda'
,p_autocomplete_on_off=>'OFF'
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'#t_Header, .t-Footer{',
'    display: none;',
'}',
'',
'.t-Body-main{',
'    margin-top: 0px!important;   ',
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
'    color: #333333!important;',
'    font-size: 15px;',
'    font-weight: 600;',
'}',
'',
'#RegionAjuda_heading{',
'    font-size: 25px;',
'    font-weight: 600;',
'    margin-bottom: 10px;',
'    color: #ce1d1d;',
'}',
'',
'.t-Region-title a-Collapsible-heading{',
'    color: #333333!important;',
'}',
'',
'#customers th {',
'    background-color: #ffffff!important;',
'    color: #212121!important;',
'}'))
,p_step_template=>wwv_flow_imp.id(401033819537715709)
,p_page_template_options=>'#DEFAULT#'
,p_page_comment=>wwv_flow_string.join(wwv_flow_t_varchar2(
'#btnVoltar{',
'     width: 160px;',
'}'))
,p_page_component_map=>'10'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(408596373973391511)
,p_plug_name=>'Ajuda'
,p_region_name=>'RegionAjuda'
,p_region_template_options=>'#DEFAULT#:t-Region--textContent:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>20
,p_include_in_reg_disp_sel_yn=>'Y'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(265425496718338339)
,p_plug_name=>'&P14_TOPICO_12.'
,p_parent_plug_id=>wwv_flow_imp.id(408596373973391511)
,p_region_template_options=>'#DEFAULT#:is-collapsed:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401058683154715728)
,p_plug_display_sequence=>120
,p_plug_display_point=>'SUB_REGIONS'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(265425638470338340)
,p_plug_name=>'DETALHES -  P14_TOPICO_12'
,p_parent_plug_id=>wwv_flow_imp.id(265425496718338339)
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--removeHeader:t-Region--noBorder:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>20
,p_plug_display_point=>'SUB_REGIONS'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'  CURSOR C_DADOS_ITEM IS',
'	SELECT ID,',
'	       DESCRICAO_TOPICO_ITEM',
'		FROM RMS_TOPICO_ITEM ',
'	 WHERE ID_TOPICO = 68',
'     ORDER BY ORDEM;   			',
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
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(389903664785812853)
,p_plug_name=>'&P14_TOPICO_3.'
,p_parent_plug_id=>wwv_flow_imp.id(408596373973391511)
,p_region_template_options=>'#DEFAULT#:is-collapsed:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401058683154715728)
,p_plug_display_sequence=>30
,p_plug_display_point=>'SUB_REGIONS'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(389903799081812854)
,p_plug_name=>'DETALHES -  P14_TOPICO_3'
,p_parent_plug_id=>wwv_flow_imp.id(389903664785812853)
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
'	 WHERE ID_TOPICO = 59',
'     ORDER BY ORDEM;   			',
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
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(389903827641812855)
,p_plug_name=>'&P14_TOPICO_4.'
,p_parent_plug_id=>wwv_flow_imp.id(408596373973391511)
,p_region_template_options=>'#DEFAULT#:is-collapsed:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401058683154715728)
,p_plug_display_sequence=>40
,p_plug_display_point=>'SUB_REGIONS'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(389903940723812856)
,p_plug_name=>'DETALHES -  P14_TOPICO_4'
,p_parent_plug_id=>wwv_flow_imp.id(389903827641812855)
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
'	 WHERE ID_TOPICO = 60',
'     ORDER BY ORDEM;   			',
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
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(389904045668812857)
,p_plug_name=>'&P14_TOPICO_5.'
,p_parent_plug_id=>wwv_flow_imp.id(408596373973391511)
,p_region_template_options=>'#DEFAULT#:is-collapsed:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401058683154715728)
,p_plug_display_sequence=>50
,p_plug_display_point=>'SUB_REGIONS'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(389904152536812858)
,p_plug_name=>'DETALHES -  P14_TOPICO_5'
,p_parent_plug_id=>wwv_flow_imp.id(389904045668812857)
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
'	 WHERE ID_TOPICO = 61',
'     ORDER BY ORDEM;   			',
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
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(389904271539812859)
,p_plug_name=>'&P14_TOPICO_6.'
,p_parent_plug_id=>wwv_flow_imp.id(408596373973391511)
,p_region_template_options=>'#DEFAULT#:is-collapsed:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401058683154715728)
,p_plug_display_sequence=>60
,p_plug_display_point=>'SUB_REGIONS'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(389904369965812860)
,p_plug_name=>'DETALHES -  P14_TOPICO_6'
,p_parent_plug_id=>wwv_flow_imp.id(389904271539812859)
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
'	 WHERE ID_TOPICO = 62',
'     ORDER BY ORDEM;   			',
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
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(389904460017812861)
,p_plug_name=>'&P14_TOPICO_7.'
,p_parent_plug_id=>wwv_flow_imp.id(408596373973391511)
,p_region_template_options=>'#DEFAULT#:is-collapsed:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401058683154715728)
,p_plug_display_sequence=>70
,p_plug_display_point=>'SUB_REGIONS'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(389904548287812862)
,p_plug_name=>'DETALHES -  P14_TOPICO_7'
,p_parent_plug_id=>wwv_flow_imp.id(389904460017812861)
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
'	 WHERE ID_TOPICO = 63',
'     ORDER BY ORDEM;   			',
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
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(389904699526812863)
,p_plug_name=>'&P14_TOPICO_8.'
,p_parent_plug_id=>wwv_flow_imp.id(408596373973391511)
,p_region_template_options=>'#DEFAULT#:is-collapsed:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401058683154715728)
,p_plug_display_sequence=>80
,p_plug_display_point=>'SUB_REGIONS'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(391661980162857214)
,p_plug_name=>'DETALHES -  P14_TOPICO_8'
,p_parent_plug_id=>wwv_flow_imp.id(389904699526812863)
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
'	 WHERE ID_TOPICO = 64',
'     ORDER BY ORDEM;   			',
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
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(391662063770857215)
,p_plug_name=>'&P14_TOPICO_9.'
,p_parent_plug_id=>wwv_flow_imp.id(408596373973391511)
,p_region_template_options=>'#DEFAULT#:is-collapsed:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401058683154715728)
,p_plug_display_sequence=>90
,p_plug_display_point=>'SUB_REGIONS'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(391662099900857216)
,p_plug_name=>'DETALHES -  P14_TOPICO_9'
,p_parent_plug_id=>wwv_flow_imp.id(391662063770857215)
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
'	 WHERE ID_TOPICO = 65',
'     ORDER BY ORDEM;   			',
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
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(391662276551857217)
,p_plug_name=>'&P14_TOPICO_10.'
,p_parent_plug_id=>wwv_flow_imp.id(408596373973391511)
,p_region_template_options=>'#DEFAULT#:is-collapsed:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401058683154715728)
,p_plug_display_sequence=>100
,p_plug_display_point=>'SUB_REGIONS'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(391662306139857218)
,p_plug_name=>'DETALHES -  P14_TOPICO_10'
,p_parent_plug_id=>wwv_flow_imp.id(391662276551857217)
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
'	 WHERE ID_TOPICO = 66',
'     ORDER BY ORDEM;   			',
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
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(391662497391857219)
,p_plug_name=>'&P14_TOPICO_11.'
,p_parent_plug_id=>wwv_flow_imp.id(408596373973391511)
,p_region_template_options=>'#DEFAULT#:is-collapsed:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401058683154715728)
,p_plug_display_sequence=>110
,p_plug_display_point=>'SUB_REGIONS'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(391662564401857220)
,p_plug_name=>'DETALHES -  P14_TOPICO_11'
,p_parent_plug_id=>wwv_flow_imp.id(391662497391857219)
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
'	 WHERE ID_TOPICO = 67',
'     ORDER BY ORDEM;   			',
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
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(408596483575391512)
,p_plug_name=>'&P14_TOPICO_1.'
,p_parent_plug_id=>wwv_flow_imp.id(408596373973391511)
,p_region_template_options=>'#DEFAULT#:is-collapsed:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401058683154715728)
,p_plug_display_sequence=>10
,p_plug_display_point=>'SUB_REGIONS'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(406263402919426844)
,p_plug_name=>'DETALHES -  P14_TOPICO_1'
,p_parent_plug_id=>wwv_flow_imp.id(408596483575391512)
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
'	 WHERE ID_TOPICO = 57;   			',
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
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(408596602592391513)
,p_plug_name=>'&P14_TOPICO_2.'
,p_parent_plug_id=>wwv_flow_imp.id(408596373973391511)
,p_region_template_options=>'#DEFAULT#:is-collapsed:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401058683154715728)
,p_plug_display_sequence=>20
,p_plug_display_point=>'SUB_REGIONS'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(406264440540426854)
,p_plug_name=>'DETALHES -  P14_TOPICO_2'
,p_parent_plug_id=>wwv_flow_imp.id(408596602592391513)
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
'	 WHERE ID_TOPICO = 58;   			',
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
 p_id=>wwv_flow_imp.id(408597056107391518)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(408596373973391511)
,p_button_name=>'BTN_VOLTAR'
,p_button_static_id=>'btnVoltar'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--danger:t-Button--simple:t-Button--iconLeft:t-Button--hoverIconPush:t-Button--gapRight:t-Button--gapTop'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>' Voltar '
,p_button_position=>'CLOSE'
,p_button_alignment=>'RIGHT'
,p_button_redirect_url=>'f?p=&APP_ID.:6:&SESSION.::&DEBUG.:6::'
,p_button_condition_type=>'NEVER'
,p_icon_css_classes=>'fa-arrow-left'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(265425734715338341)
,p_name=>'P14_TOPICO_12'
,p_item_sequence=>120
,p_item_plug_id=>wwv_flow_imp.id(408596373973391511)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(389903125954812848)
,p_name=>'P14_TOPICO_7'
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(408596373973391511)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(389903211102812849)
,p_name=>'P14_TOPICO_8'
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_imp.id(408596373973391511)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(389903313573812850)
,p_name=>'P14_TOPICO_9'
,p_item_sequence=>90
,p_item_plug_id=>wwv_flow_imp.id(408596373973391511)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(389903418499812851)
,p_name=>'P14_TOPICO_10'
,p_item_sequence=>100
,p_item_plug_id=>wwv_flow_imp.id(408596373973391511)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(389903520811812852)
,p_name=>'P14_TOPICO_11'
,p_item_sequence=>110
,p_item_plug_id=>wwv_flow_imp.id(408596373973391511)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(406263676562426847)
,p_name=>'P14_TOPICO_1'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(408596373973391511)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(406263812957426848)
,p_name=>'P14_TOPICO_2'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(408596373973391511)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(406263924183426849)
,p_name=>'P14_TOPICO_3'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(408596373973391511)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(406264025335426850)
,p_name=>'P14_TOPICO_4'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(408596373973391511)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(406264069649426851)
,p_name=>'P14_TOPICO_5'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(408596373973391511)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(406264166371426852)
,p_name=>'P14_TOPICO_6'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(408596373973391511)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(406264262390426853)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'PRC_HEAD_TOPICO'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
unistr('  --Orienta\00E7\00E3o - Servi\00E7os P\00FAblicos de Sa\00FAde'),
'  SELECT DESCRICAO_TOPICO',
'    INTO :P14_TOPICO_1',
'    FROM RMS_TOPICO',
'   WHERE ID = 57;',
unistr('	 --O benef\00EDcio atende emerg\00EAncia e urg\00EAncia?'),
'  SELECT DESCRICAO_TOPICO',
'    INTO :P14_TOPICO_2',
'    FROM RMS_TOPICO',
'   WHERE ID = 58;',
unistr('	 --O que a Assist\00EAncia Cuidar Mais oferece?'),
'  SELECT DESCRICAO_TOPICO',
'    INTO :P14_TOPICO_3',
'    FROM RMS_TOPICO',
'   WHERE ID = 59;',
unistr('	 --Eu recebo algum cart\00E3o ou carteirinha?'),
'  SELECT DESCRICAO_TOPICO',
'    INTO :P14_TOPICO_4',
'    FROM RMS_TOPICO',
'   WHERE ID = 60;	 ',
'	 --Dependentes',
'  SELECT DESCRICAO_TOPICO',
'    INTO :P14_TOPICO_5',
'    FROM RMS_TOPICO',
'   WHERE ID = 61;',
'	 --Agendamento de consultas e exames presenciais',
'	SELECT DESCRICAO_TOPICO',
'    INTO :P14_TOPICO_6',
'    FROM RMS_TOPICO',
'   WHERE ID = 62;',
'	 --Rede Credenciada',
'	SELECT DESCRICAO_TOPICO',
'    INTO :P14_TOPICO_7',
'    FROM RMS_TOPICO',
'   WHERE ID = 63;',
'	 --Atendimento de Telemedicina',
'	SELECT DESCRICAO_TOPICO',
'    INTO :P14_TOPICO_8',
'    FROM RMS_TOPICO',
'   WHERE ID = 64;',
'	--Desconto em medicamentos',
'	SELECT DESCRICAO_TOPICO',
'    INTO :P14_TOPICO_9',
'    FROM RMS_TOPICO',
'   WHERE ID = 65;',
unistr('	 --Seguro de doen\00E7as Graves'),
'	SELECT DESCRICAO_TOPICO',
'    INTO :P14_TOPICO_10',
'    FROM RMS_TOPICO',
'   WHERE ID = 66;',
'	 	 --Ouvidoria',
'	SELECT DESCRICAO_TOPICO',
'    INTO :P14_TOPICO_11',
'    FROM RMS_TOPICO',
'   WHERE ID = 67    ;		 ',
'',
'   	SELECT DESCRICAO_TOPICO',
'    INTO :P14_TOPICO_12',
'    FROM RMS_TOPICO',
'   WHERE ID = 68   ;		 ',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>287131829187384670
);
wwv_flow_imp.component_end;
end;
/
