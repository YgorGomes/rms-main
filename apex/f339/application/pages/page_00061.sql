prompt --application/pages/page_00061
begin
--   Manifest
--     PAGE: 00061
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
 p_id=>61
,p_name=>'BACKUP_PAG50'
,p_alias=>'BACKUP-PAG50'
,p_step_title=>'BACKUP_PAG50'
,p_autocomplete_on_off=>'OFF'
,p_javascript_code=>wwv_flow_string.join(wwv_flow_t_varchar2(
'function BuscaCepN (cep){',
'fetch(''https://viacep.com.br/ws/''+cep+''/json/'').then(function(response) {',
'  response.json().then(function(res) {',
'   apex.page.submit({set:{"P50_IBGE": res.ibge, "P50_ESTADO": res.uf}})',
'  });',
'}).catch(function(err) {',
'  console.error(''Failed retrieving information'', err);',
'})',
'};',
'function checkMobile() { ',
' if( navigator.userAgent.match(/Android/i)',
' || navigator.userAgent.match(/webOS/i)',
' || navigator.userAgent.match(/iPhone/i)',
' || navigator.userAgent.match(/iPad/i)',
' || navigator.userAgent.match(/iPod/i)',
' || navigator.userAgent.match(/BlackBerry/i)',
' || navigator.userAgent.match(/Windows Phone/i)',
' ){',
'    apex.item("P50_MOBILE").setValue(1);',
'  }',
' else {',
'     apex.item("P50_MOBILE").setValue(0);',
'  }',
'};',
'function fncSemRetorno(){',
'    ',
'    var qtdRetorno = apex.item("P50_RETORNO_QUERY").getValue();',
'    ',
'    if (qtdRetorno == 0) {        ',
'    ',
'    Swal.fire({',
'      title: ''Por favor, entre em contato com a nossa Central de Atendimento. <br>'',',
'      icon: ''warning'',',
'      html: ''<strong><h3>Ligue agora!</h3></strong>'' +',
'            ''<h2>&P0_TELEFONE_CENTRAL.</h2> </strong>'',',
'      showCloseButton: true,',
'      showCancelButton: false,',
'      focusConfirm: false,',
'      confirmButtonText: ''WhatsApp'',',
'      confirmButtonColor: ''#3BAA2C''',
'      }).then((result) => { ',
'     ',
'       if (result.value) { ',
'                           window.open("https://wa.me/5511983500126");',
'                           apex.page.submit({set:{"P50_IBGE": null,',
'                                                                                                          "P50_ESTADO": null,',
'                                                                                                          "P50_CEP": null,',
'                                                                                                          "P50_RETORNO_QUERY": null,',
'                                                                                                          "P50_CIDADE": null,',
'                                                                                                          "P50_ESPECIALIDADE": null }})',
'                         } else if (Swal.DismissReason.close === result.dismiss) {',
'                                                                                   apex.page.submit({set:{"P50_IBGE": null,',
'                                                                                                          "P50_ESTADO": null,',
'                                                                                                          "P50_CEP": null,',
'                                                                                                          "P50_RETORNO_QUERY": null,',
'                                                                                                          "P50_CIDADE": null,',
'                                                                                                          "P50_ESPECIALIDADE": null }})',
'                                                                                 }',
'                         ',
'                         })',
'   }',
'};',
'function openModal(pidPestador, pidEspecialidade, pidPrestadorEspecialidade){',
'var url = "f?p=139:52:" + $v("pInstance") + ":::9:P52_ID_PRESTADOR,P52_ID_ESPECIALIDADE,P52_ID_PRESTADOR_ESPECIALIDADE:" + pidPestador +"," + pidEspecialidade + "," + pidPrestadorEspecialidade;',
'apex.server.process("PRC_PREPARE_URL", {',
'x01: url',
'  }, {',
'  success: function(pData) {',
'   if (pData.success === true) {',
'     apex.navigation.redirect(pData.url);',
'   } else {',
'     console.log("FALSE");',
'    }',
' },',
'error: function(request, status, error) {',
'console.log(url);',
'  }',
'})',
'};',
'',
'function openWhats (pTexto){',
'  var vurl = "https://wa.me/5511983500126?text=" + encodeURI(pTexto);',
'   apex.navigation.openInNewWindow(vurl);',
'  /*console.log(vurl);*/',
'};',
'',
'function openModal1(pidPestador, pidEspecialidade, pidPrestadorEspecialidade){',
'var url = "f?p=139:9:" + $v("pInstance") + ":::9:P9_ID_PRESTADOR,P9_ID_ESPECIALIDADE,P9_ID_PRESTADOR_ESPECIALIDADE:" + pidPestador +"," + pidEspecialidade + "," + pidPrestadorEspecialidade;',
'apex.server.process("PRC_PREPARE_URL", {',
'x01: url',
'  }, {',
'  success: function(pData) {',
'   if (pData.success === true) {',
'     apex.navigation.redirect(pData.url);',
'     console.log(url);',
'   } else {',
'     console.log("FALSE");',
'    }',
' },',
'error: function(request, status, error) {',
'console.log(url);',
'  }',
'})',
'};',
'',
'function fncGeoLocation(){',
' if(navigator.geolocation && apex.item("P50_MOBILE").getValue() == "1" && apex.item("P50_TIPOBUSCA").getValue() == "G") {',
'    navigator.geolocation.getCurrentPosition(function(position){ // callback de sucesso',
unistr('        //esconde os bot\00F5es de pesquisa e preenche as variaveis'),
'		apex.item("P50_ESTADO").hide();',
'		apex.item("P50_CIDADE").hide();',
'		apex.item("P50_CEP").hide();',
'		apex.item("P50_LATITUDE").setValue(position.coords.latitude);',
'		apex.item("P50_LONGITUDE").setValue(position.coords.longitude);',
'		//log ',
'		console.log(position.coords.latitude);',
'	    console.log(position.coords.longitude);',
'    }, ',
'    function(error){ // callback de erro',
unistr('       alert(''Seu navegador est\00E1 bloqueando o acesso da localiza\00E7\00E3o, verifique as permiss\00F5es de acesso a localiza\00E7\00E3o nas configura\00E7\00F5es do navegador e tente novamente!'');'),
unistr('       console.log(''Erro ao obter localiza\00E7\00E3o.'', error);'),
'    });',
'} else {',
unistr('    console.log(''Navegador n\00E3o suporta Geolocaliza\00E7\00E3o!'');'),
'};',
'};',
'',
'function fncTipoBusca(){',
'	if (apex.item("P50_TIPOBUSCA").getValue() == ""){',
'	Swal.fire({',
unistr('    title: "Deseja usar sua localiza\00E7\00E3o atual para realizar a busca?",'),
'    icon: ''question'',',
'    confirmButtonColor: ''#CE1D1D'',',
'    cancelButtonColor: ''#9E9E9E'',',
'	confirmButtonText: ''Sim'',',
'    showCancelButton: true,        ',
unistr('    cancelButtonText: ''N\00E3o'','),
'	reverseButtons: true,',
'    cancelButtonAriaLabel: ''Thumbs down''}).then((result) => { if (result.value) {   ',
'                                                                                    apex.submit({set:{"P50_TIPOBUSCA": "G"}});',
'                                                                                }else{',
'                                                                                    apex.submit({set:{"P50_TIPOBUSCA": "L"}}); ',
'                                                                                     }',
'                                                            }',
'                                                    );',
'    };                                                    ',
'};'))
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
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
'.t-Card-title{',
'    color: #850707;',
'}',
'.t-Card-subtitle{',
'    color: #9E9E9E;',
'}',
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
'/*Esconde o Scroll da pagina*/',
'::-webkit-scrollbar {',
'    width: 0px;',
'}',
'',
unistr('/*CARDS - cor do texto dentro do bot\00E3o*/'),
'.t-Form-fieldContainer--radioButtonGroup .apex-item-group--rc input + label, .apex-button-group input + label, .t-Button:not(.t-Button--simple), .ui-button, .a-Button, .a-Button.a-Button--popupLOV, .a-IG-button.a-IG-button--controls {',
'    color: #ffffff;',
'}'))
,p_step_template=>wwv_flow_imp.id(403879592100264662)
,p_page_template_options=>'#DEFAULT#'
,p_page_component_map=>'03'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(280299783453032537)
,p_plug_name=>'&P61_TITULOPAGINA.'
,p_region_template_options=>'#DEFAULT#:t-Region--stacked:t-Region--scrollBody:margin-left-md:margin-right-md'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>30
,p_include_in_reg_disp_sel_yn=>'Y'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(280296936215032509)
,p_plug_name=>'mapa'
,p_parent_plug_id=>wwv_flow_imp.id(280299783453032537)
,p_region_template_options=>'#DEFAULT#:t-Region--removeHeader:t-Region--noBorder:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>20
,p_plug_new_grid_row=>false
,p_plug_display_point=>'SUB_REGIONS'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select t.long_cli AS MAP_LONGITUDE,',
'       t.lat_cli AS MAP_LATITUDE,',
'       9 AS MAP_ZOOM,',
'       t.longitude marker_longitude,',
'       t.latitude marker_latitude,',
'       t.nome marker_label,',
'       '''' marker_url,',
'       18 MARKER_WIDTH,',
'       25 MARKER_HEIGHT,',
'       APEX_PAGE.GET_URL (P_APPLICATION => :APP_ID',
'                         ,P_PAGE        => 52',
'                         ,P_ITEMS       => ''P52_ID_PRESTADOR,P52_ID_ESPECIALIDADE,P52_ID_PRESTADOR_ESPECIALIDADE''',
'                         ,P_VALUES      => t.id_prestador || '','' || t.id_especialidade || '','' || t.id_prestador_especialidade ) marker_link',
'       ',
'  from (select l.id id_prestador,',
'               e.id_especialidade,',
'               e.id id_prestador_especialidade,',
'               l.longitude,',
'               l.latitude,',
'               l.nome_fantasia nome,',
'               co.latitude lat_cli,',
'               co.longitude long_cli,',
'               ''https://www.google.com/maps/dir/'' || co.logradouro || ''/'' ||',
'               lower(replace((l.logradouro || '','' || l.numero || '','' ||',
'                             l.cidade || '','' || l.uf),',
'                             '' '',',
'                             ''+'' )) link,',
'               pkg_geolocalizacao.fnc_distancia(platitude_origem   => to_number(co.latitude),',
'                                                plongitude_origem  => co.longitude,',
'                                                platitude_destino  => l.latitude,',
'                                                plongitude_destino => l.longitude) distancia',
'          from RMS_PRESTADOR               l,',
'               rms_prestador_especialidade e,',
'               rms_temp_busca_cordenadas       co',
'         where l.id = e.id_prestador',
'           and l.latitude is not null',
'           and l.status = ''A''',
'           and co.login_usuario = :GLOBAL_APP_USER',
'           and e.id_especialidade = :P61_ESPECIALIDADE) t',
' where t.distancia <= 50',
'union',
'SELECT co.longitude,',
'       co.latitude,',
'       9,',
'       co.longitude AS MARKER_LONGITUDE,',
'       co.latitude AS MARKER_LATITUDE,',
unistr('       ''Voc\00EA'' AS MARKER_LABEL,'),
'       ''data:image/png;base64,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'' AS MARKER_URL,',
'       25 AS MARKER_WIDTH,',
'       25 AS MARKER_HEIGHT,',
'       '''' AS MARKER_LINK',
'  FROM rms_temp_busca_cordenadas co',
'where  co.login_usuario = :GLOBAL_APP_USER',
''))
,p_plug_source_type=>'PLUGIN_APEX.ORACLE.OSM.MAPS'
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
 p_id=>wwv_flow_imp.id(280301119800032551)
,p_name=>'cards'
,p_region_name=>'RegionRedeCredenciada'
,p_parent_plug_id=>wwv_flow_imp.id(280299783453032537)
,p_template=>wwv_flow_imp.id(401048254937715723)
,p_display_sequence=>10
,p_include_in_reg_disp_sel_yn=>'Y'
,p_region_template_options=>'#DEFAULT#:t-Form--xlarge'
,p_component_template_options=>'#DEFAULT#:t-Cards--displaySubtitle:t-Cards--basic:t-Cards--float:t-Cards--iconsRounded:t-Cards--animRaiseCard'
,p_grid_column_span=>3
,p_display_point=>'SUB_REGIONS'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select initcap(t.nome_fantasia) card_title       ',
'     , ''<spam class="fa fa-map-marker" aria-hidden="true"></spam>'' || '' ''||  initcap(t.cidade) || '' - '' || upper(t.uf) || '' - '' || trunc(t.distancia) || ''Km'' card_subtitle',
'     , ''<b>Especialidade</b>: '' ||  initcap(t.especialidade) || ''<br>'' ||',
'       initcap(t.logradouro || '', '' || t.numero || '' - '' || t.bairro) card_text',
unistr('     ,  ''<img onClick="openWhats(''||'''''''' || (''Ol\00E1, meu nome \00E9 '' || :GLOBAL_NOME_USUARIO || ''. Gostaria de solicitar um agendamento de '' || t.ESPECIALIDADE || '' no credenciado(a): '' || NVL(t.NOME_FANTASIA,t.RAZAO_SOCIAL)) || '''''''' ||'')" src="https://i.')
||'imgur.com/ru51RKD.png" width="25px" height="25px" /> <div id="button-card" class="t-button-card"> <button onclick="openModal('' || t.id || '','' || t.id_especialidade || '','' || t.id_prestador_especialidade ||'')" class="t-Button" type="button"><span clas'
||'s="t-Button-label">Saiba Mais</span></button> </div>'' card_subtext',
'     , '''' card_modifiers',
'     , '''' card_link',
'     , '''' card_color',
'     , '''' card_icon',
'     , '''' card_initials ',
'  from (select l.*,',
'               e.id id_prestador_especialidade,',
'               e.id_especialidade,               ',
'               ee.nome especialidade,',
'               pkg_geolocalizacao.fnc_distancia(platitude_origem   => to_number(co.latitude),',
'                                                plongitude_origem  => co.longitude,',
'                                                platitude_destino  => l.latitude,',
'                                                plongitude_destino => l.longitude) distancia',
'          from RMS_PRESTADOR               l,',
'               rms_prestador_especialidade e,',
'               rms_especialidade           ee,',
'               rms_temp_busca_cordenadas       co',
'         where l.id = e.id_prestador',
'           and e.id_especialidade = ee.id',
'           and l.latitude is not null',
'           and l.status = ''A''',
'           and co.login_usuario = :GLOBAL_APP_USER',
'           and e.id_especialidade = :P61_ESPECIALIDADE) t',
' where t.distancia <= 100',
' order by t.distancia asc'))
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
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(228455619581237998)
,p_query_column_id=>1
,p_column_alias=>'CARD_TITLE'
,p_column_display_sequence=>10
,p_column_heading=>'Card Title'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(228455938394238000)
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
 p_id=>wwv_flow_imp.id(228456383706238001)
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
 p_id=>wwv_flow_imp.id(228456751265238001)
