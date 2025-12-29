prompt --application/pages/page_00067
begin
--   Manifest
--     PAGE: 00067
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
 p_id=>67
,p_name=>unistr('Buscar Farm\00E1cias e medicamentos')
,p_alias=>unistr('BUSCAR-FARM\00C1CIAS-E-MEDICAMENTOS')
,p_step_title=>unistr('Buscar Farm\00E1cias e medicamentos')
,p_allow_duplicate_submissions=>'N'
,p_warn_on_unsaved_changes=>'N'
,p_autocomplete_on_off=>'OFF'
,p_javascript_code=>wwv_flow_string.join(wwv_flow_t_varchar2(
'function BuscaCepN (cep){',
'fetch(''https://viacep.com.br/ws/''+cep+''/json/'').then(function(response) {',
'',
'    console.log(''===>  '', response);',
'  response.json().then(function(res) {',
'   ',
'//    apex.page.submit({',
'//                      set:{',
'//                           "P67_IBGE":             res.ibge,',
'//                           "P67_ESTADO":           res.uf,',
'//                           "P67_RETORNA_FARMACIA": ""',
'//                           }',
'//                      })',
'',
'    ',
'',
'  });',
'',
'  console.log(''===>  '', response);',
'',
'}).catch(function(err) {',
'  console.error(''Failed retrieving information'', err);',
'})',
'};'))
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'.t-Form-fieldContainer--floatingLabel .t-Form-inputContainer .apex-item-display-only {',
'    color: #202020;',
'    font-weight: 700;',
'    background-color: transparent;',
'    border-color: #dfdfdf;',
'    border-style: none;',
'}',
'',
'.t-Card{',
'    max-width: 500px;',
'    width: auto;',
'    display: block;',
'}',
'.t-Cards--basic .t-Card-titleWrap {',
'    max-width: 500px;',
'    width: auto;',
'}',
'.t-Cards--basic.t-Card-title {',
'    max-width: 500px;',
'    width: auto;',
'}',
'.t-Cards--basic.t-Card-body {',
'    max-width: 500px;',
'    width: auto;',
'}',
'',
'.olMapViewport{',
'    border-radius: 8px;',
'}',
'.t-Cards--float .t-Cards-item{',
'    max-width: 500px;',
'    width: auto;',
'    display: block;',
'}',
'.t-Card, .t-Cards, .t-Cards-item {',
'     display: block;',
'',
'}',
'.t-Card-wrap {',
'    border-radius: 8px;',
'}',
'.t-button-card {',
'    display: -webkit-inline-box;',
'    margin-left: auto;',
'    float: right;',
'}',
'.olControlNoSelect{',
'    visibility: hidden;',
'}',
''))
,p_step_template=>wwv_flow_imp.id(403879592100264662)
,p_page_template_options=>'#DEFAULT#'
,p_page_comment=>wwv_flow_string.join(wwv_flow_t_varchar2(
'/*Esconde o Scroll da pagina*/',
'::-webkit-scrollbar {',
'    width: 0px;',
'}',
'',
'.a-IRR *, .a-IRR-sortWidget * {',
'    color: #333333;',
'}',
'',
'.a-IRR {',
'    border-radius: 8px;',
'    border-color: rgba(0, 0, 0, 0.1);',
'    background-color: #ffffff;',
'}',
'',
'#RegionFarmacias_heading{',
'    color: #ce1d1d;',
'    font-size: 22px;',
'    font-weight: 600;',
'    margin-bottom: -15px;',
'    margin-left: 5px;',
'}',
'',
'#RegionFiltros_heading{',
'    color: #ce1d1d;',
'    font-size: 22px;',
'    font-weight: 600;',
'    margin-bottom: -15px;',
'    margin-left: 5px;',
'}',
'',
'.t-Form--large .t-Form-fieldContainer--floatingLabel .apex-item-select, .t-Form--large .t-Form-fieldContainer--floatingLabel .apex-item-text, .t-Form-fieldContainer--floatingLabel.t-Form-fieldContainer--large .apex-item-select, .t-Form-fieldContainer'
||'--floatingLabel.t-Form-fieldContainer--large .apex-item-text {',
'    font-size: 14px;',
'    background-color: #f2f2f2;',
'    border-radius: 8px;',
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
,p_page_component_map=>'18'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(311966033122491613)
,p_plug_name=>unistr('Bot\00F5es')
,p_region_template_options=>'#DEFAULT#:t-Region--removeHeader js-removeLandmark:t-Region--noBorder:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>20
,p_include_in_reg_disp_sel_yn=>'Y'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(597062189800153424)
,p_plug_name=>unistr('Busca de farm\00E1cias')
,p_region_name=>'RegionFiltros'
,p_parent_plug_id=>wwv_flow_imp.id(311966033122491613)
,p_icon_css_classes=>'fa-search'
,p_region_template_options=>'#DEFAULT#:t-Region--textContent:t-Region--scrollBody:margin-top-lg'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>10
,p_plug_display_point=>'SUB_REGIONS'
,p_plug_display_condition_type=>'FUNCTION_BODY'
,p_plug_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'IF :P67_TIPO_DE_BUSCA = 1 THEN',
' RETURN TRUE;',
'END IF;'))
,p_plug_display_when_cond2=>'PLSQL'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(354770405430613727)
,p_plug_name=>unistr('Farm\00E1cias Encontradas')
,p_parent_plug_id=>wwv_flow_imp.id(597062189800153424)
,p_region_template_options=>'#DEFAULT#:t-Region--textContent:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>10
,p_plug_display_point=>'SUB_REGIONS'
,p_plug_display_condition_type=>'FUNCTION_BODY'
,p_plug_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'IF :P67_TIPO_DE_BUSCA = 1 AND :P67_ESTADO IS NOT NULL AND :P67_RETORNA_FARMACIA = 1',
'THEN',
'  RETURN TRUE;',
'END IF;'))
,p_plug_display_when_cond2=>'PLSQL'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(354768036375613703)
,p_plug_name=>'Mapa'
,p_parent_plug_id=>wwv_flow_imp.id(354770405430613727)
,p_region_template_options=>'#DEFAULT#:t-Region--removeHeader js-removeLandmark:t-Region--noBorder:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>30
,p_plug_new_grid_row=>false
,p_plug_display_point=>'SUB_REGIONS'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT TO_NUMBER(:P_LONGITUDE_BUSCA)  AS MAP_LONGITUDE',
'     ,  TO_NUMBER(:P_LATITUDE_BUSCA)   AS MAP_LATITUDE',
'     , 13              AS MAP_ZOOM',
'     , TO_NUMBER(EPHA.LONGITUDE) AS MARKER_LONGITUDE',
'     , TO_NUMBER(EPHA.LATITUDE)  AS MARKER_LATITUDE',
'     , EPHA.LOJA      AS MARKER_LABEL',
'     , ''''             AS MARKER_URL',
'     , 18             AS MARKER_WIDTH',
'     , 25             AS MARKER_HEIGHT',
'     , APEX_PAGE.GET_URL (P_APPLICATION => :APP_ID',
'                         ,P_PAGE        => 68',
'                         ,P_ITEMS       => ''P68_REDE,P68_NOME,P68_CNPJ,P68_TELEFONE,P68_ENDERECO,P68_CIDADE,P68_BAIRRO,P68_LATITUDE,P68_LONGITUDE''',
'                          ,P_VALUES      =>  REDE || '','' || LOJA || '','' || CNPJ || '','' || TELEFONE || '','' || REPLACE(ENDERECO, '','', ''*'') || '','' || CIDADE || ''-'' || :P67_ESTADO || '','' || BAIRRO',
'                                             || '','' || REPLACE(EPHA.LATITUDE,'','', ''.'') || '','' || REPLACE(EPHA.LONGITUDE,'','', ''.'')) MARKER_LINK  ',
'  FROM TABLE (PKG_INTEGRACOES_EPHARMA.FNC_BUSCA_REDE_FARMACIA(P_CIDADE => :P67_CIDADE',
'                                                             ,P_UF => :P67_ESTADO',
'                                                             ,P_BAIRRO => :P67_BAIRRO )) EPHA',
' UNION',
'SELECT TO_NUMBER(:P_LONGITUDE_BUSCA),',
'       TO_NUMBER(:P_LATITUDE_BUSCA),',
'       13,',
'       TO_NUMBER(:P_LONGITUDE_BUSCA) AS MARKER_LONGITUDE,',
'       TO_NUMBER(:P_LATITUDE_BUSCA)  AS MARKER_LATITUDE,',
unistr('       ''Voc\00EA''       AS MARKER_LABEL,'),
'       ''data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAEAAAAA7CAYAAADLjIzcAAAAAXNSR0IArs4c6QAAAARnQU1BAACxjwv8YQUAAAAJcEhZcwAADsMAAA7DAcdvqGQAAAAGYktHRAD/AP8A/6C9p5MAAAWBSURBVGhD5ZpdTBxVFMfvvbsFZpU1Cu4WWKitprZWEzVFEl98U1+MRo1focZqJLERW2Ni9Mn0zWhMTKwK'
||'mhpTsNrGmPjxYl98aPpAtT5oJRSIsQuk7kKpQHcX2Z05/s/uHT5kYT/YWWDnFzLMOTO7M/8/5557ZxcpioCE8I4YW+/CXpuUYjfikCCq5WNSyhnkxwTJAYR9oUTkV1wkyccKAe+pLvrq7/QIz/2WEPcool0kZJOQwidxMbx/DGeNIu4nKc7iyj8ejUX6DwuB0/MnbwNwQxKi9+LiHbj6wxB6oz60OkST2H4nSXzy6Wy0L9cNDlzbUG9YZo'
||'cS8gWEOzLZ/CCiCxDUPVeT/OzmK1emdHpVchrAwkeNQBvOfBu79+l0sZxRlvVG4+z4GVwYb71AWIQM5Zt7zRLydRxLV1PRpE2Xh6cSdV23i/45nc3KqgYMihv8Nb4t72D3RZyoMtm1AdWWJPrcMFKv1k9OTnMubGxtRboHVXVr+qQSgUo951Ge9qarl3g4ZmVFA0ar6ndaHvUtbmqXTpUUGDFkKfmI1xKtJKxu3Eq1PlRaSExDZDt60fc6'
||'s4SsBoz5Gu62yDyFjlanUw5BCTS26lJV10rA7KSQtL8lFv1Cp+ZZZsDFa4J7lEWnIf56naoIMBySaKyPhuKRH3QqzRIDRmsb68hM/Yz0dp2qKDB5TivTbA3NTQzq1ELpvYV9y0x1Vap4BmsWP3lVL4aEV6cWDHjeCDwkhXxchxWMbA0bgZd1kBkC58VtVdf5Lv+B3Vs4rniIxr0Jub1BRGLpCvDXTDyGX+4Qz2AVmzKog3cVxoMUSh5IH3'
||'AXvNQWcqimsblamX85PRdvREwl96hqlXrAjeIZmbIeVHhKu1fHrkMq0YbFkbhDx65DktytsEZs0bELoSZFFbbmLwgpa7n5eTKR++AlAAyghI5dhySaUVj/R3TsRsa4CQ7pwHWQFAO8FD6nYxdCfUop+klHrkNKeUrFY/7T+rN7V4HKH2yORX9TO8Xwv1gNHtd5N3GUN+mHoKTHPAJHUrzvClDxvppkF++mDdgxc/kCkss+Mq5YpHzX/lJm'
||'/jHYktabGBj/6LByIfF7JB55T0cLBtwUn7hEJF7CUMBPZQJhV0mJZ/Yu+rZ63gCmeTZyAon3dVhRcI/D4+/+lljkvE6lWfbNEE70jvoCPTj0lE5teqDJIqID2xLRbp2aZ0kFMHAklYj7n8OLvtGpTQ10mNgcyiaeWVYBNnjhFlTCsU1eCSh76gwloukpLxvLKsAGziQj8eizcOJLndps5BTPrFgBNumeYASP4cyndWrDw2VPZHVuS4x/rF'
||'MrktMAZjOZwOIVSfzl/84pnllxCCyGG+NwIrLhhwPEWxD/Sr7imbwqwAYX8KASejZiJWTEC4iPfKhTeZFXBdjALRMX2GcJ+kqnNgQsHpuCxTMFGcCwCX/Go/tw2RM6ta5kxMvOliLEMwUNgcXgwt4RX6BXCvmkTpWdjHgL4sc/0qmCKbgCbLgxRlEJJOikTpWVzJhfm3im6AqwwY3wirEXb/WETpUDzPPiYLFlv5iiK8AGDianMj2hLJUA'
||'w0smnllzBdjgGbPKj6dI9ATHKoHFY1My8UzJDGCcNMEJ8UxJDWC4J+jZoWQmsHgscg4WM8/nouQGMKU0wUnxzJqbYDa4MWKKbF/rFGmXvVPiGUcqwAYCvGH0BFXchyrc7Q9hzB/RsSM4agADEwp+gMJreG3PDc9R8YzjBjAZE7BYkrkroZziGUd6wP+By+ZwAoslWv0BqtzimbJUgM0vmB2CmUpYNjush3imrAYwbELAFziOKXL+X/O1eG'
||'54H+hUZcP/nh/2Bb8e8QUJv82wEezUh9wDm4CnyJPrK16I/wDqfSNO/pMm0wAAAABJRU5ErkJggg=='' AS MARKER_URL,',
'       25           AS MARKER_WIDTH,',
'       25           AS MARKER_HEIGHT,',
'       ''''           AS MARKER_LINK',
'  FROM DUAL;'))
,p_plug_source_type=>'PLUGIN_APEX.ORACLE.OSM.MAPS'
,p_plug_display_condition_type=>'FUNCTION_BODY'
,p_plug_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'IF :P67_TIPO_DE_BUSCA = 1 AND :P67_ESTADO IS NOT NULL',
'THEN',
'  RETURN TRUE;',
'END IF;'))
,p_plug_display_when_cond2=>'PLSQL'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'attribute_01', wwv_flow_string.join(wwv_flow_t_varchar2(
    '{',
    '  "refresh": 0,',
    '  "height": "600px",',
    '  "map": {',
    '    "longitude": 0,',
    '    "latitude": 0,',
    '    "zoom": 1',
    '  },',
    '  "marker": {',
    '    "height": 54,',
    '    "width": 38,',
    '    "labels": false,',
    '    "url": "data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAACIAAAAwCAYAAAB0WahSAAAACXBIWXMAAAxOAAAMTgF/d4wjAAAAIGNIUk0AAHolAACAgwAA+f8AAIDpAAB1MAAA6mAAADqYAAAXb5JfxUYAAAM7SURBVHjavNhbqBVVHMfxz5kKguqhe6BEpdRDlD2chwzKjBORXV+iQirIpEBBktCoyKLC6KKBaAXVqV6L'
||'bhhJ0c2XElROnm5gaNTJsqsVSGV6enANbHazZtbMnjm/p73XWvs/373W//9f//8MnTpnpRo6BldjGGdgBo4Nc3uwE19iK17DD6mGD01cdxYewBXIImuOxHScH74/iXdwLz6uekCWsAPrsQ1XJazv18X4CO9jWlOQK/ETLjO4LsQEbqoLshSvN9iBKj2Ph1JB7sTjNYzvx7811t+Fh6uc9VpUhdE/eAkbMI5dmMSJwalHMB+Hl9hYjm+xNh'
||'8Y6gnf6SH0jigx8HQ4tr0VsIeFKFtese4cfNJ/NI+WQPyNObgtAQL2hSM+G7+UrHus30fOw3UlEMPY2MA5xzErRF+RRnB5L8iiijD+dIBI+S4kwpiW5CDHhWRVpLV4u4Ww3YT7S3ZlZhaSTZFvHMCqFnPIavwamZuXgxRpPXa0CPJ7SJJFmp1hZmTyXe1rQ2T8tAwnRya3dAAyHhk/IXfW2Fa2rT/CldCvo7LglE1KhCbKMFQwPpnh+8iP'
||'TuoA5PjIH/wtwzcxT+4AZDgy/mMW6swiXdQByKWR8a+zknrygpZ35fRQeBdpLAvpN6Z7WgS5u2Tuw/xoxmKpF7e3AHEzbozMTWBr7sGvlhhZhRsGgJiHZyuy7f4c5M0KYy9iRQOIxQm2X+lNWltC71Gm+0JdkhJN54YgWFOxbjve6i+eX8Dcih+eGS7DiXCcX4TqazK0nnlkzEjcsdGi4hm+qmFkUP0VnrWr6D5ZZ+r0XA5RBPIUdk8BxI'
||'HeCr4IZG9RF9aBnui/WrLIorEOIfYUdZOxmmNFhyAr8XMqyBt4uQOIz/BI3SpsWWgd29QdTV7U7ExooutotKSKr6xLV+ODFiB2V93iKQXygpAFB9EtVV1BCsgO3DoAxLrQNRoUJC8DRhtGyaLUPiNVC4LhOppfp+FJ1SSuiXRqRVoovJZqG0SoP65PWLcGz9QxfMjRp4zUPffPw67EKrX3EmFb6W8fDA78v0appHfpBISDr7N7k90+B1+X'
||'/znVIHAJNofPc8OxNdJ/AwDIqqQwfa2B0gAAAABJRU5ErkJggg=="',
    '    }',
    '}',
    '')),
  'attribute_02', 'osm')).to_clob
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(406794563789687372)
,p_name=>'Cards'
,p_region_name=>'RegionRedeCredenciada'
,p_parent_plug_id=>wwv_flow_imp.id(354770405430613727)
,p_template=>wwv_flow_imp.id(401075721993715737)
,p_display_sequence=>20
,p_region_template_options=>'#DEFAULT#:i-h640:t-Region--removeHeader js-removeLandmark:t-Region--noBorder:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-Cards--displaySubtitle:t-Cards--basic:t-Cards--float:t-Cards--iconsRounded:t-Cards--animRaiseCard'
,p_grid_column_span=>3
,p_display_point=>'SUB_REGIONS'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ',
'    NVL(INITCAP(LOJA), REDE) CARD_TITLE,',
'    ''<spam class="fa fa-building" aria-hidden="true"></spam>'' || '' '' || FNC_MASK_CNPJ_CPF(CNPJ) CARD_SUBTITLE,',
unistr('    ''<b>Endere\00E7o:</b> '' || INITCAP(ENDERECO) || ''<br>'' ||'),
'    ''<b>Bairro:</b> '' || INITCAP(BAIRRO) || ''<br>'' ||',
'    ''<b>Cidade:</b> '' || INITCAP(CIDADE) || ''-'' || :P67_ESTADO || ''<br>'' CARD_TEXT,',
'    '''' CARD_MODIFIERS,',
'    APEX_PAGE.GET_URL (',
'        P_APPLICATION => :APP_ID,',
'        P_PAGE        => 68,',
'        P_ITEMS       => ''P68_REDE,P68_NOME,P68_CNPJ,P68_TELEFONE,P68_ENDERECO,P68_CIDADE,P68_BAIRRO,P68_LATITUDE,P68_LONGITUDE'',',
'        P_VALUES      => REDE || '','' || LOJA || '','' || CNPJ || '','' || TELEFONE || '','' || ',
'                         REPLACE(ENDERECO, '','', ''*'') || '','' || CIDADE || ''-'' || :P67_ESTADO || '','' || BAIRRO || '','' || ',
'                         REPLACE(LATITUDE, '','', ''.'') || '','' || REPLACE(LONGITUDE, '','', ''.'')',
'    ) CARD_LINK,',
'    '''' CARD_COLOR,',
'    '''' CARD_ICON,',
'    '''' CARD_INITIALS,',
'    '''' CARD_SUBTEXT',
'',
'    ',
'    , PKG_GEOLOCALIZACAO.FNC_DISTANCIA(',
'        PLATITUDE_ORIGEM   => TO_NUMBER(:P_LATITUDE_BUSCA),',
'        PLONGITUDE_ORIGEM  => TO_NUMBER(:P_LONGITUDE_BUSCA),',
'        PLATITUDE_DESTINO  => TO_NUMBER(LATITUDE),',
'        PLONGITUDE_DESTINO => TO_NUMBER(LONGITUDE)',
'    ) DISTANCIA',
'',
'FROM TABLE (',
'    PKG_INTEGRACOES_EPHARMA.FNC_BUSCA_REDE_FARMACIA(',
'        P_CIDADE => :P67_CIDADE,',
'        P_UF     => :P67_ESTADO,',
'        P_BAIRRO => :P67_BAIRRO',
'    )',
')',
' ORDER BY ',
'    CASE ',
'        WHEN LATITUDE IS NULL OR LONGITUDE IS NULL THEN 1 ELSE 0',
'    END,',
'    DISTANCIA ASC;',
'',
''))
,p_header=>'<div style="overflow: auto; height: 600px; overflow-x: hidden;" >'
,p_footer=>'</div>'
,p_ajax_enabled=>'Y'
,p_lazy_loading=>false
,p_query_row_template=>wwv_flow_imp.id(401091584415715749)
,p_query_num_rows=>1000
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_break_cols=>'1'
,p_query_num_rows_type=>'ROWS_X_TO_Y'
,p_pagination_display_position=>'BOTTOM_RIGHT'
,p_break_type_flag=>'DEFAULT_BREAK_FORMATTING'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
,p_comment=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div style="overflow: auto; height: 600px; overflow-x: hidden;" >',
'</div>'))
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(139074677725673238)
,p_query_column_id=>1
,p_column_alias=>'CARD_TITLE'
,p_column_display_sequence=>10
,p_column_heading=>'Card Title'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(139074255888673237)
,p_query_column_id=>2
,p_column_alias=>'CARD_SUBTITLE'
,p_column_display_sequence=>20
,p_column_heading=>'Card Subtitle'
,p_column_format=>'PCT_GRAPH:::'
,p_display_as=>'WITHOUT_MODIFICATION'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(139073906645673237)
,p_query_column_id=>3
,p_column_alias=>'CARD_TEXT'
,p_column_display_sequence=>30
,p_column_heading=>'Card Text'
,p_column_format=>'PCT_GRAPH:::'
,p_display_as=>'WITHOUT_MODIFICATION'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(139073511750673237)
,p_query_column_id=>4
,p_column_alias=>'CARD_MODIFIERS'
,p_column_display_sequence=>50
,p_column_heading=>'Card Modifiers'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(139073052205673236)
,p_query_column_id=>5
,p_column_alias=>'CARD_LINK'
,p_column_display_sequence=>60
,p_column_heading=>'Card Link'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(139072708975673236)
,p_query_column_id=>6
,p_column_alias=>'CARD_COLOR'
,p_column_display_sequence=>70
,p_column_heading=>'Card Color'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(139072272415673236)
,p_query_column_id=>7
,p_column_alias=>'CARD_ICON'
,p_column_display_sequence=>80
,p_column_heading=>'Card Icon'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(139071849515673235)
,p_query_column_id=>8
,p_column_alias=>'CARD_INITIALS'
,p_column_display_sequence=>90
,p_column_heading=>'Card Initials'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(139071498156673235)
,p_query_column_id=>9
,p_column_alias=>'CARD_SUBTEXT'
,p_column_display_sequence=>40
,p_column_heading=>'Card Subtext'
,p_column_format=>'PCT_GRAPH:::'
,p_display_as=>'WITHOUT_MODIFICATION'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(244435005142293813)
,p_query_column_id=>10
,p_column_alias=>'DISTANCIA'
,p_column_display_sequence=>100
,p_column_heading=>'Distancia'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(650182809361953341)
,p_plug_name=>'Busca de medicamentos'
,p_region_name=>'RegionFiltros'
,p_parent_plug_id=>wwv_flow_imp.id(311966033122491613)
,p_region_template_options=>'#DEFAULT#:t-Region--textContent:t-Region--scrollBody:margin-top-lg'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>20
,p_plug_display_point=>'SUB_REGIONS'
,p_plug_display_condition_type=>'FUNCTION_BODY'
,p_plug_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'IF :P67_TIPO_DE_BUSCA = 2 THEN',
' RETURN TRUE;',
'END IF;'))
,p_plug_display_when_cond2=>'PLSQL'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(650457107871793651)
,p_plug_name=>'Medicamentos encontrados'
,p_region_name=>'RegionMedicamentos'
,p_parent_plug_id=>wwv_flow_imp.id(650182809361953341)
,p_region_template_options=>'#DEFAULT#:t-Region--removeHeader js-removeLandmark:t-Region--textContent:t-Region--scrollBody:margin-top-md'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>30
,p_plug_display_point=>'SUB_REGIONS'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT PRINCIPIO_ATIVO ',
'  ,    APRESENTACAO MEDICAMENTO',
'  ,    DESCONTO',
'  ,    TIPO',
'  ,    LABORATORIO',
'  FROM TABLE (PKG_INTEGRACOES_EPHARMA.FNC_BUSCA_MEDICAMENTOS(P_FILTRO => :P67_NOME_MEDICAMENTO))'))
,p_plug_source_type=>'NATIVE_IR'
,p_plug_display_condition_type=>'FUNCTION_BODY'
,p_plug_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'IF :P67_TIPO_DE_BUSCA = 2 AND :P67_NOME_MEDICAMENTO IS NOT NULL',
'THEN',
'  RETURN TRUE;',
'END IF;'))
,p_plug_display_when_cond2=>'PLSQL'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header=>'Consulta de Medicamentos'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(650457182469793651)
,p_name=>'teste'
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>unistr('N\00E3o encontramos medicamentos com esse filtro informado.')
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_show_search_bar=>'N'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'N'
,p_enable_mail_download=>'N'
,p_owner=>'CONSULTOR.RHANIEL'
,p_internal_uid=>531324749266751468
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(139066699003673229)
,p_db_column_name=>'PRINCIPIO_ATIVO'
,p_display_order=>10
,p_column_identifier=>'I'
,p_column_label=>'Principio Ativo'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(139065921619673228)
,p_db_column_name=>'TIPO'
,p_display_order=>20
,p_column_identifier=>'C'
,p_column_label=>'Tipo'
,p_allow_sorting=>'N'
,p_allow_filtering=>'N'
,p_allow_highlighting=>'N'
,p_allow_ctrl_breaks=>'N'
,p_allow_aggregations=>'N'
,p_allow_computations=>'N'
,p_allow_charting=>'N'
,p_allow_group_by=>'N'
,p_allow_pivot=>'N'
,p_allow_hide=>'N'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(139066319980673229)
,p_db_column_name=>'LABORATORIO'
,p_display_order=>30
,p_column_identifier=>'F'
,p_column_label=>unistr('Laborat\00F3rio')
,p_allow_sorting=>'N'
,p_allow_filtering=>'N'
,p_allow_highlighting=>'N'
,p_allow_ctrl_breaks=>'N'
,p_allow_aggregations=>'N'
,p_allow_computations=>'N'
,p_allow_charting=>'N'
,p_allow_group_by=>'N'
,p_allow_pivot=>'N'
,p_allow_hide=>'N'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(139067110073673229)
,p_db_column_name=>'MEDICAMENTO'
,p_display_order=>40
,p_column_identifier=>'J'
,p_column_label=>'Medicamento'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(139067467668673229)
,p_db_column_name=>'DESCONTO'
,p_display_order=>50
,p_column_identifier=>'K'
,p_column_label=>'Desconto'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(650462476084794132)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'531290'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'PRINCIPIO_ATIVO:MEDICAMENTO:DESCONTO:TIPO:LABORATORIO:'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(406916692263885254)
,p_plug_name=>'Descontos em medicamentos'
,p_region_template_options=>'#DEFAULT#:t-Region--stacked:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>10
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(139063246908673224)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(311966033122491613)
,p_button_name=>'farmacia'
,p_button_action=>'DEFINED_BY_DA'
,p_button_template_options=>'#DEFAULT#:t-Button--large:t-Button--iconRight:t-Button--stretch:t-Button--gapTop:t-Button--gapBottom'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>unistr('Buscar por farm\00E1cias')
,p_warn_on_unsaved_changes=>null
,p_button_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
' SELECT id',
'   FROM RMS_CLIENTE_BENEFICIARIO',
'  WHERE ID                    = :GLOBAL_ID_CLIENTE_BENEFICIARIO',
'    AND STATUS_PESSOA_EPHARMA = 1',
'    AND :GLOBAL_STA_EPHARMA   = 1;'))
,p_button_condition_type=>'EXISTS'
,p_icon_css_classes=>'fa-hospital-o'
,p_grid_new_row=>'Y'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(139062921176673223)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(311966033122491613)
,p_button_name=>'medicamento'
,p_button_action=>'DEFINED_BY_DA'
,p_button_template_options=>'#DEFAULT#:t-Button--large:t-Button--iconRight:t-Button--stretch:t-Button--gapTop:t-Button--gapBottom'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'Buscar por medicamentos'
,p_warn_on_unsaved_changes=>null
,p_button_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
' SELECT id',
'   FROM RMS_CLIENTE_BENEFICIARIO',
'  WHERE ID                    = :GLOBAL_ID_CLIENTE_BENEFICIARIO',
'    AND STATUS_PESSOA_EPHARMA = 1',
'    AND :GLOBAL_STA_EPHARMA   = 1;'))
,p_button_condition_type=>'EXISTS'
,p_icon_css_classes=>'fa-medkit'
,p_grid_new_row=>'N'
,p_grid_new_column=>'Y'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(139063993770673226)
,p_button_sequence=>50
,p_button_plug_id=>wwv_flow_imp.id(650182809361953341)
,p_button_name=>'BTN_LIMPAR_PESQUISA_MEDICAMENTOS'
,p_button_static_id=>'btnLimparPesquisa'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--large:t-Button--simple:t-Button--stretch:t-Button--gapTop:t-Button--gapBottom'
,p_button_template_id=>wwv_flow_imp.id(401137767114715783)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Limpar pesquisa'
,p_button_alignment=>'RIGHT'
,p_icon_css_classes=>'fa-trash-o'
,p_grid_new_row=>'N'
,p_grid_new_column=>'Y'
,p_grid_column_span=>2
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(139068918509673231)
,p_button_sequence=>50
,p_button_plug_id=>wwv_flow_imp.id(597062189800153424)
,p_button_name=>'BTN_LIMPAR_PESQUISA_FARMACIA'
,p_button_static_id=>'btnLimparPesquisa'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--large:t-Button--simple:t-Button--stretch:t-Button--gapTop:t-Button--gapBottom'
,p_button_template_id=>wwv_flow_imp.id(401137767114715783)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Limpar pesquisa'
,p_button_alignment=>'RIGHT'
,p_icon_css_classes=>'fa-search'
,p_grid_new_row=>'Y'
,p_grid_column_span=>2
,p_grid_column=>9
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(139064399112673226)
,p_button_sequence=>60
,p_button_plug_id=>wwv_flow_imp.id(650182809361953341)
,p_button_name=>'BTN_PESQUISAR_MEDICAMENTOS'
,p_button_action=>'DEFINED_BY_DA'
,p_button_template_options=>'#DEFAULT#:t-Button--large:t-Button--stretch:t-Button--gapTop:t-Button--gapBottom'
,p_button_template_id=>wwv_flow_imp.id(401137767114715783)
,p_button_image_alt=>'Pesquisar'
,p_button_alignment=>'RIGHT'
,p_warn_on_unsaved_changes=>null
,p_icon_css_classes=>'fa-search'
,p_grid_new_row=>'N'
,p_grid_new_column=>'Y'
,p_grid_column_span=>2
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(139068463877673231)
,p_button_sequence=>60
,p_button_plug_id=>wwv_flow_imp.id(597062189800153424)
,p_button_name=>'BTN_PESQUISAR_FARMACIA'
,p_button_action=>'DEFINED_BY_DA'
,p_button_template_options=>'#DEFAULT#:t-Button--large:t-Button--stretch:t-Button--gapTop:t-Button--gapBottom'
,p_button_template_id=>wwv_flow_imp.id(401137767114715783)
,p_button_image_alt=>'Pesquisar'
,p_button_alignment=>'RIGHT'
,p_warn_on_unsaved_changes=>null
,p_icon_css_classes=>'fa-search'
,p_grid_new_row=>'N'
,p_grid_new_column=>'Y'
,p_grid_column_span=>2
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(139075715946673239)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(406916692263885254)
,p_button_name=>'ATIVAR_BENEFICIO'
,p_button_static_id=>'btnVoltarHome'
,p_button_action=>'REDIRECT_URL'
,p_button_template_options=>'#DEFAULT#:t-Button--mobileHideLabel:t-Button--large:t-Button--iconRight:t-Button--gapRight:t-Button--gapTop'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_is_hot=>'Y'
,p_button_image_alt=>unistr('VISUALIZAR FARM\00C1CIAS E MEDICAMENTOS')
,p_button_position=>'BOTTOM'
,p_button_alignment=>'RIGHT'
,p_button_redirect_url=>unistr('javascript:saveButtonMessage(''ATIVAR_BENEFICIO'',''Deseja realmente ativar o Benef\00EDcio?'');')
,p_button_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
' V_VALIDA NUMBER;',
'BEGIN',
' ',
' SELECT COUNT(1)',
'   INTO V_VALIDA',
'   FROM RMS_CLIENTE_BENEFICIARIO',
'  WHERE ID                    = :GLOBAL_ID_CLIENTE_BENEFICIARIO',
'    AND (STATUS_PESSOA_EPHARMA = 0 or STATUS_PESSOA_EPHARMA IS NULL)',
'    AND :GLOBAL_STA_EPHARMA   = 1;',
'',
'    IF V_VALIDA = 1 THEN',
'     RETURN TRUE;',
'    END IF;',
'',
'END;'))
,p_button_condition2=>'PLSQL'
,p_button_condition_type=>'FUNCTION_BODY'
,p_icon_css_classes=>'fa-check-circle'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(139076120846673240)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(406916692263885254)
,p_button_name=>'BTN_VOLTAR_HOME'
,p_button_static_id=>'btnVoltarHome'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--mobileHideLabel:t-Button--simple:t-Button--iconLeft:t-Button--hoverIconPush:t-Button--gapTop'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'Voltar'
,p_button_position=>'BOTTOM'
,p_button_alignment=>'LEFT'
,p_button_redirect_url=>'f?p=&APP_ID.:6:&SESSION.::&DEBUG.:6::'
,p_icon_css_classes=>'fa-arrow-left'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(139092706282673254)
,p_branch_name=>'BTN_PESQUISAR_FARMACIA'
,p_branch_action=>'f?p=&APP_ID.:67:&SESSION.::&DEBUG.:67:P67_ESTADO,P67_CIDADE,P67_BAIRRO,P67_TIPO_DE_BUSCA,P67_RETORNA_FARMACIA,P67_CEP:&P67_ESTADO.,&P67_CIDADE.,&P67_BAIRRO.,&P67_TIPO_DE_BUSCA.,1,&P67_CEP.&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>10
,p_branch_condition_type=>'REQUEST_IN_CONDITION'
,p_branch_condition=>'REFRESH_FARMACIA'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(139092304899673254)
,p_branch_name=>'BTN_PESQUISAR_MEDICAMENTOS'
,p_branch_action=>'f?p=&APP_ID.:67:&SESSION.::&DEBUG.:67:P67_NOME_MEDICAMENTO,P67_TIPO_DE_BUSCA:&P67_NOME_MEDICAMENTO.,&P67_TIPO_DE_BUSCA.&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>20
,p_branch_condition_type=>'REQUEST_IN_CONDITION'
,p_branch_condition=>'REFRESH_MEDICAMENTOS'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(139091901654673254)
,p_branch_name=>'BTN_SUBMIT'
,p_branch_action=>'f?p=&APP_ID.:67:&SESSION.::&DEBUG.:67:P67_TIPO_DE_BUSCA:&P67_TIPO_DE_BUSCA.&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>30
,p_branch_condition_type=>'REQUEST_IN_CONDITION'
,p_branch_condition=>'SUBMIT'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(134341109528884417)
,p_branch_name=>'BTN_LIMPAR'
,p_branch_action=>'f?p=&APP_ID.:67:&SESSION.::&DEBUG.:67:P67_TIPO_DE_BUSCA:&P67_TIPO_DE_BUSCA.&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>40
,p_branch_condition_type=>'REQUEST_IN_CONDITION'
,p_branch_condition=>'BTN_LIMPAR_PESQUISA_FARMACIA, BTN_LIMPAR_PESQUISA_MEDICAMENTOS'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(139064788036673226)
,p_name=>'P67_RETORNA'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(650182809361953341)
,p_use_cache_before_default=>'NO'
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(139065196163673227)
,p_name=>'P67_NOME_MEDICAMENTO'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(650182809361953341)
,p_prompt=>unistr('Buscar pelo medicamento ou princ\00EDpio ativo')
,p_placeholder=>'Ex: PARACETAMOL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_colspan=>6
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_icon_css_classes=>'fa-search'
,p_item_template_options=>'#DEFAULT#'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'Y',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_item_comment=>unistr('por Laborat\00F3rio , Princ\00EDpio Ativo ou')
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(139069256400673231)
,p_name=>'P67_CEP'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(597062189800153424)
,p_prompt=>'CEP'
,p_placeholder=>'Digite Aqui'
,p_display_as=>'PLUGIN_APEX MASK PLUGIN'
,p_cSize=>30
,p_cMaxlength=>9
,p_cHeight=>1
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'attribute_01', '00000-000',
  'attribute_02', 'N',
  'attribute_03', 'N',
  'attribute_04', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(139069731885673232)
