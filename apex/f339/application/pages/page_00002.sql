prompt --application/pages/page_00002
begin
--   Manifest
--     PAGE: 00002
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
 p_id=>2
,p_name=>'RMS-PORTAL-BENE-RELATORIO REDE CREDENCIADA'
,p_alias=>'PNB-PORTAL-BENE-RELATORIO-REDE-CREDENCIADA'
,p_step_title=>'Rede Credenciada'
,p_warn_on_unsaved_changes=>'N'
,p_autocomplete_on_off=>'OFF'
,p_javascript_code=>wwv_flow_string.join(wwv_flow_t_varchar2(
'function removerAcentos(campo, valor) {',
'    ',
'  var string = valor;',
'  var mapaAcentosHex = {',
'                        a : /[\xE0-\xE6]/g,',
'                        A : /[\xC0-\xC6]/g,',
'                        e : /[\xE8-\xEB]/g,',
'                        E : /[\xC8-\xCB]/g,',
'                        i : /[\xEC-\xEF]/g,',
'                        I : /[\xCC-\xCF]/g,',
'                        o : /[\xF2-\xF6]/g,',
'                        O : /[\xD2-\xD6]/g,',
'                        u : /[\xF9-\xFC]/g,',
'                        U : /[\xD9-\xDC]/g,',
'                        c : /\xE7/g,',
'                        C : /\xC7/g,',
'                        n : /\xF1/g,',
'                        N : /\xD1/g,',
'                       };',
'',
'	for ( var letra in mapaAcentosHex ) {',
'		var expressaoRegular = mapaAcentosHex[letra];',
'		string = string.replace( expressaoRegular, letra );',
'	}',
'    ',
'	campo.value = string;',
'}',
'',
'',
'function fncSemRetorno(){',
'    ',
'    var qtdRetorno = document.getElementById("P2_RETORNO_QUERY").value;',
'    ',
'    if (qtdRetorno == 0) {        ',
'    ',
'    Swal.fire({',
'      title: ''Entre em contato com a nossa Central de Atendimento. <br><br>'',',
'      icon: ''warning'',',
'      html: ''<strong>'' +',
'            ''<strong><h3>Ligue agora!</h3></strong>'' +',
'            ''<h2>&P0_TELEFONE_CENTRAL.</h2> </strong>'',',
'      showCloseButton: true,',
'      showCancelButton: false,',
'      focusConfirm: false,',
'      confirmButtonText: ''WhatssApp'',',
'      confirmButtonColor: ''#3BAA2C''',
'      }).then((result) => { ',
'     ',
'       if (result.value) { ',
'                           window.open("http://wppredirect.tk/go/?p=5511983500126&m");',
'                         } else if (Swal.DismissReason.close === result.dismiss) {',
'                                                                                   apex.submit(''Limpar'');',
'                                                                                 }',
'                         ',
'                         })',
'   }',
'}',
''))
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
unistr('/*Bot\00E3o Pr\00F3xima P\00E1gina - Rodap\00E9*/'),
'.t-Button:not(.t-Button--link):not(.t-Button--header):active, .t-Button:not(.t-Button--link):not(.t-Button--header).is-active {',
'    box-shadow: 0 0 0 1px rgb(0 0 0 / 15%) inset, 0 2px 2px rgb(0 0 0 / 15%) inset !important;',
'    color: black!important;',
'}',
'',
'.t-Button--noUI:not(:hover):not(:focus):not(.is-active) {',
'    color: black!important;',
'}',
'',
'#P2_CIDADE_lov_btn{',
'    background-color: #f2f2f2;',
'    color: black;',
'    border-radius: 8px;',
'}',
'',
'.t-Form--large .t-Form-fieldContainer--floatingLabel .apex-item-select, .t-Form--large .t-Form-fieldContainer--floatingLabel .apex-item-text, .t-Form-fieldContainer--floatingLabel.t-Form-fieldContainer--large .apex-item-select, .t-Form-fieldContainer'
||'--floatingLabel.t-Form-fieldContainer--large .apex-item-text {',
'    font-size: 14px;',
'    background-color: #f2f2f2;',
'    border-radius: 8px;',
'}',
'',
'#RegionPesquisa {',
'    margin-left: -27px;',
'    margin-bottom: 0px;',
'}',
'',
'.col-5 {',
'    width: 40.9%;',
'    margin-bottom: 15px;',
'}',
'',
'.t-Button--gapLeft {',
'    margin-left: 0.2rem!important;',
'}',
'',
'',
'',
'/*Botao Pesquisa centralizado*/',
'.col-2 {',
'    width: 16.666666666666664%;',
'    text-align: center;',
'}',
'',
unistr('/*Alert quando n\00E3o retorna dados*/'),
'.swal2-styled.swal2-confirm {',
'    border: 0;',
'    border-radius: .25em;',
'    background: initial;',
'    background-color: #3085d6;',
'    color: #fff!important;',
'    font-size: 1.0625em;',
'    border-radius: 8px!important;',
'}',
'',
unistr('/*Bot\00E3o WhatsApp*/'),
'.regiaoIcones{',
'    background-color: transparent;',
'    margin-bottom: -30px;',
'}',
'',
unistr('/*Espa\00E7amento Nav e Region*/'),
'.t-Region-bodyWrap{',
'   margin-left: 10px;',
'}',
'',
unistr('/*Regi\00E3o Pai*/'),
'#RegionPai_heading{',
'    color: #333333;',
'    font-size: 22px;',
'    font-weight: 600;',
'}',
'',
'/*Campo Pesquisa*/',
'.t-Form--large .t-Form-fieldContainer--floatingLabel .apex-item-select, .t-Form--large .t-Form-fieldContainer--floatingLabel .apex-item-text, .t-Form-fieldContainer--floatingLabel.t-Form-fieldContainer--large .apex-item-select, .t-Form-fieldContainer'
||'--floatingLabel.t-Form-fieldContainer--large .apex-item-text {',
'    font-size: 14px;',
'    background-color: #f2f2f2;',
'    border-radius: 8px;',
'}',
'/*Campo Pesquisa POP LOV*/',
'.t-Form-fieldContainer--floatingLabel .apex-item-group--popup-lov .apex-item-multi {',
'    font-size: 14px;',
'    background-color: #f2f2f2;',
'    border-radius: 8px;',
'}',
'',
'',
unistr('/*Regi\00E3o Localiza\00E7\00E3o*/'),
'#RegionLocalizacao_heading{',
'    color: #1d3c85;',
'    font-size: 20px;',
'    font-weight: 600;',
'}',
'',
'#RegionLocalizacao{',
'    background-color: #f2f2f2;',
'    margin-top: 5px;',
'}',
'',
unistr('/*BG Regi\00E3o Localiza\00E7\00E3o*/'),
'.t-Region--noBorder > .t-Region-header {',
'    background-color: #f2f2f2;',
'}',
'',
'/*Title Pesquise por Estado*/',
'#RegionEstado_heading{',
'    color: #1d3c85;',
'    font-size: 15px;',
'    font-weight: 600;',
'}',
'',
'/*Title Pesquise por Cidaded*/',
'#RegionCidade_heading{',
'    color: #1d3c85;',
'    font-size: 15px;',
'    font-weight: 600;   ',
'}',
'',
'/*Botao Voltar*/',
'#botaoVoltar{',
'    width: 160px;',
'}',
'',
'/*Botao Limpar Pesquisa*/',
'#botaoLimparPesquisa{',
'    width: 160px;',
'}',
'',
'/*Botao Pesquisar*/',
'#botaoPesquisar{',
'    width: 160px;',
'    margin-right: -16px;',
'}',
'',
'/*Region RedeCredenciada*/',
'#RegionRedeCredenciada_heading{',
'    color: #333333;',
'    font-size: 22px;',
'    font-weight: 600;',
'}',
'',
'/**Region RedeCredenciada BG*/',
'#RegionRedeCredenciada{',
'    background-color: #f2f2f2;',
'}',
'',
'#Especialidade{',
'    font-size: 15px;',
'    font-weight: 700;',
'    line-height: 20px;',
'    color: #333333;',
'}',
'',
'/*Retirar Subtitle Card*/',
'',
'',
unistr('/*Bot\00E3oSaibaMais*/'),
'#DIVButton {',
'    /* display: table; */',
'    /* position: absolute; */',
'    background-color: #ec0000;',
'    border: transparent;',
'    color: #f0f0f0;',
'    font-size: 13px;',
'    /* vertical-align: middle; */',
'    width: 120px;',
'    height: 30px;',
'    border-radius: 8px 0px 8px 8px;',
'    /* margin-left: 350px; */',
'    /* margin-top: -30px; */',
'}',
'',
'#SpanButton{',
'    float: right;',
'    margin-top: 17px;',
'}',
'',
'.t-Region-buttons-left, .t-Region-buttons-right {',
'    padding: 0px;',
'}',
'',
'.t-Region-buttons-left {',
'    float: initial;',
'    text-align: center;',
'}',
'',
'#R14375111976443009 {',
'    border: 1px solid #e2e2e2;',
'    margin-left: 14px;',
'    margin-right: 14px;',
'}',
'',
'#R14375241346443010 {',
'    border: 1px solid #e2e2e2;',
'    margin-left: 14px;',
'    margin-right: 14px;',
'}',
'',
'.i-h190>.t-Region-bodyWrap>.t-Region-body {',
'    height: 190px!important;',
'    background-color: #fff;',
'}',
'',
'.t-Region-header {',
'    border-bottom: 0px;',
'    background-color: #fff;',
'}',
'',
'.i-h180>.t-Region-bodyWrap>.t-Region-body {',
'    height: 180px;',
'    background-color: #fff;',
'}',
'',
'.t-Body-contentInner {',
'    margin-left: 82px;',
'}',
'',
'.container {',
'    padding: 0px;',
'    margin-top: 5px;',
'}',
'',
'.t-Cards {',
'    list-style: none;',
'    padding: 0;',
'    margin: 5px;',
'    overflow: hidden;',
'    flex-wrap: wrap;',
'}',
'',
'.t-Report-pagination, .t-Report-pagination table, .t-Report-report {',
'    border-collapse: collapse;',
'    table-layout: auto;',
'    border-spacing: 0;',
'    margin-top: 0px;',
'    text-align: center;',
'}',
'',
'/*@media (max-width: 640px) {*/',
'.apex-item-group--rc .apex-item-option {',
'    float: inherit;',
'    display: block;',
'}',
'/*}*/',
'',
'',
'.i-h190>.t-Region-bodyWrap>.t-Region-body {',
'    height: 190px!important;',
'}',
'',
'.i-h100>.t-Region-bodyWrap>.t-Region-body {',
'    height: 100px!important;',
'}',
'',
'.linkBtnWhatss{',
'    color: #ffffff!important;',
'}',
'',
'.swal2-styled.swal2-confirm {',
'    border: 0;',
'    border-radius: .25em;',
'    background: initial;',
'    background-color: #3085d6;',
'    color: #fff;',
'    font-size: 1.0625em;',
'    width: 150px;',
'    margin-bottom: 10px;',
'}',
'',
'#P2_ESTADO {',
'    margin-right: 0px;',
'    margin-left: 0px;',
'}',
'',
'#P2_CIDADE{',
'    margin-right: 0px;',
'    margin-left: 0px;',
'}',
'',
'.imgWhatss {',
'    margin-top: 4%;',
'    margin-bottom: -1%;',
'    width: 26px;',
'}',
'',
'.t-Card-info {',
'    font-size: 11px;',
'    line-height: 1.6rem;',
'    overflow: hidden;',
'    text-overflow: ellipsis;',
'    text-align: right;',
'    margin-top: 3px;',
'}',
'',
'.t-Card-wrap {',
'    border-radius: 8px;',
'    background-color: #fff;',
'}',
'',
'.t-Cards--basic .t-Card-desc {',
'    font-size: 12px;',
'    font-weight: 600;',
'    line-height: 20px;',
'    color: #333333;',
'}',
'.t-Card-desc {',
'    color: #0065b7;',
'}',
'',
'.t-Cards--basic.t-Cards--displaySubtitle .t-Card-subtitle {',
'    display: block;',
'    font-size: 14px;',
'    margin: 4px 0 0;',
'    line-height: 16px;',
'    font-weight: 500;',
'    color: #a2a2a2;',
'}',
'',
'',
'',
'',
'',
'',
'.t-Dialog {',
'    background-color: #F8F8F8;',
'}',
'',
'.t-Dialog-body {',
'    padding: 35px;',
'    margin-top: -20px;',
'}',
'',
'.t-Region-title {',
'    display: inline-block;',
'    margin: 0;',
'    color: #0065b7;',
'}',
'',
'.t-Cards--desc-2ln .t-Card, .t-Cards--desc-2ln .t-Card-wrap, .t-Cards--desc-3ln .t-Card, .t-Cards--desc-3ln .t-Card-wrap, .t-Cards--desc-4ln .t-Card, .t-Cards--desc-4ln .t-Card-wrap {',
'    height: 165px;',
'}',
'',
'.t-Card {',
'    transition: all .1s ease-out;',
'    border-radius: 3px;',
'    box-shadow: 0 2px 4px -2px rgba(0,0,0,.075);',
'    width: calc(100% - 16px);',
'    margin: 8px;',
'}',
'',
'.t-Cards--compact .t-Card-wrap {',
'    display: flex;',
'    flex-direction: column;',
'    overflow: hidden;',
'    border-radius: 3%;',
'    border: 1px solid rgba(0,0,0,.075);',
'}',
'',
'.t-Cards--compact .t-Card-titleWrap {',
'    display: table;',
'    flex-direction: column;',
'    justify-content: center;',
'    padding: 0px 0px 0px 0px;',
'    min-height: 0px;',
'    margin-top: 50px;',
'    margin-bottom: 3px;',
'    margin-left: 20px;',
'    box-shadow: 0 0px 0 rgba(0,0,0,0) inset;',
'    margin-right: 20px;',
'    flex-grow: inherit;',
'}',
'',
'.t-Cards--compact .t-Card-title {',
'    font-size: 13px;',
'    line-height: 2.0rem;',
'    margin: 0;',
'    font-weight: 500;',
'    overflow: hidden;',
'    text-overflow: ellipsis;',
'    margin-top: 0px;',
'    margin-bottom: 0px;',
'    color: #000f;',
'}',
'',
'.t-Cards--compact.t-Cards--displaySubtitle .t-Card-subtitle {',
'    display: block;',
'    font-size: 0px;',
'    margin: 0 0 0;',
'    line-height: 0px;',
'    margin-top: 0px;',
'    font-weight: bold;',
'    display: none;',
'}',
'',
'.t-Cards--compact .t-Card-body {',
'    padding: 0px;',
'}',
'',
'.t-Cards--compact .t-Card-body {',
'    padding: 0px;',
'    margin-top: 0px;',
'    margin-bottom: 30px;',
'    margin-left: 20px;',
'    margin-right: 20px;',
'}',
'',
'.t-Card-body {',
'    flex-grow: 0;',
'    display: flex;',
'    flex-direction: column;',
'}',
'',
'.t-Cards--desc-2ln.t-Cards--compact .t-Card-desc {',
'    height: 0%;',
'    color: #a2a2a2;',
'}',
'',
'.t-Cards--compact .t-Card-desc {',
'    font-size: 11px;',
'    font-weight: 400;',
'    margin-top: 0px;',
'    margin-bottom: 0px;',
'}',
'',
'.t-Cards--desc-2ln.t-Cards--compact .t-Card-desc {',
'    height: 0%;',
'    color: #a2a2a2;',
'}',
'',
'.t-Cards--compact .t-Card-desc {',
'    font-size: 14px;',
'    margin-top: 0px;',
'    margin-bottom: 0px;',
'}',
'',
'',
'',
'.t-Card-info, .t-Card-subtitle {',
'    color: #0065b7;',
'}',
'',
'',
'.t-Card-info, .t-Card-subtitle {',
'    color: #0065b7;',
'}',
'',
'.t-Cards--compact .t-Card-icon {',
'    position: absolute;',
'    right: 10px;',
'    top: 120px;',
'    width: 120px;',
'    height: 35px;',
'}',
'',
'.t-Card-icon {',
'    display: none;',
'    border-radius: 2px 0px 2px 2px;',
'}',
'',
'.t-Card-icon .t-Icon {',
'    width: 100%;',
'    height: 100%;',
'    display: flex;',
'    align-items: center;',
'    justify-content: center;',
'    border-radius: inherit;',
'    background-color: #0065b7;',
'}',
'',
'.t-Cards--compact .t-Card-initials {',
'    font-size: 14px;',
'    font-weight: 500;',
'}',
'',
'.a-Button, .t-Button, .ui-button {',
'    border: none;',
'    text-shadow: none;',
'    border-radius: 4px;',
'    transition: background-color .2s ease,box-shadow .2s ease,color .2s ease;',
'}',
'',
'.a-Button--hot, .t-Button--hot:not(.t-Button--simple), body .ui-button.ui-button--hot, body .ui-state-default.ui-priority-primary {',
'    background-color: #0065b7;',
'    color: #fff;',
'}',
'',
'.t-Button--danger:not(.t-Button--simple):not(.t-Button--hot), .t-Button--success:not(.t-Button--simple):not(.t-Button--hot) {',
'    color: #fff;',
'    font-size: 14px;',
'    font-weight: 500;',
'}',
'',
'.t-Form-fieldContainer--floatingLabel.t-Form-fieldContainer {',
'    display: flex;',
'    padding: 0px;',
'    align-items: flex-start;',
'    margin: 0px;',
'}',
'',
'.t-Region--showIcon>.t-Region-header .t-Region-headerIcon {',
'    display: flex;',
'    margin-right: -2px;',
'}',
'',
'.t-Region-headerItems--title {',
'    flex-grow: 1;',
'    text-align: left;',
'    padding: 1.2rem;',
'    display: flex;',
'    align-items: center;',
'    padding-left: 14px;',
'}',
'',
'#R36808812290744529_heading{',
'    margin-left: 8px;',
'}',
'',
'.t-Region, .t-Region-header {',
'    border-radius: 8px;',
'}',
'',
'',
'#R36750131443982426_heading{',
'    margin-bottom: 9px;',
'    margin-left: 15px;',
'}',
'',
'.t-Form--large .t-Form-fieldContainer--floatingLabel.apex-item-wrapper--baseline .a-MDEditor, .t-Form--large .t-Form-fieldContainer--floatingLabel.apex-item-wrapper--baseline .a-StarRating, .t-Form--large .t-Form-fieldContainer--floatingLabel.apex-it'
||'em-wrapper--baseline .apex-item-group, .t-Form--large .t-Form-fieldContainer--floatingLabel.apex-item-wrapper--baseline .apex-item-mdeditor, .t-Form--large .t-Form-fieldContainer--floatingLabel.apex-item-wrapper--baseline .md-Editor, .t-Form--large .'
||'t-Form-fieldContainer--floatingLabel.apex-item-wrapper--checkbox .a-MDEditor, .t-Form--large .t-Form-fieldContainer--floatingLabel.apex-item-wrapper--checkbox .a-StarRating, .t-Form--large .t-Form-fieldContainer--floatingLabel.apex-item-wrapper--chec'
||'kbox .apex-item-group, .t-Form--large .t-Form-fieldContainer--floatingLabel.apex-item-wrapper--checkbox .apex-item-mdeditor, .t-Form--large .t-Form-fieldContainer--floatingLabel.apex-item-wrapper--checkbox .md-Editor, .t-Form--large .t-Form-fieldCont'
||'ainer--floatingLabel.apex-item-wrapper--display-only .a-MDEditor, .t-Form--large .t-Form-fieldContainer--floatingLabel.apex-item-wrapper--display-only .a-StarRating, .t-Form--large .t-Form-fieldContainer--floatingLabel.apex-item-wrapper--display-only'
||' .apex-item-group, .t-Form--large .t-Form-fieldContainer--floatingLabel.apex-item-wrapper--display-only .apex-item-mdeditor, .t-Form--large .t-Form-fieldContainer--floatingLabel.apex-item-wrapper--display-only .md-Editor, .t-Form--large .t-Form-field'
||'Container--floatingLabel.apex-item-wrapper--markdown-editor .a-MDEditor, .t-Form--large .t-Form-fieldContainer--floatingLabel.apex-item-wrapper--markdown-editor .a-StarRating, .t-Form--large .t-Form-fieldContainer--floatingLabel.apex-item-wrapper--ma'
||'rkdown-editor .apex-item-group, .t-Form--large .t-Form-fieldContainer--floatingLabel.apex-item-wrapper--markdown-editor .apex-item-mdeditor, .t-Form--large .t-Form-fieldContainer--floatingLabel.apex-item-wrapper--markdown-editor .md-Editor, .t-Form--'
||'large .t-Form-fieldContainer--floatingLabel.apex-item-wrapper--mdeditor .a-MDEditor, .t-Form--large .t-Form-fieldContainer--floatingLabel.apex-item-wrapper--mdeditor .a-StarRating, .t-Form--large .t-Form-fieldContainer--floatingLabel.apex-item-wrappe'
||'r--mdeditor .apex-item-group, .t-Form--large .t-Form-fieldContainer--floatingLabel.apex-item-wrapper--mdeditor .apex-item-mdeditor, .t-Form--large .t-Form-fieldContainer--floatingLabel.apex-item-wrapper--mdeditor .md-Editor, .t-Form--large .t-Form-fi'
||'eldContainer--floatingLabel.apex-item-wrapper--radiogroup .a-MDEditor, .t-Form--large .t-Form-fieldContainer--floatingLabel.apex-item-wrapper--radiogroup .a-StarRating, .t-Form--large .t-Form-fieldContainer--floatingLabel.apex-item-wrapper--radiogrou'
||'p .apex-item-group, .t-Form--large .t-Form-fieldContainer--floatingLabel.apex-item-wrapper--radiogroup .apex-item-mdeditor, .t-Form--large .t-Form-fieldContainer--floatingLabel.apex-item-wrapper--radiogroup .md-Editor, .t-Form--large .t-Form-fieldCon'
||'tainer--floatingLabel.apex-item-wrapper--star-rating .a-MDEditor, .t-Form--large .t-Form-fieldContainer--floatingLabel.apex-item-wrapper--star-rating .a-StarRating, .t-Form--large .t-Form-fieldContainer--floatingLabel.apex-item-wrapper--star-rating .'
||'apex-item-group, .t-Form--large .t-Form-fieldContainer--floatingLabel.apex-item-wrapper--star-rating .apex-item-mdeditor, .t-Form--large .t-Form-fieldContainer--floatingLabel.apex-item-wrapper--star-rating .md-Editor, .t-Form--large .t-Form-fieldCont'
||'ainer--floatingLabel.apex-item-wrapper--yes-no .a-MDEditor, .t-Form--large .t-Form-fieldContainer--floatingLabel.apex-item-wrapper--yes-no .a-StarRating, .t-Form--large .t-Form-fieldContainer--floatingLabel.apex-item-wrapper--yes-no .apex-item-group,'
||' .t-Form--large .t-Form-fieldContainer--floatingLabel.apex-item-wrapper--yes-no .apex-item-mdeditor, .t-Form--large .t-Form-fieldContainer--floatingLabel.apex-item-wrapper--yes-no .md-Editor, .t-Form--large .t-Form-fieldContainer--floatingLabel.plugi'
||'n-com\.oracle\.apex\.markdown\.textarea .a-MDEditor, .t-Form--large .t-Form-fieldContainer--floatingLabel.plugin-com\.oracle\.apex\.markdown\.textarea .a-StarRating, .t-Form--large .t-Form-fieldContainer--floatingLabel.plugin-com\.oracle\.apex\.markd'
||'own\.textarea .apex-item-group, .t-Form--large .t-Form-fieldContainer--floatingLabel.plugin-com\.oracle\.apex\.markdown\.textarea .apex-item-mdeditor, .t-Form--large .t-Form-fieldContainer--floatingLabel.plugin-com\.oracle\.apex\.markdown\.textarea .'
||'md-Editor, .t-Form--large .t-Form-fieldContainer--floatingLabel.plugin-com\.oracle\.apex\.starrating-modern .a-MDEditor, .t-Form--large .t-Form-fieldContainer--floatingLabel.plugin-com\.oracle\.apex\.starrating-modern .a-StarRating, .t-Form--large .t'
||'-Form-fieldContainer--floatingLabel.plugin-com\.oracle\.apex\.starrating-modern .apex-item-group, .t-Form--large .t-Form-fieldContainer--floatingLabel.plugin-com\.oracle\.apex\.starrating-modern .apex-item-mdeditor, .t-Form--large .t-Form-fieldContai'
||'ner--floatingLabel.plugin-com\.oracle\.apex\.starrating-modern .md-Editor, .t-Form-fieldContainer--floatingLabel.t-Form-fieldContainer--large.apex-item-wrapper--baseline .a-MDEditor, .t-Form-fieldContainer--floatingLabel.t-Form-fieldContainer--large.'
||'apex-item-wrapper--baseline .a-StarRating, .t-Form-fieldContainer--floatingLabel.t-Form-fieldContainer--large.apex-item-wrapper--baseline .apex-item-group, .t-Form-fieldContainer--floatingLabel.t-Form-fieldContainer--large.apex-item-wrapper--baseline'
||' .apex-item-mdeditor, .t-Form-fieldContainer--floatingLabel.t-Form-fieldContainer--large.apex-item-wrapper--baseline .md-Editor, .t-Form-fieldContainer--floatingLabel.t-Form-fieldContainer--large.apex-item-wrapper--checkbox .a-MDEditor, .t-Form-field'
||'Container--floatingLabel.t-Form-fieldContainer--large.apex-item-wrapper--checkbox .a-StarRating, .t-Form-fieldContainer--floatingLabel.t-Form-fieldContainer--large.apex-item-wrapper--checkbox .apex-item-group, .t-Form-fieldContainer--floatingLabel.t-'
||'Form-fieldContainer--large.apex-item-wrapper--checkbox .apex-item-mdeditor, .t-Form-fieldContainer--floatingLabel.t-Form-fieldContainer--large.apex-item-wrapper--checkbox .md-Editor, .t-Form-fieldContainer--floatingLabel.t-Form-fieldContainer--large.'
||'apex-item-wrapper--display-only .a-MDEditor, .t-Form-fieldContainer--floatingLabel.t-Form-fieldContainer--large.apex-item-wrapper--display-only .a-StarRating, .t-Form-fieldContainer--floatingLabel.t-Form-fieldContainer--large.apex-item-wrapper--displ'
||'ay-only .apex-item-group, .t-Form-fieldContainer--floatingLabel.t-Form-fieldContainer--large.apex-item-wrapper--display-only .apex-item-mdeditor, .t-Form-fieldContainer--floatingLabel.t-Form-fieldContainer--large.apex-item-wrapper--display-only .md-E'
||'ditor, .t-Form-fieldContainer--floatingLabel.t-Form-fieldContainer--large.apex-item-wrapper--markdown-editor .a-MDEditor, .t-Form-fieldContainer--floatingLabel.t-Form-fieldContainer--large.apex-item-wrapper--markdown-editor .a-StarRating, .t-Form-fie'
||'ldContainer--floatingLabel.t-Form-fieldContainer--large.apex-item-wrapper--markdown-editor .apex-item-group, .t-Form-fieldContainer--floatingLabel.t-Form-fieldContainer--large.apex-item-wrapper--markdown-editor .apex-item-mdeditor, .t-Form-fieldConta'
||'iner--floatingLabel.t-Form-fieldContainer--large.apex-item-wrapper--markdown-editor .md-Editor, .t-Form-fieldContainer--floatingLabel.t-Form-fieldContainer--large.apex-item-wrapper--mdeditor .a-MDEditor, .t-Form-fieldContainer--floatingLabel.t-Form-f'
||'ieldContainer--large.apex-item-wrapper--mdeditor .a-StarRating, .t-Form-fieldContainer--floatingLabel.t-Form-fieldContainer--large.apex-item-wrapper--mdeditor .apex-item-group, .t-Form-fieldContainer--floatingLabel.t-Form-fieldContainer--large.apex-i'
||'tem-wrapper--mdeditor .apex-item-mdeditor, .t-Form-fieldContainer--floatingLabel.t-Form-fieldContainer--large.apex-item-wrapper--mdeditor .md-Editor, .t-Form-fieldContainer--floatingLabel.t-Form-fieldContainer--large.apex-item-wrapper--radiogroup .a-'
||'MDEditor, .t-Form-fieldContainer--floatingLabel.t-Form-fieldContainer--large.apex-item-wrapper--radiogroup .a-StarRating, .t-Form-fieldContainer--floatingLabel.t-Form-fieldContainer--large.apex-item-wrapper--radiogroup .apex-item-group, .t-Form-field'
||'Container--floatingLabel.t-Form-fieldContainer--large.apex-item-wrapper--radiogroup .apex-item-mdeditor, .t-Form-fieldContainer--floatingLabel.t-Form-fieldContainer--large.apex-item-wrapper--radiogroup .md-Editor, .t-Form-fieldContainer--floatingLabe'
||'l.t-Form-fieldContainer--large.apex-item-wrapper--star-rating .a-MDEditor, .t-Form-fieldContainer--floatingLabel.t-Form-fieldContainer--large.apex-item-wrapper--star-rating .a-StarRating, .t-Form-fieldContainer--floatingLabel.t-Form-fieldContainer--l'
||'arge.apex-item-wrapper--star-rating .apex-item-group, .t-Form-fieldContainer--floatingLabel.t-Form-fieldContainer--large.apex-item-wrapper--star-rating .apex-item-mdeditor, .t-Form-fieldContainer--floatingLabel.t-Form-fieldContainer--large.apex-item-'
||'wrapper--star-rating .md-Editor, .t-Form-fieldContainer--floatingLabel.t-Form-fieldContainer--large.apex-item-wrapper--yes-no .a-MDEditor, .t-Form-fieldContainer--floatingLabel.t-Form-fieldContainer--large.apex-item-wrapper--yes-no .a-StarRating, .t-'
||'Form-fieldContainer--floatingLabel.t-Form-fieldContainer--large.apex-item-wrapper--yes-no .apex-item-group, .t-Form-fieldContainer--floatingLabel.t-Form-fieldContainer--large.apex-item-wrapper--yes-no .apex-item-mdeditor, .t-Form-fieldContainer--floa'
||'tingLabel.t-Form-fieldContainer--large.apex-item-wrapper--yes-no .md-Editor, .t-Form-fieldContainer--floatingLabel.t-Form-fieldContainer--large.plugin-com\.oracle\.apex\.markdown\.textarea .a-MDEditor, .t-Form-fieldContainer--floatingLabel.t-Form-fie'
||'ldContainer--large.plugin-com\.oracle\.apex\.markdown\.textarea .a-StarRating, .t-Form-fieldContainer--floatingLabel.t-Form-fieldContainer--large.plugin-com\.oracle\.apex\.markdown\.textarea .apex-item-group, .t-Form-fieldContainer--floatingLabel.t-F'
||'orm-fieldContainer--large.plugin-com\.oracle\.apex\.markdown\.textarea .apex-item-mdeditor, .t-Form-fieldContainer--floatingLabel.t-Form-fieldContainer--large.plugin-com\.oracle\.apex\.markdown\.textarea .md-Editor, .t-Form-fieldContainer--floatingLa'
||'bel.t-Form-fieldContainer--large.plugin-com\.oracle\.apex\.starrating-modern .a-MDEditor, .t-Form-fieldContainer--floatingLabel.t-Form-fieldContainer--large.plugin-com\.oracle\.apex\.starrating-modern .a-StarRating, .t-Form-fieldContainer--floatingLa'
||'bel.t-Form-fieldContainer--large.plugin-com\.oracle\.apex\.starrating-modern .apex-item-group, .t-Form-fieldContainer--floatingLabel.t-Form-fieldContainer--large.plugin-com\.oracle\.apex\.starrating-modern .apex-item-mdeditor, .t-Form-fieldContainer-'
||'-floatingLabel.t-Form-fieldContainer--large.plugin-com\.oracle\.apex\.starrating-modern .md-Editor {',
'    padding: 0px 0 0;',
'    margin-left: 15px;',
'    margin-right: 58px;',
'}',
'',
''))
,p_step_template=>wwv_flow_imp.id(403879592100264662)
,p_page_template_options=>'#DEFAULT#'
,p_page_component_map=>'03'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(414600274292899565)
,p_plug_name=>'&P2_TITLE.'
,p_region_name=>'RegionPai'
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--stacked:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>30
,p_plug_grid_column_span=>11
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(419123407959540480)
,p_name=>'Rede Credenciada'
,p_region_name=>'RegionRedeCredenciada'
,p_parent_plug_id=>wwv_flow_imp.id(414600274292899565)
,p_template=>wwv_flow_imp.id(401075721993715737)
,p_display_sequence=>20
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--noBorder:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-Cards--displaySubtitle:t-Cards--basic:t-Cards--cols:t-Cards--animRaiseCard'
,p_display_point=>'SUB_REGIONS'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT PRES.ID,',
'       CASE WHEN PRES.ACESSIBILIDADE = ''S'' THEN',
'        ''<span class="fa fa-wheelchair" id="Especialidade"> &nbsp;''||ESPE.NOME||''</span>''',
'       ELSE',
'        ''<span id="Especialidade">''|| ESPE.NOME ||'' </span>''',
'       END                                                                                                                CARD_TITLE, ',
'       ''<span class="fa fa-map-marker"> &nbsp;''||INITCAP(PRES.CIDADE)||'' - ''||PRES.UF||''</span>''                          CARD_SUBTITLE,',
'       PRSE.DESCRICAO||'' ''||NVL(PRES.NOME_FANTASIA,PRES.RAZAO_SOCIAL)||',
'       ''  <span> ',
'            <br> <a href=''''http://wppredirect.tk/go/?p=5511983500126&m=Ol%C3%A1,%20meu%20nome%20%C3%A9%20''||:GLOBAL_NOME_USUARIO||''%20e%20gostaria%20de%20solicitar%20um%20agendamento%20de%20''||ESCA.DESCRICAO||''%20para%20a%20especialidade%20''||ESPE.NO'
||'ME||''%20no%20credenciado(a)%20''||PRSE.DESCRICAO||'' ''||NVL(PRES.NOME_FANTASIA,PRES.RAZAO_SOCIAL)||''.'''' target="_blank"> <img class="imgWhatss" src="#APP_IMAGES#whatssapp-blue.png" width="35px"></a>',
'          </span>''                                                                                                         CARD_TEXT,',
'',
'       ''<div class="RegiaoSaibaMais"> ',
'         <button id="DIVButton" type="button">Saiba Mais</button>',
'        </div>''                                                                                                           CARD_SUBTEXT,',
'       PRES.ID                                                                                                            ID_PRESTADOR,',
'       ESPE.ID                                                                                                            ID_ESPECIALIDADE,',
'       PRESP.ID                                                                                                           ID_PRESTADOR_ESPECIALIDADE,',
'       ESCA.TIPO_SOLICITACAO',
'  from RMS_PRESTADOR               PRES,',
'       RMS_PRESTADOR_SEGMENTO      PRSE,',
'       RMS_PRESTADOR_ESPECIALIDADE PRESP,',
'       RMS_ESPECIALIDADE           ESPE,',
'       RMS_ESPECIALIDADE_CATEGORIA ESCA',
' WHERE ESCA.ID = ESPE.ID_ESPECIALIDADE_CATEGORIA',
'   AND ESPE.ID = PRESP.ID_ESPECIALIDADE',
'   AND PRES.ID = PRESP.ID_PRESTADOR',
'   AND PRSE.ID = PRES.ID_PRESTADOR_SEGMENTO',
'   AND PRES.STATUS = ''A''',
'   AND ESCA.TIPO_SOLICITACAO = :P2_TIPO_SOLICITACAO',
'   AND   PRESP.DATA_ENCERRAMENTO is null   ',
'   AND ((:P2_ESPECIALIDADE IS NOT NULL',
'     AND FNC_CONVERTE_LETRA(ESPE.NOME) LIKE ''%''||UPPER(FNC_CONVERTE_LETRA(:P2_ESPECIALIDADE))||''%'')',
'     OR (:P2_ESPECIALIDADE IS NULL))',
'',
'   AND ((:P2_PRESTADOR IS NOT NULL',
'     AND FNC_CONVERTE_LETRA(NVL(PRES.NOME_FANTASIA,PRES.RAZAO_SOCIAL)) LIKE ''%''||UPPER(FNC_CONVERTE_LETRA(:P2_PRESTADOR))||''%'')',
'     OR (:P2_PRESTADOR IS NULL))',
'',
'   AND ((:P2_ESTADO IS NOT NULL',
'     AND PRES.UF IN (select column_value ',
'                       from table(string_conversion_k.string_to_rows(:P2_ESTADO,'':''))))',
'      OR (:P2_ESTADO IS NULL))',
'',
'   AND ((:P2_CIDADE IS NOT NULL',
'     AND PRES.CIDADE IN (select column_value ',
'                           from table(string_conversion_k.string_to_rows(:P2_CIDADE,'':''))))',
'      OR (:P2_CIDADE IS NULL))'))
,p_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT 1',
'  from RMS_PRESTADOR               PRES,',
'       RMS_PRESTADOR_SEGMENTO      PRSE,',
'       RMS_PRESTADOR_ESPECIALIDADE PRESP,',
'       RMS_ESPECIALIDADE           ESPE',
' WHERE ESPE.ID = PRESP.ID_ESPECIALIDADE',
'   AND PRES.ID = PRESP.ID_PRESTADOR',
'   AND PRSE.ID = PRES.ID_PRESTADOR_SEGMENTO',
'   AND PRES.STATUS = ''A''',
'   ',
'   AND ((:P2_ESPECIALIDADE IS NOT NULL',
'     AND FNC_CONVERTE_LETRA(ESPE.NOME) LIKE ''%''||UPPER(FNC_CONVERTE_LETRA(:P2_ESPECIALIDADE))||''%'')',
'     OR (:P2_ESPECIALIDADE IS NULL))',
'',
'   AND ((:P2_PRESTADOR IS NOT NULL',
'     AND FNC_CONVERTE_LETRA(NVL(PRES.NOME_FANTASIA,PRES.RAZAO_SOCIAL)) LIKE ''%''||UPPER(FNC_CONVERTE_LETRA(:P2_PRESTADOR))||''%'')',
'     OR (:P2_PRESTADOR IS NULL))',
'',
'   AND ((:P2_ESTADO IS NOT NULL',
'     AND PRES.UF IN (select column_value ',
'                       from table(string_conversion_k.string_to_rows(:P2_ESTADO,'':''))))',
'      OR (:P2_ESTADO IS NULL))',
'',
'   AND ((:P2_CIDADE IS NOT NULL',
'     AND PRES.CIDADE IN (select column_value ',
'                           from table(string_conversion_k.string_to_rows(:P2_CIDADE,'':''))))',
'      OR (:P2_CIDADE IS NULL))'))
,p_display_condition_type=>'EXISTS'
,p_ajax_items_to_submit=>'P2_ESTADO,P2_CIDADE,P2_TIPO_SOLICITACAO,P2_ESPECIALIDADE'
,p_lazy_loading=>false
,p_query_row_template=>wwv_flow_imp.id(401091584415715749)
,p_query_num_rows=>16
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_show_nulls_as=>'-'
,p_query_no_data_found=>unistr('N\00E3o foram encontrados Registros para os filtros informados!')
,p_query_num_rows_type=>'NEXT_PREVIOUS_LINKS'
,p_pagination_display_position=>'BOTTOM_RIGHT'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
,p_comment=>'<a href=''''f?p=104:9:''||:APP_SESSION||''.::DEBUG.:RP:P9_ID_PRESTADOR,P9_ID_ESPECIALIDADE:''||PRES.ID||'',''||ESPE.ID||''''''> '
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(404753752628097517)
,p_query_column_id=>1
,p_column_alias=>'ID'
,p_column_display_sequence=>6
,p_column_heading=>'Id'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(404754095519097518)
,p_query_column_id=>2
,p_column_alias=>'CARD_TITLE'
,p_column_display_sequence=>1
,p_column_heading=>'Card Title'
,p_column_format=>'PCT_GRAPH:::'
,p_disable_sort_column=>'N'
,p_display_as=>'WITHOUT_MODIFICATION'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(404754523811097518)
,p_query_column_id=>3
,p_column_alias=>'CARD_SUBTITLE'
,p_column_display_sequence=>2
,p_column_heading=>'Card Subtitle'
,p_column_format=>'PCT_GRAPH:::'
,p_disable_sort_column=>'N'
,p_display_as=>'WITHOUT_MODIFICATION'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(404754883612097519)
,p_query_column_id=>4
,p_column_alias=>'CARD_TEXT'
,p_column_display_sequence=>3
,p_column_heading=>'Card Text'
,p_column_format=>'PCT_GRAPH:::'
,p_disable_sort_column=>'N'
,p_display_as=>'WITHOUT_MODIFICATION'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(448419725807949254)
,p_query_column_id=>5
,p_column_alias=>'CARD_SUBTEXT'
,p_column_display_sequence=>8
,p_column_heading=>'Card Subtext'
,p_column_format=>'PCT_GRAPH:::'
,p_column_link=>'f?p=&APP_ID.:9:&SESSION.::&DEBUG.:9:P9_ID_PRESTADOR,P9_ID_ESPECIALIDADE,P9_ID_PRESTADOR_ESPECIALIDADE:#ID_PRESTADOR#,#ID_ESPECIALIDADE#,#ID_PRESTADOR_ESPECIALIDADE#'
,p_column_linktext=>'#CARD_SUBTEXT#'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_disable_sort_column=>'N'
,p_display_as=>'WITHOUT_MODIFICATION'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(404755669017097520)
,p_query_column_id=>6
,p_column_alias=>'ID_PRESTADOR'
,p_column_display_sequence=>4
,p_column_heading=>'Id Prestador'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(404756061926097521)
,p_query_column_id=>7
,p_column_alias=>'ID_ESPECIALIDADE'
,p_column_display_sequence=>5
,p_column_heading=>'Id Especialidade'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(404753298159097515)
,p_query_column_id=>8
,p_column_alias=>'ID_PRESTADOR_ESPECIALIDADE'
,p_column_display_sequence=>7
,p_column_heading=>'Id Prestador Especialidade'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(405449843294589235)
,p_query_column_id=>9
,p_column_alias=>'TIPO_SOLICITACAO'
,p_column_display_sequence=>9
,p_column_heading=>'Tipo Solicitacao'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(441496791553079881)
,p_plug_name=>'Pesquisa'
,p_region_name=>'RegionPesquisa'
,p_parent_plug_id=>wwv_flow_imp.id(414600274292899565)
,p_region_template_options=>'#DEFAULT#:t-Region--removeHeader:t-Region--noBorder:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>10
,p_plug_display_point=>'SUB_REGIONS'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(441497199221079885)
,p_plug_name=>unistr('Localiza\00E7\00E3o')
,p_region_name=>'RegionLocalizacao'
,p_parent_plug_id=>wwv_flow_imp.id(414600274292899565)
,p_region_template_options=>'#DEFAULT#:t-Region--showIcon:t-Region--noBorder:t-Region--scrollBody:t-Form--slimPadding'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>30
,p_plug_grid_column_span=>3
,p_plug_display_point=>'SUB_REGIONS'
,p_plug_display_condition_type=>'NEVER'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(419122179753540468)
,p_plug_name=>'Pesquise por Estado'
,p_region_name=>'RegionEstado'
,p_parent_plug_id=>wwv_flow_imp.id(441497199221079885)
,p_region_template_options=>'#DEFAULT#:i-h190:t-Region--scrollBody:t-Form--labelsAbove'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>10
,p_plug_display_point=>'SUB_REGIONS'
,p_plug_display_condition_type=>'NEVER'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(420150333041504289)
,p_plug_name=>'Estado Retorno'
,p_parent_plug_id=>wwv_flow_imp.id(419122179753540468)
,p_region_template_options=>'#DEFAULT#:i-h100:t-Region--removeHeader:t-Region--textContent:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>10
,p_plug_display_point=>'SUB_REGIONS'
,p_plug_display_condition_type=>'NEVER'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(419122309123540469)
,p_plug_name=>'Pesquise por Cidade'
,p_region_name=>'RegionCidade'
,p_parent_plug_id=>wwv_flow_imp.id(441497199221079885)
,p_region_template_options=>'#DEFAULT#:i-h190:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>30
,p_plug_display_point=>'SUB_REGIONS'
,p_plug_display_condition_type=>'NEVER'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(420150755510504293)
,p_plug_name=>'Cidade Retorno'
,p_parent_plug_id=>wwv_flow_imp.id(419122309123540469)
,p_region_template_options=>'#DEFAULT#:i-h100:t-Region--removeHeader:t-Region--textContent:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>10
,p_plug_display_point=>'SUB_REGIONS'
,p_plug_display_condition_type=>'NEVER'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(441642514974058601)
,p_plug_name=>'Botton'
,p_parent_plug_id=>wwv_flow_imp.id(414600274292899565)
,p_region_template_options=>'#DEFAULT#:t-ButtonRegion--noUI'
,p_plug_template=>wwv_flow_imp.id(401049327609715723)
,p_plug_display_sequence=>40
,p_plug_new_grid_row=>false
,p_plug_new_grid_column=>false
,p_plug_display_point=>'SUB_REGIONS'
,p_plug_display_condition_type=>'NEVER'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(405450917031589246)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(441496791553079881)
,p_button_name=>'BTN_PESQUISAR'
,p_button_static_id=>'botaoPesquisar'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--iconLeft:t-Button--gapLeft:t-Button--gapTop'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'Pesquisar'
,p_button_position=>'TOP'
,p_button_alignment=>'RIGHT'
,p_icon_css_classes=>'fa-search'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(404749489473097505)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(441496791553079881)
,p_button_name=>'Voltar'
,p_button_static_id=>'botaoVoltar'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--primary:t-Button--iconLeft:t-Button--hoverIconPush:t-Button--gapLeft:t-Button--gapRight:t-Button--gapTop'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'Voltar '
,p_button_position=>'TOP'
,p_button_alignment=>'LEFT'
,p_button_execute_validations=>'N'
,p_icon_css_classes=>'fa-home'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(404749094578097504)
,p_button_sequence=>50
,p_button_plug_id=>wwv_flow_imp.id(441496791553079881)
,p_button_name=>'Limpar'
,p_button_static_id=>'botaoLimparPesquisa'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--iconLeft:t-Button--gapLeft:t-Button--gapRight:t-Button--gapTop'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'Limpar Pesquisa'
,p_button_position=>'TOP'
,p_button_alignment=>'LEFT'
,p_icon_css_classes=>'fa-trash-o'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(404762124741097537)
,p_branch_name=>'BTN_LIMPAR_PESQUISA'
,p_branch_action=>'f?p=&APP_ID.:2:&SESSION.::&DEBUG.:RP,2:P2_TIPO_SOLICITACAO:&P2_TIPO_SOLICITACAO.&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>10
,p_branch_condition_type=>'REQUEST_IN_CONDITION'
,p_branch_condition=>'Limpar'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(404762543104097537)
,p_branch_name=>'BTN_VOLTAR'
,p_branch_action=>'f?p=&APP_ID.:6:&SESSION.::&DEBUG.:RP::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_when_button_id=>wwv_flow_imp.id(404749489473097505)
,p_branch_sequence=>20
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(410699907887259750)
,p_branch_name=>'Go To Page 2'
,p_branch_action=>'f?p=&APP_ID.:2:&SESSION.::&DEBUG.::P2_CIDADE,P2_ESTADO,P2_PRESTADOR,P2_TIPO_SOLICITACAO:&P2_CIDADE.,&P2_ESTADO.,&P2_PRESTADOR.,&P2_TIPO_SOLICITACAO.&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>30
,p_branch_condition_type=>'REQUEST_IN_CONDITION'
,p_branch_condition=>'BTN_PESQUISAR'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(404747678597097495)
,p_name=>'P2_RETORNO_QUERY'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(414600274292899565)
,p_use_cache_before_default=>'NO'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT COUNT(1)',
'  from RMS_PRESTADOR               PRES,',
'       RMS_PRESTADOR_SEGMENTO      PRSE,',
'       RMS_PRESTADOR_ESPECIALIDADE PRESP,',
'       RMS_ESPECIALIDADE           ESPE,',
'       RMS_ESPECIALIDADE_CATEGORIA ESCA',
' WHERE ESCA.ID = ESPE.ID_ESPECIALIDADE_CATEGORIA',
'   AND ESPE.ID = PRESP.ID_ESPECIALIDADE',
'   AND PRES.ID = PRESP.ID_PRESTADOR',
'   AND PRSE.ID = PRES.ID_PRESTADOR_SEGMENTO',
'   AND PRES.STATUS = ''A''',
'   AND ESCA.TIPO_SOLICITACAO = :P2_TIPO_SOLICITACAO',
'   ',
'   AND ((:P2_ESPECIALIDADE IS NOT NULL',
'     AND FNC_CONVERTE_LETRA(ESPE.NOME) LIKE ''%''||UPPER(FNC_CONVERTE_LETRA(:P2_ESPECIALIDADE))||''%'')',
'     OR (:P2_ESPECIALIDADE IS NULL))',
'',
'   AND ((:P2_PRESTADOR IS NOT NULL',
'     AND FNC_CONVERTE_LETRA(NVL(PRES.NOME_FANTASIA,PRES.RAZAO_SOCIAL)) LIKE ''%''||UPPER(FNC_CONVERTE_LETRA(:P2_PRESTADOR))||''%'')',
'     OR (:P2_PRESTADOR IS NULL))',
'',
'   AND ((:P2_ESTADO IS NOT NULL',
'     AND PRES.UF IN (select column_value ',
'                       from table(string_conversion_k.string_to_rows(:P2_ESTADO,'':''))))',
'      OR (:P2_ESTADO IS NULL))',
'',
'   AND ((:P2_CIDADE IS NOT NULL',
'     AND PRES.CIDADE IN (select column_value ',
'                           from table(string_conversion_k.string_to_rows(:P2_CIDADE,'':''))))',
'      OR (:P2_CIDADE IS NULL))'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(404748069108097498)
,p_name=>'P2_ESPECIALIDADE'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(414600274292899565)
,p_prompt=>'&P2_LABEL_ESPECIALIDADE.'
,p_display_as=>'NATIVE_AUTO_COMPLETE'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT DISTINCT ESPE.NOME',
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
'   AND ESCA.TIPO_SOLICITACAO = :P2_TIPO_SOLICITACAO',
'   AND PRESP.DATA_ENCERRAMENTO IS NULL',
'  ',
'   AND ((:P2_ESPECIALIDADE IS NOT NULL',
'     AND FNC_CONVERTE_LETRA(ESPE.NOME) LIKE ''%''||UPPER(FNC_CONVERTE_LETRA(:P2_ESPECIALIDADE))||''%'')',
'     OR (:P2_ESPECIALIDADE IS NULL))',
'',
'   AND ((:P2_PRESTADOR IS NOT NULL',
'     AND FNC_CONVERTE_LETRA(NVL(PRES.NOME_FANTASIA,PRES.RAZAO_SOCIAL)) LIKE ''%''||UPPER(FNC_CONVERTE_LETRA(:P2_PRESTADOR))||''%'')',
'     OR (:P2_PRESTADOR IS NULL))',
'',
'   AND ((:P2_ESTADO IS NOT NULL',
'     AND PRES.UF IN (select column_value ',
'                       from table(string_conversion_k.string_to_rows(:P2_ESTADO,'':''))))',
'      OR (:P2_ESTADO IS NULL))',
'',
'   AND ((:P2_CIDADE IS NOT NULL',
'     AND PRES.CIDADE IN (select column_value ',
'                           from table(string_conversion_k.string_to_rows(:P2_CIDADE,'':''))))',
'      OR (:P2_CIDADE IS NULL))',
'',
'ORDER BY ESPE.NOME'))
,p_cSize=>25
,p_grid_column=>1
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_icon_css_classes=>'fa-search'
,p_item_template_options=>'#DEFAULT#:t-Form-fieldContainer--large'
,p_lov_display_extra=>'YES'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'fetch_on_type', 'N',
  'match_type', 'CONTAINS_IGNORE',
  'min_chars', '2')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(404750227041097506)
