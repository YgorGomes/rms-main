prompt --application/pages/page_00078
begin
--   Manifest
--     PAGE: 00078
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
 p_id=>78
,p_name=>'RMS-COMBO PET'
,p_alias=>'COMBO-PET'
,p_page_mode=>'MODAL'
,p_step_title=>'Combo PET'
,p_autocomplete_on_off=>'OFF'
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'.t-Region--noUI>.t-Region-bodyWrap>.t-Region-body {',
'    text-align: -webkit-center;',
'}',
'',
't-Form-fieldContainer--radioButtonGroup .apex-item-group--rc input + label, .apex-button-group input + label, .t-Button:not(.t-Button--simple), .ui-button, .a-Button, .a-Button.a-Button--popupLOV, .a-IG-button.a-IG-button--controls {',
'    color: #404040;',
'}'))
,p_page_template_options=>'#DEFAULT#'
,p_page_component_map=>'10'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(261561656676546389)
,p_plug_name=>'View PDF'
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--removeHeader:t-Region--noUI:t-Region--scrollBody:margin-left-md:margin-right-sm'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>20
,p_include_in_reg_disp_sel_yn=>'Y'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'begin',
'',
'htp.p(''<div style="">'');    ',
'htp.p(''<embed height="750px" width="650px" name="statement" '');    ',
'-- <img src="#APP_IMAGES#bannerCheckupMobile.jpg" style="height: 53rem;"> ',
'htp.p(''<img '');    ',
'',
'if :GLOBAL_COD_IGS_COMBO in (30889971, 31095741) then',
'  htp.p('' src="#APP_FILES#combo1.pdf"''); ',
'elsif  :GLOBAL_COD_IGS_COMBO in (30890005,31095742) then',
'  htp.p('' src="#APP_FILES#combo2.pdf"''); ',
'elsif  :GLOBAL_COD_IGS_COMBO in (30890076,31095744) then',
'  htp.p('' src="#APP_FILES#combo3.pdf"''); ',
'end if;',
'htp.p('' type="application/pdf" />'');     ',
'htp.p(''</div>''); ',
'',
'end;'))
,p_plug_source_type=>'NATIVE_PLSQL'
,p_plug_comment=>wwv_flow_string.join(wwv_flow_t_varchar2(
'begin',
'/*height="750px" width="650px"*/',
'',
'htp.p(''<div style="">'');    ',
'--htp.p(''<embed height="750px" width="650px" name="statement" '');    ',
'-- <img src="#APP_IMAGES#bannerCheckupMobile.jpg" style="height: 53rem;"> ',
'htp.p(''<img '');    ',
'',
'if :GLOBAL_COD_IGS_COMBO = 30889971 then',
'  htp.p('' src="#APP_FILES#combo1.pdf"''); ',
'elsif  :GLOBAL_COD_IGS_COMBO = 30890005 then',
'  htp.p('' src="#APP_FILES#combo2.pdf"''); ',
'elsif  :GLOBAL_COD_IGS_COMBO = 30890076 then',
'  htp.p('' src="#APP_FILES#combo3.pdf"''); ',
'end if;',
'htp.p('' style="height: 53rem;"  />'');    -- type="application/pdf"',
'htp.p(''</div>''); ',
'',
'end;'))
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(261582556160445781)
,p_plug_name=>'IMG'
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--removeHeader:t-Region--noUI:t-Region--scrollBody:margin-left-md:margin-right-sm'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>30
,p_include_in_reg_disp_sel_yn=>'Y'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div id="adobe-dc-view"></div>',
'<script src="https://documentcloud.adobe.com/view-sdk/viewer.js"></script>',
'<script type="text/javascript">',
'  document.addEventListener("adobe_dc_view_sdk.ready", function(){',
'    var adobeDCView = new AdobeDC.View({clientId: "<YOUR_CLIENT_ID>", divId: "adobe-dc-view"});',
'    adobeDCView.previewFile({',
'      content:{location: {url: "https://z8u0zwbfqujqnz6-rmsdbdev01.adb.sa-saopaulo-1.oraclecloudapps.com/ords/r/rmsown/130/files/static/v202/combo2.pdf"}},',
'      metaData:{fileName: "Bodea Brochure.pdf"}',
'    }, { embedMode: "FULL_WINDOW", defaultViewMode: "FIT_PAGE", showAnnotationTools: true, showDownloadPDF: true });',
'  });',
'</script>'))
,p_plug_display_condition_type=>'NEVER'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_plug_comment=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<object data="mypdf.pdf" type="application/pdf" frameborder="0" width="100%" height="600px" style="padding: 20px;">',
'    <embed src="https://z8u0zwbfqujqnz6-rmsdbdev01.adb.sa-saopaulo-1.oraclecloudapps.com/ords/r/rmsown/130/files/static/v202/combo2.pdf" width="100%" height="600px"/> ',
'</object>'))
);
wwv_flow_imp.component_end;
end;
/