,p_query_column_id=>4
,p_column_alias=>'CARD_SUBTEXT'
,p_column_display_sequence=>40
,p_column_heading=>'Card Subtext'
,p_column_format=>'PCT_GRAPH:::'
,p_display_as=>'WITHOUT_MODIFICATION'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(228457217996238002)
,p_query_column_id=>5
,p_column_alias=>'CARD_MODIFIERS'
,p_column_display_sequence=>50
,p_column_heading=>'Card Modifiers'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(228457611111238005)
,p_query_column_id=>6
,p_column_alias=>'CARD_LINK'
,p_column_display_sequence=>60
,p_column_heading=>'Card Link'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(228457958843238005)
,p_query_column_id=>7
,p_column_alias=>'CARD_COLOR'
,p_column_display_sequence=>70
,p_column_heading=>'Card Color'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(228458347131238006)
,p_query_column_id=>8
,p_column_alias=>'CARD_ICON'
,p_column_display_sequence=>80
,p_column_heading=>'Card Icon'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(228458811101238006)
,p_query_column_id=>9
,p_column_alias=>'CARD_INITIALS'
,p_column_display_sequence=>90
,p_column_heading=>'Card Initials'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(285447463391298235)
,p_plug_name=>'Itens'
,p_region_template_options=>'#DEFAULT#:t-Region--removeHeader:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>20
,p_include_in_reg_disp_sel_yn=>'Y'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(228452915082237962)
,p_button_sequence=>70
,p_button_plug_id=>wwv_flow_imp.id(280299783453032537)
,p_button_name=>'novapesquisa'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--large:t-Button--danger:t-Button--simple:t-Button--stretch:t-Button--gapTop:t-Button--gapBottom'
,p_button_template_id=>wwv_flow_imp.id(401137767114715783)
,p_button_image_alt=>'Nova Pesquisa'
,p_button_alignment=>'RIGHT'
,p_icon_css_classes=>'fa-search'
,p_grid_new_row=>'Y'
,p_grid_column=>11
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(228453239322237967)
,p_button_sequence=>80
,p_button_plug_id=>wwv_flow_imp.id(280299783453032537)
,p_button_name=>'pesquisar'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--large:t-Button--danger:t-Button--stretch:t-Button--gapTop:t-Button--gapBottom'
,p_button_template_id=>wwv_flow_imp.id(401137767114715783)
,p_button_image_alt=>'Pesquisar'
,p_button_alignment=>'RIGHT'
,p_icon_css_classes=>'fa-search'
,p_grid_new_row=>'Y'
,p_grid_column=>11
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(228453717817237971)
,p_name=>'P61_CEP'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(280299783453032537)
,p_prompt=>'CEP'
,p_placeholder=>'Digite Aqui'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cMaxlength=>9
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'U'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(228454078840237976)
,p_name=>'P61_ESTADO'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(280299783453032537)
,p_prompt=>'Estado'
,p_placeholder=>'Clique Aqui'
,p_display_as=>'NATIVE_POPUP_LOV'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select distinct c.estado_extenso_ibge',
',      c.estado_ibge',
' from CRM_ESTADO_DISTRITO_IBGE c',
'order by 1'))
,p_lov_display_null=>'YES'
,p_cSize=>30
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_icon_css_classes=>'fa-search'
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'U'
,p_lov_display_extra=>'NO'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'case_sensitive', 'N',
  'display_as', 'DIALOG',
  'fetch_on_search', 'Y',
  'initial_fetch', 'FIRST_ROWSET',
  'manual_entry', 'N',
  'match_type', 'CONTAINS',
  'min_chars', '0')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(228454510944237977)