,p_name=>'P2_FILTRAR_CIDADE'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(419122309123540469)
,p_prompt=>'Filtre pela Cidade'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_tag_attributes=>'onKeyUp="removerAcentos(this, this.value)";'
,p_display_when_type=>'NEVER'
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_template_options=>'#DEFAULT#:t-Form-fieldContainer--large'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(404750647042097507)
,p_name=>'P2_CIDADE'
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(414600274292899565)
,p_prompt=>'Selecione uma ou mais Cidades'
,p_display_as=>'NATIVE_POPUP_LOV'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT NOME_CIDADE display,',
'       NOME_CIDADE return',
'  FROM RMS_IBGE_UF',
' WHERE SIGLA_UF = :P2_ESTADO',
'ORDER BY 1'))
,p_lov_display_null=>'YES'
,p_lov_null_text=>'- Selecione uma ou mais Cidades -'
,p_lov_cascade_parent_items=>'P2_FILTRAR_CIDADE,P2_ESTADO,P2_ESPECIALIDADE'
,p_ajax_items_to_submit=>'P2_FILTRAR_CIDADE,P2_ESTADO,P2_ESPECIALIDADE'
,p_ajax_optimize_refresh=>'N'
,p_cSize=>30
,p_colspan=>12
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_icon_css_classes=>'fa-search'
,p_item_template_options=>'#DEFAULT#:t-Form-fieldContainer--large:margin-top-md'
,p_lov_display_extra=>'YES'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'case_sensitive', 'N',
  'display_as', 'POPUP',
  'fetch_on_search', 'N',
  'initial_fetch', 'FIRST_ROWSET',
  'manual_entry', 'N',
  'match_type', 'CONTAINS',
  'min_chars', '0')).to_clob
