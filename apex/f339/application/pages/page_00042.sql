prompt --application/pages/page_00042
begin
--   Manifest
--     PAGE: 00042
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
 p_id=>42
,p_name=>'RMS-CADASTRAR CARTAO'
,p_alias=>'RMS-CADASTRAR-CARTAO'
,p_page_mode=>'MODAL'
,p_step_title=>unistr('Cadastro de cart\00E3o')
,p_warn_on_unsaved_changes=>'N'
,p_autocomplete_on_off=>'OFF'
,p_javascript_file_urls=>wwv_flow_string.join(wwv_flow_t_varchar2(
'https://code.jquery.com/jquery-1.9.1.js',
'https://js.iugu.com/v2',
'https://cdnjs.cloudflare.com/ajax/libs/formatter.js/0.1.5/formatter.min.js',
'https://kaptcha.iugu.com/collect/sdk?m=100164'))
,p_javascript_code=>wwv_flow_string.join(wwv_flow_t_varchar2(
'Iugu.setAccountID("F848A5EFBCE16E3E891AA548B4D8F300");',
'Iugu.setTestMode(true);',
'',
unistr('/*Valida N\00FAmero Cartao*/'),
'cartaoNumeroCheck = function (el, field) {',
'',
unistr(' /*Atribui valor a vari\00E1vel*/'),
' var cartaoNumero = document.getElementById(field).value;',
unistr(' /*Valida\00E7\00E3o da Iugu sobre o n\00FAmero do cart\00E3o*/'),
' var validaCartao = Iugu.utils.validateCreditCardNumber(cartaoNumero);',
'',
'    if (!validaCartao) {',
'		Swal.fire({icon: ''error'',',
unistr('				   title: ''N\00FAmero do Cart\00E3o Inv\00E1lido, favor verificar.'','),
'					showConfirmButton: false,',
'					timer: 3000',
'	               });',
'                 ',
'		document.getElementById(field).value = null;',
'	}',
'}',
'',
'/*Valida CVV do Cartao*/',
'cartaoCVVCheck = function (el, field, field2) {',
'',
unistr(' /*Atribui valor a vari\00E1vel*/'),
' var cartaoCVV    = document.getElementById(field).value;',
' var cartaoNumero = document.getElementById(field2).value;',
unistr(' /*Valida\00E7\00E3o da Iugu sobre o CVV*/'),
' var bandeira     = Iugu.utils.getBrandByCreditCardNumber(cartaoNumero);',
' var validaCVV    = Iugu.utils.validateCVV(cartaoCVV, bandeira);',
'',
'    if (!validaCVV) {',
'		Swal.fire({icon: ''error'',',
unistr('				   title: ''CVV Inv\00E1lido, favor verificar.'','),
'					showConfirmButton: false,',
'					timer: 3000',
'	               });',
'                 ',
'		document.getElementById(field).value = null;',
'	}',
'}',
'',
'/*Valida Validade do Cartao*/',
'cartaoValidadeCheck = function (el, field) {',
'',
unistr(' /*Atribui valor a vari\00E1vel*/'),
' var cartaoVencimento  = document.getElementById(field).value;',
unistr(' /*Valida\00E7\00E3o da Iugu sobre a Validade*/'),
' var validaValidade    = Iugu.utils.validateExpirationString(cartaoVencimento);',
'',
'    if (!validaValidade) {',
'		Swal.fire({icon: ''error'',',
unistr('				   title: ''Data de Vencimento Inv\00E1lida, favor verificar.'','),
'					showConfirmButton: false,',
'					timer: 3000',
'	               });',
'                 ',
'		document.getElementById(field).value = null;',
'	}',
'}',
'',
'function createButton(){',
'    ',
'        Swal.fire({',
'        title: ''Deseja realmente salvar?'',',
'        icon: ''question'',',
'        confirmButtonColor: ''#CE1D1D'',',
'		cancelButtonColor: ''#9E9E9E'',        ',
'        confirmButtonText: ''Sim'',',
'        showCancelButton: true,',
'		reverseButtons: true,',
unistr('        cancelButtonText: ''N\00E3o''}).then((result) => { if (result.value) {   '),
'                                                                           javascript:fncGerarToken();',
'                                                                        }',
'                                                                }',
'                                                    );',
'    ',
'}',
'',
'function fncGerarToken(){',
'',
' var nome                 = document.getElementById("P42_CARTAO_NOME").value;',
' var sobrenome            = document.getElementById("P42_CARTAO_SOBRENOME").value;',
' var cartaoNumero         = document.getElementById("P42_CARTAO_NUMERO").value;',
' var cartaoCVV            = document.getElementById("P42_CARTAO_CVV").value;',
' var cartaoVencimento     = document.getElementById("P42_CARTAO_VENCIMENTO").value;',
' var bandeira             = Iugu.utils.getBrandByCreditCardNumber(cartaoNumero);',
'',
' var mes = cartaoVencimento.substr(0, 2);',
' var ano = cartaoVencimento.substr(3, 4);',
'',
' var tokenResponseHandler = function(data) {',
'											 if (data.errors) {',
unistr('                                                                 alert("Erro salvando cart\00E3o: " + JSON.stringify(data.errors));'),
'											           } else {',
'																 document.getElementById(''P42_TOKEN'').value = data.id;',
'													          }',
'											}',
'',
' cc = Iugu.CreditCard(cartaoNumero, ',
'                      mes,',
'					  ano,',
'					  nome, ',
'                      sobrenome,',
'					  cartaoCVV);',
'',
' Iugu.createPaymentToken(cc, tokenResponseHandler);',
'',
' setTimeout(function(){',
'                       document.getElementById(''P42_STA_PROCESSA'').value = ''1'';',
'                       apex.submit(''ATUALIZA'');',
'                      },2000);',
'',
'}'))
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'.t-Dialog-body {',
'    padding: 16px;',
'    padding-top: 0px;',
'}',
'',
'.t-Form--large .t-Form-fieldContainer--floatingLabel.apex-item-wrapper--yes-no .a-Switch-toggle, .t-Form-fieldContainer--floatingLabel.t-Form-fieldContainer--large.apex-item-wrapper--yes-no .a-Switch-toggle {',
'    margin-top: 3.8rem;',
'}',
'',
'#P42_CARTAO_PADRAO_LABEL{',
'    font-size: 15px;',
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
'}'))
,p_step_template=>wwv_flow_imp.id(251255879017003865)
,p_page_template_options=>'#DEFAULT#'
,p_dialog_height=>'800'
,p_dialog_width=>'1200'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<html>',
'',
'<body>',
'',
'<form id="payment-form" target="_blank" method="POST">',
'',
'    <div class="usable-creditcard-form">',
'      ',
'	  <div class="wrapper">',
'        ',
'		<div class="input-group nmb_a">',
'          <div class="icon ccic-brand"></div>',
unistr('            <input autocomplete="off" class="credit_card_number" data-iugu="number" placeholder="N\00FAmero do Cart\00E3o" type="text" value="4111 1111 1111 1111">'),
'        </div>',
'		  ',
'        <div class="input-group nmb_b">',
'          <div class="icon ccic-cvv"></div>',
'            <input autocomplete="off" class="credit_card_cvv" data-iugu="verification_value" placeholder="CVV" type="text" value="123">',
'        </div>',
'		',
'        <div class="input-group nmb_c">',
'          <div class="icon ccic-name"></div>',
unistr('            <input class="credit_card_name" data-iugu="full_name" placeholder="Titular do Cart\00E3o" type="text" value="LORENZO LOPES">'),
'        </div>',
'		',
'        <div class="input-group nmb_d">',
'          <div class="icon ccic-exp"></div>',
'            <input autocomplete="off" class="credit_card_expiration" data-iugu="expiration" placeholder="MM/AA" type="text" value="01/28">',
'        </div>',
'		',
'      </div>',
'	  ',
'    </div>',
'',
'    <div class="token-area">',
unistr('        <label for="token">Token do Cart\00E3o de Cr\00E9dito - Enviar para seu Servidor</label>'),
'        <input type="text" name="token" id="token" value="" readonly="true" size="64" style="text-align:center">',
'    </div>',
'       ',
'    <div>',
'        ',
'        <button type="button" onclick="fncGerarToken()">Salvar</button>',
'        ',
'    </div>',
'            ',
'</form>',
'     ',
'</body>',
'',
'</html>'))
,p_page_comment=>wwv_flow_string.join(wwv_flow_t_varchar2(
'{ mode: ''no-cors''},',
'',
'',
'',
'function fncGeraSala(){',
'',
'        ',
'    var envioJson           = document.getElementById(''P13_JSON'').value;        ',
'    var url                 = document.getElementById(''P13_URI'').value;',
'        ',
'        var xhr          = new XMLHttpRequest();',
'        xhr.open("POST", url, { mode: ''no-cors''}, true);',
'        xhr.setRequestHeader("Content-Type",                  "application/json");',
'        xhr.setRequestHeader("Access-Control-Allow-Methods", "GET, POST, DELETE, PUT");',
'        xhr.setRequestHeader("Access-Control-Allow-Origin", "*");',
'        xhr.onreadystatechange = function () {',
'                                                if (xhr.readyState === 4 && xhr.status === 200) {',
'                                                    var json = JSON.parse(xhr.responseText);',
'                                                     document.getElementById(''P13_JSON_RETORNO'').value          = xhr.responseText;',
'                                                }',
'                                             };',
'            ',
'      var data = JSON.stringify(JSON.parse(envioJson));',
'      xhr.send(data);',
'            ',
'}',
''))
,p_page_component_map=>'16'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(243555635335073158)
,p_plug_name=>'Buttons'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(401049327609715723)
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_03'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(262353380906181617)
,p_plug_name=>unistr('Cadastre seu cart\00E3o')
,p_region_name=>'RegionCartoes'
,p_region_template_options=>'#DEFAULT#:t-Region--removeHeader:t-Region--textContent:t-Region--hiddenOverflow:margin-top-lg:margin-left-lg:margin-right-lg'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>30
,p_include_in_reg_disp_sel_yn=>'Y'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(243322911555526940)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(243555635335073158)
,p_button_name=>'SUBMIT'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--danger:t-Button--iconLeft'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>unistr('Salvar cart\00E3o')
,p_button_position=>'NEXT'
,p_button_alignment=>'RIGHT'
,p_icon_css_classes=>'fa-plus-circle'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(243366023192989799)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(243555635335073158)
,p_button_name=>'BTN_VOLTAR'
,p_button_static_id=>'btnVoltar'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--danger:t-Button--simple:t-Button--iconLeft:t-Button--hoverIconPush:t-Button--gapRight'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>' Voltar'
,p_button_position=>'PREVIOUS'
,p_button_alignment=>'RIGHT'
,p_button_redirect_url=>'f?p=&APP_ID.:&P42_RETORNA_PAGINA.:&SESSION.::&DEBUG.:::'
,p_icon_css_classes=>'fa-arrow-left'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(243328206964526972)
,p_branch_name=>'BTN_GRAVA_CARTAO'
,p_branch_action=>'f?p=&APP_ID.:&P42_RETORNA_PAGINA.:&SESSION.::&DEBUG.:&P42_RETORNA_PAGINA.::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>10
,p_branch_condition_type=>'REQUEST_IN_CONDITION'
,p_branch_condition=>'GERA_FORMAPGTO'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(243556774374073170)
,p_branch_name=>'Go To Page 42'
,p_branch_action=>'f?p=&APP_ID.:42:&SESSION.::&DEBUG.:42:P42_STA_PROCESSA,P42_TOKEN,P42_RETORNA_PAGINA:&P42_STA_PROCESSA.,&P42_TOKEN.,&P42_RETORNA_PAGINA.&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>20
,p_branch_condition_type=>'REQUEST_IN_CONDITION'
,p_branch_condition=>'ATUALIZA'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(243555705896073159)
,p_branch_name=>'GERA_TOKEN'
,p_branch_action=>'javascript:createButton();'
,p_branch_point=>'BEFORE_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>20
,p_branch_condition_type=>'REQUEST_IN_CONDITION'
,p_branch_condition=>'SUBMIT'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(242641563623056943)
,p_name=>'P42_CARTAO_PADRAO'
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_imp.id(262353380906181617)
,p_prompt=>unistr('Cart\00E3o padr\00E3o')
,p_display_as=>'NATIVE_YES_NO'
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_template_options=>'#DEFAULT#:t-Form-fieldContainer--large'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'off_value', 'false',
  'on_value', 'true',
  'use_defaults', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(243323309803526945)