,p_name=>'P61_CIDADE'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(280299783453032537)
,p_item_default=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT c.ibge_cidade return',
'  FROM RMS_IBGE_UF c',
' WHERE c.ibge_cidade = :P61_IBGE',
'ORDER BY 1'))
,p_item_default_type=>'SQL_QUERY'
,p_prompt=>'Cidade'
,p_placeholder=>'Clique Aqui'
,p_display_as=>'NATIVE_POPUP_LOV'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT initcap(c.nome_cidade) display,',
'       c.ibge_cidade return',
'  FROM RMS_IBGE_UF c',
' WHERE SIGLA_UF = :P61_ESTADO',
'ORDER BY 1'))
,p_lov_display_null=>'YES'
,p_lov_cascade_parent_items=>'P61_ESTADO'
,p_ajax_optimize_refresh=>'Y'
,p_cSize=>30
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_icon_css_classes=>'fa-search'
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'U'
,p_lov_display_extra=>'NO'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'case_sensitive', 'N',
  'display_as', 'DIALOG',
  'fetch_on_search', 'Y',
  'initial_fetch', 'FIRST_ROWSET',
  'manual_entry', 'N',
  'match_type', 'CONTAINS',
  'min_chars', '0')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(228454857240237978)
,p_name=>'P61_ESPECIALIDADE'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(280299783453032537)
,p_prompt=>'Especialidade'
,p_placeholder=>'Clique Aqui'
,p_display_as=>'NATIVE_POPUP_LOV'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT DISTINCT initcap(ESPE.NOME) nome',
'     , ESPE.ID',
'  from RMS_PRESTADOR               PRES,',
'       RMS_PRESTADOR_SEGMENTO      PRSE,',
'       RMS_PRESTADOR_ESPECIALIDADE PRESP,',
'       RMS_ESPECIALIDADE           ESPE,',
'       RMS_ESPECIALIDADE_CATEGORIA ESCA',
' WHERE ESCA.ID = ESPE.ID_ESPECIALIDADE_CATEGORIA',
'   AND ESPE.ID = PRESP.ID_ESPECIALIDADE',
'   AND PRES.ID = PRESP.ID_PRESTADOR',
'   AND PRSE.ID = PRES.ID_PRESTADOR_SEGMENTO',
'   AND PRES.STATUS           = ''A''',
'   AND ESCA.TIPO_SOLICITACAO = :P61_TIPO',
'   AND PRESP.DATA_ENCERRAMENTO IS NULL',
'  AND ((:P61_ESTADO IS NOT NULL',
'  AND  PRES.UF = :P61_ESTADO)',
'      OR (:P61_ESTADO IS NULL))',
'      ',
'ORDER BY NOME'))
,p_lov_display_null=>'YES'
,p_lov_cascade_parent_items=>'P61_ESTADO,P61_CIDADE'
,p_ajax_optimize_refresh=>'Y'
,p_cSize=>30
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_icon_css_classes=>'fa-search'
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'U'
,p_lov_display_extra=>'NO'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'case_sensitive', 'N',
  'display_as', 'DIALOG',
  'fetch_on_search', 'Y',
  'initial_fetch', 'FIRST_ROWSET',
  'manual_entry', 'N',
  'match_type', 'CONTAINS',
  'min_chars', '0')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(228459750491238009)