,p_multi_value_type=>'SEPARATED'
,p_multi_value_separator=>':'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(404751572944097510)
,p_name=>'P2_FILTRAR_ESTADO'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(419122179753540468)
,p_prompt=>'Filtre pelo Estado'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_tag_attributes=>'onKeyUp="removerAcentos(this, this.value)";'
,p_display_when_type=>'NEVER'
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_template_options=>'#DEFAULT#:t-Form-fieldContainer--large'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(404751982824097510)
,p_name=>'P2_ESTADO'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(414600274292899565)
,p_prompt=>'Buscar por Estado'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT DISTINCT UPPER(ESTADO_EXTENSO_IBGE) DISPLAY,',
'       ESTADO_IBGE          RETURN',
'  FROM CRM_ESTADO_DISTRITO_IBGE',
' WHERE ((:P2_FILTRAR_ESTADO IS NOT NULL',
'      AND UPPER(FNC_CONVERTE_LETRA(ESTADO_EXTENSO_IBGE)) LIKE ''%''||UPPER(FNC_CONVERTE_LETRA(:P2_FILTRAR_ESTADO))||''%'')',
'       OR (:P2_FILTRAR_ESTADO IS NULL))',
'ORDER BY 1'))
,p_lov_display_null=>'YES'
,p_lov_cascade_parent_items=>'P2_FILTRAR_ESTADO'
,p_ajax_items_to_submit=>'P2_FILTRAR_ESTADO'
,p_ajax_optimize_refresh=>'N'
,p_cHeight=>1
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_icon_css_classes=>'fa-search'
,p_item_template_options=>'#DEFAULT#:t-Form-fieldContainer--large'
,p_lov_display_extra=>'NO'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(405450768672589245)
,p_name=>'P2_PRESTADOR'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(414600274292899565)
,p_prompt=>'&P2_LABEL_EXAME_CLINICA.'
,p_display_as=>'NATIVE_AUTO_COMPLETE'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT DISTINCT NVL(PRES.NOME_FANTASIA, PRES.RAZAO_SOCIAL)',
'  FROM RMS_PRESTADOR               PRES,',
'       RMS_PRESTADOR_SEGMENTO      PRSE,',
'       RMS_PRESTADOR_ESPECIALIDADE PRESP,',
'       RMS_ESPECIALIDADE           ESPE,',
'       RMS_ESPECIALIDADE_CATEGORIA ESCA',
' WHERE ESCA.ID = ESPE.ID_ESPECIALIDADE_CATEGORIA',
'   AND ESPE.ID = PRESP.ID_ESPECIALIDADE',
'   AND PRES.ID = PRESP.ID_PRESTADOR',
'   AND PRSE.ID = PRES.ID_PRESTADOR_SEGMENTO',
'   AND PRES.STATUS           = ''A''',
'   AND ESCA.TIPO_SOLICITACAO = :P2_TIPO_SOLICITACAO',
'  ',
'   AND ((:P2_ESPECIALIDADE IS NOT NULL',
'     AND FNC_CONVERTE_LETRA(ESPE.NOME) LIKE ''%''||UPPER(FNC_CONVERTE_LETRA(:P2_ESPECIALIDADE))||''%'')',
'     OR (:P2_ESPECIALIDADE IS NULL))',
'',
'   AND ((:P2_PRESTADOR IS NOT NULL',
'     AND FNC_CONVERTE_LETRA(NVL(PRES.NOME_FANTASIA,PRES.RAZAO_SOCIAL)) LIKE ''%''||UPPER(FNC_CONVERTE_LETRA(:P2_PRESTADOR))||''%'')',
'     OR (:P2_PRESTADOR IS NULL))',
'',
'   AND ((:P2_ESTADO IS NOT NULL',
'     AND PRES.UF IN (select column_value ',
'                       from table(string_conversion_k.string_to_rows(:P2_ESTADO,'':''))))',
'      OR (:P2_ESTADO IS NULL))',
'',
'   AND ((:P2_CIDADE IS NOT NULL',
'     AND PRES.CIDADE IN (select column_value ',
'                           from table(string_conversion_k.string_to_rows(:P2_CIDADE,'':''))))',
'      OR (:P2_CIDADE IS NULL))',
'',
'ORDER BY NVL(PRES.NOME_FANTASIA, PRES.RAZAO_SOCIAL)'))
,p_cSize=>30
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_icon_css_classes=>'fa-search'
,p_item_template_options=>'#DEFAULT#:t-Form-fieldContainer--large:margin-bottom-sm'
,p_lov_display_extra=>'YES'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'fetch_on_type', 'N',
  'match_type', 'CONTAINS_IGNORE',
  'min_chars', '2')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(405451013478589247)