,p_name=>'P42_CARTAO_NUMERO'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(262353380906181617)
,p_prompt=>unistr('N\00FAmero do cart\00E3o')
,p_display_as=>'PLUGIN_APEX MASK PLUGIN'
,p_cSize=>30
,p_cMaxlength=>16
,p_cHeight=>1
,p_tag_attributes=>'onBlur="cartaoNumeroCheck(this.value,''P42_CARTAO_NUMERO'')"'
,p_colspan=>6
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_template_options=>'#DEFAULT#'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'attribute_01', '0000 0000 0000 0000',
  'attribute_02', 'N',
  'attribute_03', 'N',
  'attribute_04', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(243323661252526947)
,p_name=>'P42_CARTAO_CVV'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(262353380906181617)
,p_prompt=>'CVV'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_cMaxlength=>4
,p_tag_attributes=>'onBlur="cartaoCVVCheck(this.value,''P42_CARTAO_CVV'',''P42_CARTAO_NUMERO'')"'
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_template_options=>'#DEFAULT#'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(243324128418526947)
,p_name=>'P42_CARTAO_NOME'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(262353380906181617)
,p_prompt=>'Nome'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_cMaxlength=>20
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_template_options=>'#DEFAULT#'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'text_case', 'UPPER',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(243324473185526948)
,p_name=>'P42_CARTAO_SOBRENOME'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(262353380906181617)
,p_prompt=>'Sobrenome'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_cMaxlength=>30
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_template_options=>'#DEFAULT#'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'text_case', 'UPPER',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(243324858280526948)
,p_name=>'P42_CARTAO_VENCIMENTO'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(262353380906181617)
,p_prompt=>unistr('Validade M\00EAs/Ano')
,p_display_as=>'PLUGIN_APEX MASK PLUGIN'
,p_cSize=>30
,p_cHeight=>1
,p_tag_attributes=>'onBlur="cartaoValidadeCheck(this.value,''P42_CARTAO_VENCIMENTO'')"'
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_template_options=>'#DEFAULT#'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'attribute_01', '00/0000',
  'attribute_02', 'N',
  'attribute_03', 'N',
  'attribute_04', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(243325301066526948)