,p_name=>'P67_ESTADO'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(597062189800153424)
,p_prompt=>'Estado'
,p_placeholder=>'- Selecione o Estado -'
,p_display_as=>'NATIVE_POPUP_LOV'
,p_named_lov=>'LOV_ESTADO'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT DISTINCT NOME_UF,',
'       SIGLA_UF',
'  FROM RMS_IBGE_UF',
'ORDER BY SIGLA_UF'))
,p_lov_display_null=>'YES'
,p_lov_null_text=>'- Selecione o Estado -'
,p_cSize=>30
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_icon_css_classes=>'fa-search'
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'case_sensitive', 'N',
  'display_as', 'POPUP',
  'fetch_on_search', 'Y',
  'initial_fetch', 'FIRST_ROWSET',
  'manual_entry', 'N',
  'match_type', 'CONTAINS',
  'min_chars', '0')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(139070081768673232)
,p_name=>'P67_CIDADE'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(597062189800153424)
,p_use_cache_before_default=>'NO'
,p_item_default=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT NOME_CIDADE RETURN',
'  FROM RMS_IBGE_UF',
' WHERE IBGE_CIDADE = :P67_IBGE'))
,p_item_default_type=>'SQL_QUERY'
,p_prompt=>'Cidade'
,p_placeholder=>'- Selecione a Cidade -'
,p_display_as=>'NATIVE_POPUP_LOV'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT NOME_CIDADE DISPLAY',
',      NOME_CIDADE RETURN',
'  FROM RMS_IBGE_UF       ',
' WHERE SIGLA_UF = :P67_ESTADO'))
,p_lov_display_null=>'YES'
,p_lov_null_text=>'- Selecione a Cidade - '
,p_lov_cascade_parent_items=>'P67_ESTADO'
,p_ajax_optimize_refresh=>'Y'
,p_cSize=>30
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_icon_css_classes=>'fa-search'
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'case_sensitive', 'N',
  'display_as', 'POPUP',
  'fetch_on_search', 'Y',
  'initial_fetch', 'FIRST_ROWSET',
  'manual_entry', 'N',
  'match_type', 'CONTAINS',
  'min_chars', '0')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(139070530560673232)