,p_name=>'P2_LABEL_ESPECIALIDADE'
,p_item_sequence=>120
,p_item_plug_id=>wwv_flow_imp.id(414600274292899565)
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT CASE WHEN :P2_TIPO_SOLICITACAO = 1 THEN ''Buscar por Especialidade''',
'            WHEN :P2_TIPO_SOLICITACAO = 2 THEN ''Buscar por Tipo de Exame''',
'        END',
'  FROM DUAL;'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(406262659298426837)
,p_name=>'P2_LABEL_EXAME_CLINICA'
,p_item_sequence=>130
,p_item_plug_id=>wwv_flow_imp.id(414600274292899565)
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
unistr('SELECT CASE WHEN :P2_TIPO_SOLICITACAO = 1 THEN ''Buscar Nome da Cl\00EDnica'''),
unistr('            WHEN :P2_TIPO_SOLICITACAO = 2 THEN ''Buscar Nome do Laborat\00F3rio'''),
'        END',
'  FROM DUAL;'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(448419537430949252)
,p_name=>'P2_TIPO_SOLICITACAO'
,p_item_sequence=>100
,p_item_plug_id=>wwv_flow_imp.id(414600274292899565)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(448419756406949255)
,p_name=>'P2_TITLE'
,p_item_sequence=>110
,p_item_plug_id=>wwv_flow_imp.id(414600274292899565)
,p_use_cache_before_default=>'NO'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
unistr('SELECT CASE WHEN :P2_TIPO_SOLICITACAO = 1 THEN ''M\00E9dicos e Cl\00EDnicas'''),
unistr('            WHEN :P2_TIPO_SOLICITACAO = 2 THEN ''Exames e Laborat\00F3rios'''),
'       END',
'  FROM DUAL;'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(406262206445426832)
,p_validation_name=>'P2_ESPECIALIDADE'
,p_validation_sequence=>10
,p_validation=>'P2_ESPECIALIDADE'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>unistr('Campo obrigat\00F3rio!')
,p_when_button_pressed=>wwv_flow_imp.id(405450917031589246)
,p_associated_item=>wwv_flow_imp.id(404748069108097498)
,p_error_display_location=>'INLINE_WITH_FIELD'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(406262461375426835)
,p_validation_name=>'P2_ESTADO'
,p_validation_sequence=>20
,p_validation=>'P2_ESTADO'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>unistr('Campo obrigat\00F3rio!')
,p_always_execute=>'Y'
,p_when_button_pressed=>wwv_flow_imp.id(405450917031589246)
,p_associated_item=>wwv_flow_imp.id(404751982824097510)
,p_error_display_location=>'INLINE_WITH_FIELD'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(404758377990097534)
,p_name=>'AD_ATUALIZA_DADOS'
,p_event_sequence=>10
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P2_ESPECIALIDADE,P2_PRESTADOR'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(404758937082097534)
,p_event_id=>wwv_flow_imp.id(404758377990097534)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(419122309123540469)
,p_attribute_01=>'N'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(404756459445097529)
,p_name=>'AD_PESQUISAR'
,p_event_sequence=>20
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_imp.id(405450917031589246)
,p_bind_type=>'live'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'click'
,p_display_when_type=>'NEVER'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(406262646441426836)
,p_event_id=>wwv_flow_imp.id(404756459445097529)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_SUBMIT_PAGE'
,p_attribute_01=>'BTN_PESQUISAR'
,p_attribute_02=>'Y'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(404757465377097533)
,p_event_id=>wwv_flow_imp.id(404756459445097529)
,p_event_result=>'TRUE'
,p_action_sequence=>30
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_SET_VALUE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P2_RETORNO_QUERY'
,p_attribute_01=>'SQL_STATEMENT'
,p_attribute_03=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT COUNT(1)',
'  from RMS_PRESTADOR               PRES,',
'       RMS_PRESTADOR_SEGMENTO      PRSE,',
'       RMS_PRESTADOR_ESPECIALIDADE PRESP,',
'       RMS_ESPECIALIDADE           ESPE,',
'       RMS_ESPECIALIDADE_CATEGORIA ESCA',
' WHERE ESCA.ID = ESPE.ID_ESPECIALIDADE_CATEGORIA',
'   AND ESPE.ID = PRESP.ID_ESPECIALIDADE',
'   AND PRES.ID = PRESP.ID_PRESTADOR',
'   AND PRSE.ID = PRES.ID_PRESTADOR_SEGMENTO',
'   AND PRES.STATUS = ''A''',
'   AND ESCA.TIPO_SOLICITACAO = :P2_TIPO_SOLICITACAO',
'   ',
'   AND ((:P2_ESPECIALIDADE IS NOT NULL',
'     AND FNC_CONVERTE_LETRA(ESPE.NOME) LIKE ''%''||UPPER(FNC_CONVERTE_LETRA(:P2_ESPECIALIDADE))||''%'')',
'     OR (:P2_ESPECIALIDADE IS NULL))',
'',
'   AND ((:P2_PRESTADOR IS NOT NULL',
'     AND FNC_CONVERTE_LETRA(NVL(PRES.NOME_FANTASIA,PRES.RAZAO_SOCIAL)) LIKE ''%''||UPPER(FNC_CONVERTE_LETRA(:P2_PRESTADOR))||''%'')',
'     OR (:P2_PRESTADOR IS NULL))',
'',
'   AND ((:P2_ESTADO IS NOT NULL',
'     AND PRES.UF IN (select column_value ',
'                       from table(string_conversion_k.string_to_rows(:P2_ESTADO,'':''))))',
'      OR (:P2_ESTADO IS NULL))',
'',
'   AND ((:P2_CIDADE IS NOT NULL',
'     AND PRES.CIDADE IN (select column_value ',
'                           from table(string_conversion_k.string_to_rows(:P2_CIDADE,'':''))))',
'      OR (:P2_CIDADE IS NULL))'))
,p_attribute_07=>'P2_ESTADO,P2_CIDADE,P2_ESPECIALIDADE,P2_PRESTADOR'
,p_attribute_08=>'Y'
,p_attribute_09=>'N'
,p_wait_for_result=>'Y'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(404759253184097534)
,p_name=>'AD_CIDADE'
,p_event_sequence=>30
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P2_CIDADE'
,p_condition_element=>'P2_CIDADE'
,p_triggering_condition_type=>'NOT_NULL'
,p_bind_type=>'live'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
,p_display_when_type=>'NEVER'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(404759765094097534)
,p_event_id=>wwv_flow_imp.id(404759253184097534)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(419123407959540480)
,p_attribute_01=>'N'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(404760243206097535)
,p_name=>'AD_DIALOG_SEM_DADOS'
,p_event_sequence=>50
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P2_RETORNO_QUERY'
,p_bind_type=>'live'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(404760675390097535)
,p_event_id=>wwv_flow_imp.id(404760243206097535)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attribute_01=>'fncSemRetorno();'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(404761070997097535)
,p_name=>'AD_PAGE_LOAD_PRC_DIALOG_SEM_DADOS_'
,p_event_sequence=>60
,p_condition_element=>'P2_RETORNO_QUERY'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'0'
,p_bind_type=>'live'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'ready'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(404761576443097536)
,p_event_id=>wwv_flow_imp.id(404761070997097535)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attribute_01=>'fncSemRetorno();'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(410698972991259741)
,p_name=>'AD_ESTADO_CHANGE'
,p_event_sequence=>70
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P2_ESTADO'
,p_condition_element=>'P2_ESTADO'
,p_triggering_condition_type=>'NOT_NULL'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(410699073558259742)
,p_event_id=>wwv_flow_imp.id(410698972991259741)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P2_CIDADE'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(410699245722259743)
,p_event_id=>wwv_flow_imp.id(410698972991259741)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P2_CIDADE'
);
wwv_flow_imp.component_end;
end;
/