,p_name=>'P42_TOKEN'
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(262353380906181617)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(243556417434073166)
,p_name=>'P42_STA_PROCESSA'
,p_item_sequence=>90
,p_item_plug_id=>wwv_flow_imp.id(262353380906181617)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(251248473336907031)
,p_name=>'P42_RETORNA_PAGINA'
,p_item_sequence=>100
,p_item_plug_id=>wwv_flow_imp.id(262353380906181617)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(243325808378526969)
,p_validation_name=>'VLD_CARTAO_NUMERO'
,p_validation_sequence=>10
,p_validation=>'P42_CARTAO_NUMERO'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>unistr('Favor preencher o N\00FAmero do Cart\00E3o.')
,p_validation_condition=>'SUBMIT'
,p_validation_condition_type=>'REQUEST_IN_CONDITION'
,p_associated_item=>wwv_flow_imp.id(243323309803526945)
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(243326241500526969)
,p_validation_name=>'VLD_CARTAO_CVV'
,p_validation_sequence=>20
,p_validation=>'P42_CARTAO_CVV'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>unistr('Favor preencher o N\00FAmero do CVV.')
,p_validation_condition=>'SUBMIT'
,p_validation_condition_type=>'REQUEST_IN_CONDITION'
,p_associated_item=>wwv_flow_imp.id(243323661252526947)
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(243326641575526969)
,p_validation_name=>'VLD_NOME'
,p_validation_sequence=>30
,p_validation=>'P42_CARTAO_NOME'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>'Favor preencher o Nome.'
,p_validation_condition=>'SUBMIT'
,p_validation_condition_type=>'REQUEST_IN_CONDITION'
,p_associated_item=>wwv_flow_imp.id(243324128418526947)
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(243327031107526969)
,p_validation_name=>'VLD_SOBRENOME'
,p_validation_sequence=>40
,p_validation=>'P42_CARTAO_SOBRENOME'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>'Favor preencher o Sobrenome.'
,p_validation_condition=>'SUBMIT'
,p_validation_condition_type=>'REQUEST_IN_CONDITION'
,p_associated_item=>wwv_flow_imp.id(243324473185526948)
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(243327429038526970)
,p_validation_name=>'VLD_CARTAO_VENCIMENTO'
,p_validation_sequence=>50
,p_validation=>'P42_CARTAO_VENCIMENTO'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>unistr('Favor preencher o M\00EAs e Ano do Vencimento.')
,p_validation_condition=>'SUBMIT'
,p_validation_condition_type=>'REQUEST_IN_CONDITION'
,p_associated_item=>wwv_flow_imp.id(243324858280526948)
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(243557332732073175)
,p_validation_name=>'VLD_TOKEN'
,p_validation_sequence=>60
,p_validation=>wwv_flow_string.join(wwv_flow_t_varchar2(
'IF :P42_TOKEN IS NULL THEN',
' RETURN FALSE;',
'END IF;'))
,p_validation2=>'PLSQL'
,p_validation_type=>'FUNC_BODY_RETURNING_BOOLEAN'
,p_error_message=>unistr('N\00E3o foi poss\00EDvel cadastrar seu Cart\00E3o, tente novamente.')
,p_validation_condition=>'GERA_FORMAPGTO'
,p_validation_condition_type=>'REQUEST_IN_CONDITION'
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(243556490679073167)
,p_name=>'AD_API_GERA_FORMA_PAGAMENTO'
,p_event_sequence=>10
,p_condition_element=>'P42_STA_PROCESSA'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'1'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'ready'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(243556607952073168)
,p_event_id=>wwv_flow_imp.id(243556490679073167)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_SUBMIT_PAGE'
,p_attribute_01=>'GERA_FORMAPGTO'
,p_attribute_02=>'Y'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(243327740484526970)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'PRC_GERA_FORMA_PAGAMENTO'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'',
' V_ID_BENEFICIARIO_IUGU VARCHAR2(255);',
'',
'BEGIN',
' ',
' V_ID_BENEFICIARIO_IUGU := NULL;',
'',
unistr(' /*Caso o Benefici\00E1rio n\00E3o exista na IUGU, realiza o cadastro*/'),
' IF :GLOBAL_ID_BENEFICIARIO_IUGU IS NULL THEN',
'  PKG_INTEGRACOES_IUGU.PRC_INCLUSAO_BENEFICIARIO_IUGU(P_ID_CLIENTE_BENEFICIARIO => :GLOBAL_ID_CLIENTE_BENEFICIARIO,',
'                                                                   P_ID_CLIENTE              => :GLOBAL_ID_CLIENTE,',
'                                                                   PO_ID_BENEFICIARIO_IUGU   => V_ID_BENEFICIARIO_IUGU);',
' ELSE',
'  V_ID_BENEFICIARIO_IUGU := :GLOBAL_ID_BENEFICIARIO_IUGU;',
' END IF;',
'',
unistr(' /*Caso retorne o TOKEN do Hash do Cart\00E3o, realiza o vinculo*/'),
' IF :P42_TOKEN IS NOT NULL THEN',
'  PKG_INTEGRACOES_IUGU.PRC_INCLUSAO_FORMAPAGAMENTO_IUGU(P_ID_CLIENTE_BENEFICIARIO => :GLOBAL_ID_CLIENTE_BENEFICIARIO,',
'                                                                     P_ID_BENEFICIARIO_IUGU    => V_ID_BENEFICIARIO_IUGU,',
unistr('                                                                     P_DESCRICAO_CARTAO        => ''Cart\00E3o Web'','),
'                                                                     P_TOKEN_CARTAO            => :P42_TOKEN,',
'                                                                     P_CARTAO_PADRAO           => :P42_CARTAO_PADRAO);',
' END IF;',
'',
' :GLOBAL_ID_BENEFICIARIO_IUGU := V_ID_BENEFICIARIO_IUGU;',
' ',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when=>'GERA_FORMAPGTO'
,p_process_when_type=>'REQUEST_IN_CONDITION'
,p_process_success_message=>'Salvo com sucesso'
,p_internal_uid=>124195307281484787
);
wwv_flow_imp.component_end;
end;
/
