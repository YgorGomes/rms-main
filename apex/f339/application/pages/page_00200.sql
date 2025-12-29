prompt --application/pages/page_00200
begin
--   Manifest
--     PAGE: 00200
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
 p_id=>200
,p_name=>'PORTAL-BENEF-RMS-AJUDA_OLD'
,p_alias=>'PORTAL-BENEF-RMS-AJUDA-OLD'
,p_step_title=>'PORTAL-BENEF-RMS-AJUDA_OLD'
,p_autocomplete_on_off=>'OFF'
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'.t-Region-title {',
'    color: #000000!important;',
'}',
'',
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
 p_id=>wwv_flow_imp.id(606542880444548142)
,p_plug_name=>'Ajuda'
,p_region_name=>'RegionAjuda'
,p_region_template_options=>'#DEFAULT#:t-Region--textContent:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>20
,p_include_in_reg_disp_sel_yn=>'Y'
,p_ai_enabled=>false
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(604209909390583475)
,p_plug_name=>'DETALHES'
,p_parent_plug_id=>wwv_flow_imp.id(606542880444548142)
,p_region_template_options=>'#DEFAULT#:t-Region--removeHeader:t-Region--noUI:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>10
,p_plug_display_point=>'SUB_REGIONS'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'',
'CURSOR TOPICO IS',
'SELECT * ',
'  FROM RMS_TOPICO',
' WHERE ID_CLIENTE          = :GLOBAL_ID_CLIENTE',
'   AND ID_CLIENTE_CONTRATO = :GLOBAL_ID_CLIENTE_CONTRATO',
'   AND STATUS              = ''A''',
'ORDER BY ORDEM;',
'',
'CURSOR TOPICO_ITEM(P_ID_TOPICO NUMBER) IS',
'SELECT ID,',
'	   DESCRICAO_TOPICO_ITEM',
'  FROM RMS_TOPICO_ITEM ',
' WHERE ID_TOPICO = P_ID_TOPICO;',
'',
'BEGIN',
'',
'	sys.htp.p(''<!DOCTYPE html>'');',
'	sys.htp.p(''<html><head><style>'');',
'	sys.htp.p(''#customers {font-family: open sans,helvetica neue,Helvetica,Arial,sans-serif; border-collapse: collapse; width: 100%; }'');',
'	sys.htp.p(''#customers td, #customers th { border: 1px solid #ddd; padding: 4px; font-size: 1.2rem }'');',
'	sys.htp.p(''#customers tr:nth-child(even){background-color: #f2f2f2;}'');',
'	sys.htp.p(''#customers tr:hover {background-color: #ddd;}'');',
'	sys.htp.p(''#customers th { padding-top: 2px; padding-bottom: 2px; text-align: left; background-color: #1d3c85; color: white; }'');',
'	sys.htp.p(''h4 { font-size: 1.2rem; font-style: italic;  padding-left: 60; }'');',
'	sys.htp.p(''</style></head>'');',
'',
'',
'    FOR X IN TOPICO LOOP',
'        ',
'        sys.htp.p(''',
'        ',
'        <div class="t-Region t-Region--hideShow t-Region--scrollBody lto376180887760866910_0 a-Collapsible is-collapsed" id="R376180887760866910">',
'        ',
'        <div class="t-Region-header">',
'',
'         <div class="t-Region-headerItems  t-Region-headerItems--controls">',
'          <button class="t-Button t-Button--icon t-Button--hideShow" ',
'                  type="button" aria-labelledby="a_Collapsible1_R376180887760866910_heading" ',
'                  aria-controls="a_Collapsible1_R376180887760866910_content" ',
'                  aria-expanded="false">',
'          </button>',
'         </div>',
'         ',
'         <div class="t-Region-headerItems t-Region-headerItems--title">',
'          <h2 class="t-Region-title a-Collapsible-heading" id="a_Collapsible1_R376180887760866910_heading">''||X.DESCRICAO_TOPICO||''</h2>',
'         </div>',
'         ',
'        </div>',
'',
'        <div class="t-Region-body a-Collapsible-content" id="a_Collapsible1_R376180887760866910_content" aria-hidden="true" style="display: none;">',
'         <div class="container">',
'          <div class="row">',
'           <div class="col col-12 apex-col-auto"><div class="t-Region t-Region--noPadding t-Region--removeHeader t-Region--noBorder t-Region--scrollBody lto373847807104902242_0" id="R373847807104902242">',
'            <div class="t-Region-bodyWrap">',
'             <div class="t-Region-body">',
'             ',
'             <body>',
'              <table id="customers">'');',
'	',
'	          FOR C1 IN TOPICO_ITEM(X.ID) LOOP',
unistr('	          --CABE\00C7ALHO'),
'',
'   		      sys.htp.p(''<tr>',
'                          <th>''||C1.DESCRICAO_TOPICO_ITEM ||''</th>',
'                         </tr>'');',
'',
'		       --DETALHE',
'	           FOR C2 IN ( SELECT ID,DESCRICAO_TOPICO_DETALHE FROM RMS_TOPICO_ITEM_DETALHE WHERE ID_TOPICO_ITEM = C1.ID) LOOP',
'			    sys.htp.p(''<tr><td>''||C2.DESCRICAO_TOPICO_DETALHE||''</td></tr>'');',
'			   END LOOP;',
'	          END LOOP;		',
'',
'	sys.htp.p('' </table>',
'               </body>',
'               ',
'             </div>',
'            </div>',
'           </div>   ',
'          </div>',
'         </div>',
'        </div>      ',
'       </div>',
'      </div>',
'               '');',
'',
'    END LOOP;',
'',
'	sys.htp.p(''</html>'');',
'',
'END;'))
,p_plug_source_type=>'NATIVE_PLSQL'
,p_ai_enabled=>false
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(606542990046548143)
,p_plug_name=>'Topico'
,p_parent_plug_id=>wwv_flow_imp.id(606542880444548142)
,p_region_template_options=>'#DEFAULT#:is-collapsed:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401058683154715728)
,p_plug_display_sequence=>20
,p_plug_display_point=>'SUB_REGIONS'
,p_location=>null
,p_plug_display_condition_type=>'NEVER'
,p_ai_enabled=>false
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(230362724075681238)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(606542880444548142)
,p_button_name=>'BTN_VOLTAR'
,p_button_static_id=>'btnVoltar'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--danger:t-Button--simple:t-Button--iconLeft:t-Button--hoverIconPush:t-Button--gapRight:t-Button--gapTop'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>' Voltar '
,p_button_position=>'CLOSE'
,p_button_redirect_url=>'f?p=&APP_ID.:6:&SESSION.::&DEBUG.:6::'
,p_button_condition_type=>'NEVER'
,p_icon_css_classes=>'fa-arrow-left'
);
wwv_flow_imp.component_end;
end;
/