,p_name=>'P61_IBGE'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(285447463391298235)
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'U'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(228460219073238014)
,p_name=>'P61_MOBILE'
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_imp.id(285447463391298235)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(228460620923238014)
,p_name=>'P61_RETORNO_QUERY'
,p_item_sequence=>90
,p_item_plug_id=>wwv_flow_imp.id(285447463391298235)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(228461023914238014)
,p_name=>'P61_TITULOPAGINA'
,p_item_sequence=>100
,p_item_plug_id=>wwv_flow_imp.id(285447463391298235)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(228461384377238015)
,p_name=>'P61_TIPO'
,p_item_sequence=>110
,p_item_plug_id=>wwv_flow_imp.id(285447463391298235)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(228461755338238015)
,p_name=>'P61_LATITUDE'
,p_item_sequence=>120
,p_item_plug_id=>wwv_flow_imp.id(285447463391298235)
,p_use_cache_before_default=>'NO'
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(228462149309238015)
,p_name=>'P61_LONGITUDE'
,p_item_sequence=>130
,p_item_plug_id=>wwv_flow_imp.id(285447463391298235)
,p_use_cache_before_default=>'NO'
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(228462605052238015)
,p_name=>'P61_TIPOBUSCA'
,p_item_sequence=>140
,p_item_plug_id=>wwv_flow_imp.id(285447463391298235)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(228470099368238063)
,p_name=>'AD_EscondeRegiaoItens'
,p_event_sequence=>1
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'ready'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(228470555799238064)
,p_event_id=>wwv_flow_imp.id(228470099368238063)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(285447463391298235)
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(228474226828238066)
,p_name=>'AD_CheckMobile'
,p_event_sequence=>2
,p_condition_element=>'P61_MOBILE'
,p_triggering_condition_type=>'NULL'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'ready'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(228474699593238066)
,p_event_id=>wwv_flow_imp.id(228474226828238066)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attribute_01=>'checkMobile();'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(228473270050238065)
,p_name=>'AD_TipoBusca'
,p_event_sequence=>3
,p_condition_element=>'P61_MOBILE'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'1'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'ready'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(228473798087238066)
,p_event_id=>wwv_flow_imp.id(228473270050238065)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attribute_01=>'fncTipoBusca();'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(228465376828238050)
,p_name=>'AD_GetGeoUser'
,p_event_sequence=>11
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'ready'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(228465833541238050)
,p_event_id=>wwv_flow_imp.id(228465376828238050)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attribute_01=>'fncGeoLocation();  '
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(228471927416238064)
,p_name=>'AD_HideMapMobile'
,p_event_sequence=>21
,p_condition_element=>'P61_MOBILE'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'1'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'ready'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(228472409631238065)
,p_event_id=>wwv_flow_imp.id(228471927416238064)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(280296936215032509)
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(228472838839238065)
,p_event_id=>wwv_flow_imp.id(228471927416238064)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(280296936215032509)
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(228464526275238043)
,p_name=>'BuscaCEP'
,p_event_sequence=>31
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P61_CEP'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(228465002860238047)
,p_event_id=>wwv_flow_imp.id(228464526275238043)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attribute_01=>'BuscaCepN(apex.item("P61_CEP").getValue());'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(228471014787238064)
,p_name=>'AD_EsconderMapa'
,p_event_sequence=>41
,p_condition_element=>'P61_ESPECIALIDADE'
,p_triggering_condition_type=>'NULL'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'ready'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(228471514088238064)
,p_event_id=>wwv_flow_imp.id(228471014787238064)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(280296936215032509)
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(228466243737238050)
,p_name=>'AD_ExibeModalPesquisa'
,p_event_sequence=>51
,p_condition_element=>'P61_RETORNO_QUERY'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'0'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'ready'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(228467231005238057)
,p_event_id=>wwv_flow_imp.id(228466243737238050)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attribute_01=>'fncSemRetorno();'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(228466806605238051)
,p_event_id=>wwv_flow_imp.id(228466243737238050)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(280296936215032509)
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(228467641476238058)
,p_name=>'AD_BotaoNovaPesquisa'
,p_event_sequence=>61
,p_triggering_condition_type=>'JAVASCRIPT_EXPRESSION'
,p_triggering_expression=>'apex.item("P61_RETORNO_QUERY").getValue() > 0 && apex.item("P61_MOBILE").getValue() == "1"'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'ready'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(228468181741238058)
,p_event_id=>wwv_flow_imp.id(228467641476238058)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P61_CEP,P61_ESTADO,P61_CIDADE,P61_ESPECIALIDADE'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(228469689995238063)
,p_event_id=>wwv_flow_imp.id(228467641476238058)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'BUTTON'
,p_affected_button_id=>wwv_flow_imp.id(228452915082237962)
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(228468629803238059)
,p_event_id=>wwv_flow_imp.id(228467641476238058)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'BUTTON'
,p_affected_button_id=>wwv_flow_imp.id(228453239322237967)
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(228469166286238063)
,p_event_id=>wwv_flow_imp.id(228467641476238058)
,p_event_result=>'TRUE'
,p_action_sequence=>30
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'BUTTON'
,p_affected_button_id=>wwv_flow_imp.id(228452915082237962)
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(228464050877238042)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'PRC_NOVAPESQUISA'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
':P61_RETORNO_QUERY := '''';',
':P61_TIPOBUSCA := '''';'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(228452915082237962)
,p_internal_uid=>109331617674195859
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(228462943551238041)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'PRC_BUSCACEP'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'declare',
'vconsulta varchar2(1000);',
'vlongitude number;',
'vlatitude  number;',
'vendereco  varchar2(1000);',
'--',
'begin',
'  --',
'    delete from rms_temp_busca_cordenadas c',
'    where c.login_usuario = :GLOBAL_APP_USER;',
'  --',
'  IF :P61_LONGITUDE IS NOT NULL and :P61_LATITUDE IS NOT NULL and :P61_ESTADO IS NULL',
'   THEN',
'    INSERT INTO RMS_TEMP_BUSCA_CORDENADAS (LOGIN_USUARIO, LATITUDE, LONGITUDE)',
'    VALUES (:GLOBAL_APP_USER, replace(:P61_LATITUDE, ''.'', '',''), replace(:P61_LONGITUDE, ''.'', '',''));',
'  ELSE',
'  --',
'   --:P61_MOBILE := '''';',
'    if :P61_CIDADE is null',
'     then',
unistr('       raise_application_error (-20002, ''Voc\00EA precisa selecionar uma cidade!'');'),
'    end if;',
'    --',
'    if :P61_ESPECIALIDADE is null',
'     then',
unistr('       raise_application_error (-20001, ''Voc\00EA precisa selecionar uma especialidade!'');'),
'    end if;',
'',
'  --',
'  if :P61_CEP is null',
'   then',
'     SELECT replace((''city+'' || c.nome_cidade || '','' || c.sigla_uf), '' '', ''+'') into vconsulta',
'       FROM RMS_IBGE_UF c',
'      WHERE c.ibge_cidade = :P61_CIDADE;',
'    else',
'      vconsulta := :P61_CEP;',
'   end if;   ',
'  --',
'   pkg_geolocalizacao.prc_busca_cep_geo(plocalizacao  => vconsulta',
'                                        ,platitude    => vlatitude',
'                                        ,plongitude   => vlongitude',
'                                        ,pendereco    => vendereco);',
'   ',
'   ',
'  ',
'',
'  insert into rms_temp_busca_cordenadas',
'  values (:GLOBAL_APP_USER, vlatitude, vlongitude, replace(vendereco, '' '', ''+''));',
'  --',
'  END IF;',
'  --',
'  :P61_RETORNO_QUERY := pkg_geolocalizacao.fnc_retorna_qtd_query_especialidade(:GLOBAL_APP_USER, :P61_ESPECIALIDADE);',
'end;',
''))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(228453239322237967)
,p_internal_uid=>109330510348195858
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(228463650702238042)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'PRC_CarregaDados'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'IF :P61_TIPO = 1',
' THEN',
'   :P61_TITULOPAGINA := ''Agendamento de consultas'';',
'ELSIF :P61_TIPO = 2',
' THEN',
'   :P61_TITULOPAGINA := ''Agendamento de Exames'';    ',
'ELSIF :P61_TIPO = 3',
' THEN',
'   :P61_TITULOPAGINA := ''Agendamento de Check-up'';       ',
'END IF;   '))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>109331217499195859
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(228463322048238042)
,p_process_sequence=>10
,p_process_point=>'ON_DEMAND'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'PRC_PREPARE_URL'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'declare',
'   result varchar2(1000);',
'begin',
'   result := apex_util.prepare_url(apex_application.g_x01);',
'   apex_json.open_object;',
'   apex_json.write(''success'', true);',
'   apex_json.write(''url'', result);',
'   apex_json.close_object;',
'exception',
' when others then',
'   apex_json.open_object;',
'   apex_json.write(''success'', false);',
'   apex_json.write(''message'', sqlerrm);',
'   apex_json.close_object;',
'end;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>109330888845195859
);
wwv_flow_imp.component_end;
end;
/
