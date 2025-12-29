prompt --application/pages/page_00038
begin
--   Manifest
--     PAGE: 00038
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
 p_id=>38
,p_name=>'Teste Dinamico'
,p_alias=>'TESTE-DINAMICO'
,p_step_title=>'Teste Dinamico'
,p_autocomplete_on_off=>'OFF'
,p_page_template_options=>'#DEFAULT#'
,p_page_component_map=>'10'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(265425304861338337)
,p_plug_name=>'New'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>20
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_grid_column_span=>11
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'  CURSOR C_DADOS IS',
'     select ID, DESCRICAO_TOPICO, ORDEM',
'       from rms_topico',
'    WHERE id_cliente = 549',
'      AND STATUS = ''A''',
'    order by ordem;',
'    			',
'BEGIN',
'',
'',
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
'	sys.htp.p(''<table id="customers" border=0>'');',
'	',
'	FOR C0 IN C_DADOS LOOP',
'',
'',
unistr('  --T\00D3PICO'),
'      sys.htp.p(''	<tr>'');',
'		sys.htp.p(''<th style="class="col col-12 apex-col-auto"; color: white;" colspan=3>'');',
'        sys.htp.p(''''||C0.DESCRICAO_TOPICO ||''</th>'');',
'	  sys.htp.p(''	</tr>'');  ',
'      sys.htp.p(''	<tr>'');',
'	  sys.htp.p(''	</tr>'');  ',
'',
'',
'    FOR C1 IN (SELECT ID, DESCRICAO_TOPICO_ITEM FROM RMS_TOPICO_ITEM where  id_topico = C0.ID) LOOP',
'	  --ITEM',
'',
'       sys.htp.p(''	<tr>'');',
'     --  sys.htp.p(''<td></td>'');',
'    --   sys.htp.p(''<td colspan=2>''||C1.DESCRICAO_TOPICO_ITEM ||''</td>'');',
'       sys.htp.p(''<th colspan=3>''||C1.DESCRICAO_TOPICO_ITEM ||''</th>'');',
'	  sys.htp.p(''	</tr>'');',
'		  --DETALHE',
'	    FOR C2 IN ( SELECT ID,DESCRICAO_TOPICO_DETALHE FROM RMS_TOPICO_ITEM_DETALHE WHERE ID_TOPICO_ITEM = C1.ID) LOOP',
'			  sys.htp.p(''<tr>'');',
'              sys.htp.p(''<td></td>'');',
'              sys.htp.p(''<td></td>'');',
'			  sys.htp.p(''<td>''||C2.DESCRICAO_TOPICO_DETALHE||''</td>'');',
'			  sys.htp.p(''</tr>'');	',
'			END LOOP;',
'	  END LOOP;		',
'  END LOOP;		',
'',
'	sys.htp.p(''</table>'');',
'',
'',
'',
'	sys.htp.p(''</body>'');',
'	sys.htp.p(''</html>'');',
'',
'',
'',
'END;'))
,p_plug_source_type=>'NATIVE_PLSQL'
);
wwv_flow_imp.component_end;
end;
/