,p_name=>'P67_BAIRRO'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(597062189800153424)
,p_use_cache_before_default=>'NO'
,p_prompt=>'Bairro'
,p_placeholder=>'- Selecione o Bairro -'
,p_display_as=>'NATIVE_POPUP_LOV'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT NOME AS DISPLAY',
',      NOME AS RETURN',
'  FROM TABLE (PKG_INTEGRACOES_EPHARMA.FNC_BUSCA_BAIRROS (P_UF => :P67_ESTADO',
'                                                        ,P_CIDADE => :P67_CIDADE))'))
,p_lov_display_null=>'YES'
,p_lov_null_text=>'- Selecione o Bairro - '
,p_lov_cascade_parent_items=>'P67_ESTADO,P67_CIDADE'
,p_ajax_optimize_refresh=>'Y'
,p_cSize=>30
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_icon_css_classes=>'fa-search'
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'case_sensitive', 'N',
  'display_as', 'POPUP',
  'fetch_on_search', 'Y',
  'initial_fetch', 'FIRST_ROWSET',
  'manual_entry', 'N',
  'match_type', 'CONTAINS',
  'min_chars', '0')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(139076493001673240)
,p_name=>'P67_DSP_MSG'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(406916692263885254)
,p_source=>unistr('Para obter os descontos de at\00E9 80% em medicamentos, \00E9 necess\00E1rio apresentar a carteirinha digital na farm\00E1cia credenciada e solicitar o desconto pelo autorizador ePharma.')
,p_source_type=>'STATIC'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_tag_attributes=>'style="font-size:14px;"'
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_template_options=>'#DEFAULT#'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
,p_item_comment=>wwv_flow_string.join(wwv_flow_t_varchar2(
'Mensagem antiga',
unistr('Informamos que para obter o desconto em medicamentos, \00E9 necess\00E1rio apresentar a carteirinha digital ou o CPF nas farm\00E1cias credenciadas.'),
'',
'',
'Condicional anterior:',
'DECLARE',
' V_VALIDA NUMBER;',
'BEGIN',
' ',
' SELECT COUNT(1)',
'   INTO V_VALIDA',
'   FROM RMS_CLIENTE_BENEFICIARIO',
'  WHERE ID                    = :GLOBAL_ID_CLIENTE_BENEFICIARIO',
'    AND STATUS_PESSOA_EPHARMA = 1',
'    AND :GLOBAL_STA_EPHARMA   = 1;',
'',
'    IF V_VALIDA = 1 THEN',
'     RETURN TRUE;',
'    END IF;',
'',
'END;'))
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(139076873627673240)
,p_name=>'P67_DSP_MSG_ATIVACAO_BENEFICIO'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(406916692263885254)
,p_source=>unistr('Clique no bot\00E3o a seguir para visualizar nossa rede de farm\00E1cias credenciadas e a lista de medicamentos com descontos.')
,p_source_type=>'STATIC'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_tag_attributes=>'style="font-size:14px;"'
,p_display_when=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
' V_VALIDA NUMBER;',
'BEGIN',
' ',
' SELECT COUNT(1)',
'   INTO V_VALIDA',
'   FROM RMS_CLIENTE_BENEFICIARIO',
'  WHERE ID                    = :GLOBAL_ID_CLIENTE_BENEFICIARIO',
'    AND (STATUS_PESSOA_EPHARMA = 0 or STATUS_PESSOA_EPHARMA IS NULL)',
'    AND :GLOBAL_STA_EPHARMA   = 1;',
'',
'    IF V_VALIDA = 1 THEN',
'     RETURN TRUE;',
'    END IF;',
'',
'END;'))
,p_display_when2=>'PLSQL'
,p_display_when_type=>'FUNCTION_BODY'
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_template_options=>'#DEFAULT#'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
,p_item_comment=>wwv_flow_string.join(wwv_flow_t_varchar2(
'Mensagem antiga',
unistr('Informamos que para obter o desconto em medicamentos, \00E9 necess\00E1rio apresentar a carteirinha digital ou o CPF nas farm\00E1cias credenciadas.'),
'',
unistr('Para obter o desconto de at\00E9 80% em medicamentos, \00E9 necess\00E1rio apresentar a carteirinha digital ou o CPF e informar que o desconto ser\00E1 aplicado pela autorizadora e-Pharma.'),
''))
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(139077251805673241)
,p_name=>'P67_TIPO_DE_BUSCA'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(406916692263885254)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(139077648297673241)
,p_name=>'P67_RETORNA_FARMACIA'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(406916692263885254)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(139078127958673241)
,p_name=>'P67_IBGE'
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(406916692263885254)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(163160859064985188)
,p_name=>'P67_MSG_API'
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_imp.id(406916692263885254)
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(139078960278673243)
,p_validation_name=>'VLD_ESTADO'
,p_validation_sequence=>10
,p_validation=>'P67_ESTADO'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>'Favor preencher o Estado.'
,p_always_execute=>'Y'
,p_validation_condition=>'REFRESH_FARMACIA'
,p_validation_condition_type=>'REQUEST_EQUALS_CONDITION'
,p_associated_item=>wwv_flow_imp.id(139069731885673232)
,p_error_display_location=>'INLINE_WITH_FIELD'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(139079349412673243)
,p_validation_name=>'VLD_CIDADE'
,p_validation_sequence=>20
,p_validation=>'P67_CIDADE'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>'Favor preencher a Cidade.'
,p_always_execute=>'Y'
,p_validation_condition=>'REFRESH_FARMACIA'
,p_validation_condition_type=>'REQUEST_EQUALS_CONDITION'
,p_associated_item=>wwv_flow_imp.id(139070081768673232)
,p_error_display_location=>'INLINE_WITH_FIELD'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(139078572124673243)
,p_validation_name=>'VLD_NOME_MEDICAMENTO'
,p_validation_sequence=>30
,p_validation=>'P67_NOME_MEDICAMENTO'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>'Favor preencher o Campo.'
,p_always_execute=>'Y'
,p_validation_condition=>'REFRESH_MEDICAMENTOS'
,p_validation_condition_type=>'REQUEST_EQUALS_CONDITION'
,p_associated_item=>wwv_flow_imp.id(139065196163673227)
,p_error_display_location=>'INLINE_WITH_FIELD'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(139081385396673246)
,p_name=>'AD_PESQUISAR_FARMACIA'
,p_event_sequence=>20
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_imp.id(139068463877673231)
,p_bind_type=>'live'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'click'
,p_display_when_type=>'VAL_OF_ITEM_IN_COND_EQ_COND2'
,p_display_when_cond=>'P67_TIPO_DE_BUSCA'
,p_display_when_cond2=>'1'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(139081921410673246)
,p_event_id=>wwv_flow_imp.id(139081385396673246)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_SUBMIT_PAGE'
,p_attribute_01=>'REFRESH_FARMACIA'
,p_attribute_02=>'Y'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(139080459323673244)
,p_name=>'AD_PESQUISAR_MEDICAMENTO'
,p_event_sequence=>50
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_imp.id(139064399112673226)
,p_bind_type=>'live'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'click'
,p_display_when_type=>'VAL_OF_ITEM_IN_COND_EQ_COND2'
,p_display_when_cond=>'P67_TIPO_DE_BUSCA'
,p_display_when_cond2=>'2'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(139080943324673245)
,p_event_id=>wwv_flow_imp.id(139080459323673244)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_SUBMIT_PAGE'
,p_attribute_01=>'REFRESH_MEDICAMENTOS'
,p_attribute_02=>'Y'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(139082331707673246)
,p_name=>'AD_FARMACIA'
,p_event_sequence=>60
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_imp.id(139063246908673224)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'click'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(139082782938673246)
,p_event_id=>wwv_flow_imp.id(139082331707673246)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_SET_VALUE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P67_TIPO_DE_BUSCA'
,p_attribute_01=>'STATIC_ASSIGNMENT'
,p_attribute_02=>'1'
,p_attribute_09=>'N'
,p_wait_for_result=>'Y'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(139083284532673247)
,p_event_id=>wwv_flow_imp.id(139082331707673246)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_SET_VALUE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P67_NOME_MEDICAMENTO'
,p_attribute_01=>'STATIC_ASSIGNMENT'
,p_attribute_09=>'N'
,p_wait_for_result=>'Y'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(139083767841673247)
,p_event_id=>wwv_flow_imp.id(139082331707673246)
,p_event_result=>'TRUE'
,p_action_sequence=>30
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_SUBMIT_PAGE'
,p_attribute_02=>'Y'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(139089880498673252)
,p_name=>'AD_MEDICAMENTO'
,p_event_sequence=>70
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_imp.id(139062921176673223)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'click'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(139090399559673253)
,p_event_id=>wwv_flow_imp.id(139089880498673252)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_SET_VALUE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P67_TIPO_DE_BUSCA'
,p_attribute_01=>'STATIC_ASSIGNMENT'
,p_attribute_02=>'2'
,p_attribute_09=>'N'
,p_wait_for_result=>'Y'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(139090879098673253)
,p_event_id=>wwv_flow_imp.id(139089880498673252)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_SUBMIT_PAGE'
,p_attribute_02=>'Y'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(139091431790673254)
,p_event_id=>wwv_flow_imp.id(139089880498673252)
,p_event_result=>'TRUE'
,p_action_sequence=>30
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_SET_FOCUS'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P67_NOME_MEDICAMENTO'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(139087441421673250)
,p_name=>unistr('AD_ACAO_BOT\00D5ES_1')
,p_event_sequence=>80
,p_condition_element=>'P67_TIPO_DE_BUSCA'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'1'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'ready'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(139088021707673251)
,p_event_id=>wwv_flow_imp.id(139087441421673250)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_REMOVE_CLASS'
,p_affected_elements_type=>'BUTTON'
,p_affected_button_id=>wwv_flow_imp.id(139063246908673224)
,p_attribute_01=>'t-Button--simple'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(139088520792673251)
,p_event_id=>wwv_flow_imp.id(139087441421673250)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_REMOVE_CLASS'
,p_affected_elements_type=>'BUTTON'
,p_affected_button_id=>wwv_flow_imp.id(139062921176673223)
,p_attribute_01=>'t-Button--default'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(139088966412673252)
,p_event_id=>wwv_flow_imp.id(139087441421673250)
,p_event_result=>'TRUE'
,p_action_sequence=>30
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_ADD_CLASS'
,p_affected_elements_type=>'BUTTON'
,p_affected_button_id=>wwv_flow_imp.id(139063246908673224)
,p_attribute_01=>'t-Button--default'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(139089436442673252)
,p_event_id=>wwv_flow_imp.id(139087441421673250)
,p_event_result=>'TRUE'
,p_action_sequence=>40
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_ADD_CLASS'
,p_affected_elements_type=>'BUTTON'
,p_affected_button_id=>wwv_flow_imp.id(139062921176673223)
,p_attribute_01=>'t-Button--simple'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(139085038205673248)
,p_name=>unistr('AD_ACAO_BOT\00D5ES_2')
,p_event_sequence=>90
,p_condition_element=>'P67_TIPO_DE_BUSCA'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'2'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'ready'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(139085620733673248)
,p_event_id=>wwv_flow_imp.id(139085038205673248)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_ADD_CLASS'
,p_affected_elements_type=>'BUTTON'
,p_affected_button_id=>wwv_flow_imp.id(139062921176673223)
,p_attribute_01=>'t-Button--default'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(139086103713673249)
,p_event_id=>wwv_flow_imp.id(139085038205673248)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_REMOVE_CLASS'
,p_affected_elements_type=>'BUTTON'
,p_affected_button_id=>wwv_flow_imp.id(139062921176673223)
,p_attribute_01=>'t-Button--simple'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(139086604567673249)
,p_event_id=>wwv_flow_imp.id(139085038205673248)
,p_event_result=>'TRUE'
,p_action_sequence=>30
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_REMOVE_CLASS'
,p_affected_elements_type=>'BUTTON'
,p_affected_button_id=>wwv_flow_imp.id(139063246908673224)
,p_attribute_01=>'t-Button--default'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(139087034132673250)
,p_event_id=>wwv_flow_imp.id(139085038205673248)
,p_event_result=>'TRUE'
,p_action_sequence=>40
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_ADD_CLASS'
,p_affected_elements_type=>'BUTTON'
,p_affected_button_id=>wwv_flow_imp.id(139063246908673224)
,p_attribute_01=>'t-Button--simple'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(139084214919673247)
,p_name=>'BuscaCEP'
,p_event_sequence=>100
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P67_CEP'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(139084643366673248)
,p_event_id=>wwv_flow_imp.id(139084214919673247)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attribute_01=>'BuscaCepN(apex.item("P67_CEP").getValue());'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(139080056217673244)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'PRC_LOCALIZACAO_USUARIO'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'V_ENDERECO  VARCHAR2(500);',
'V_LATITUDE  NUMBER;',
'V_LONGITUDE NUMBER;',
'--',
'V_CONSULTA  VARCHAR2(1000);',
'',
'BEGIN',
'',
'  IF :P67_CEP IS NULL THEN',
'   V_CONSULTA := replace((''city+'' || :P67_CIDADE || '','' || :P67_ESTADO), '' '', ''+'');',
'  ELSE',
'   V_CONSULTA := :P67_CEP;',
'  END IF;',
'',
'   PKG_GEOLOCALIZACAO.PRC_BUSCA_CEP_GEO(PLOCALIZACAO => V_CONSULTA,',
'                                        PLATITUDE    => V_LATITUDE ,',
'                                        PLONGITUDE   => V_LONGITUDE,',
'                                        PENDERECO    => V_ENDERECO);',
'',
'   APEX_UTIL.SET_SESSION_STATE(''P_LATITUDE_BUSCA'',  V_LATITUDE);',
'   APEX_UTIL.SET_SESSION_STATE(''P_LONGITUDE_BUSCA'', V_LONGITUDE);',
'   APEX_UTIL.SET_SESSION_STATE(''P_ENDERECO'',        V_ENDERECO);',
'',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when=>'REFRESH_FARMACIA'
,p_process_when_type=>'REQUEST_EQUALS_CONDITION'
,p_internal_uid=>19947623014631061
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(139079653619673243)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'PRC_ADESAO_EPHARMA'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'',
' V_RETORNO NUMBER;',
'',
'BEGIN',
'',
' PKG_INTEGRACOES_EPHARMA.PRC_ADESAO_EPHARMA(P_ID_CLIENTE_BENEFICIARIO => :GLOBAL_ID_CLIENTE_BENEFICIARIO,',
'                                            P_ID_CLIENTE              => :GLOBAL_ID_CLIENTE,',
'                                            PO_RETORNO                => V_RETORNO,',
'                                            PO_MENSAGEM               => :P67_MSG_API);',
'',
' IF V_RETORNO = 0 THEN',
unistr('    apex_error.add_error(p_message => ''Ativa\00E7\00E3o n\00E3o realizada. <p> Entre em contato na Central de atendimentos <b>''||:GLOBAL_TELEFONE_CENTRAL||''</b>'', p_display_location => apex_error.c_inline_in_notification );'),
' END IF;',
'',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_process_error_message=>'&P67_MSG_RETORNO.'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when=>'ATIVAR_BENEFICIO'
,p_process_when_type=>'REQUEST_IN_CONDITION'
,p_process_success_message=>'&P67_MSG_API.'
,p_internal_uid=>19947220416631060
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(260397438883352201)
,p_process_sequence=>10
,p_process_point=>'BEFORE_FOOTER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'New'
,p_process_sql_clob=>'raise_Application_error(-20001, ''===> '' || :P_LATITUDE_BUSCA || '' - '' || :P_LONGITUDE_BUSCA);'
,p_process_clob_language=>'PLSQL'
,p_process_when_type=>'NEVER'
,p_internal_uid=>141265005680310018
);
wwv_flow_imp.component_end;
end;
/
