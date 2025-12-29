prompt --application/pages/page_00016
begin
--   Manifest
--     PAGE: 00016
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
 p_id=>16
,p_name=>'RMS-AVALIACAO TELEMEDICINA'
,p_alias=>'PNB-AVALIACAO-TELEMEDICINA'
,p_step_title=>unistr('Avalia\00E7\00E3o Telemedicina')
,p_autocomplete_on_off=>'OFF'
,p_javascript_code=>wwv_flow_string.join(wwv_flow_t_varchar2(
'function updateRating(value) {',
'        var numbers = document.querySelectorAll(''.number'');',
'',
'        numbers.forEach(function(number) {',
unistr('            number.style.backgroundColor = ''''; // Limpa a cor de fundo de todos os n\00FAmeros'),
'        });',
'',
'        var selectedNumber = document.querySelector(''.number[data-value="'' + value + ''"]'');',
unistr('        selectedNumber.style.backgroundColor = ''#4c4c3ff7''; // Define a cor de fundo para o n\00FAmero selecionado'),
'',
unistr('        // Atualiza o valor do item da p\00E1gina'),
'        $s(''P16_RATING'', value);',
'}',
'',
'',
''))
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'@media (max-width: 900px){',
'.regionPai {',
'    background-color: #f2f2f2;',
'    border-radius:    8px;',
'    padding:          5%!important;',
'    width:            100%!important;',
'    margin-left:      0%!important;',
'    margin-top:       0%!important;',
'}',
'}',
'',
'.rating {',
'    display: flex;',
'    flex-direction: row;',
'    align-items: center;',
'}',
'',
'/*',
'.number {',
'    width: 50px;  //Defina o tamanho desejado para o quadrado ',
'    height: 50px; // Defina o tamanho desejado para o quadrado ',
'    text-align: center;',
unistr('    line-height: 50px; // Deve ser igual \00E0 altura para centralizar verticalmente o texto '),
'    border: 1px solid #ccc; // Adicione uma borda para definir visualmente o quadrado ',
unistr('    margin-right: 5px; // Espa\00E7amento entre os n\00FAmeros '),
'}*/',
'',
'@media (max-width: 900px){',
'.number {',
'    display: inline-block !important;',
'    width: 27px !important;',
'    height: 30px !important;',
'    text-align: center !important;',
'    line-height: 30px !important;',
'    border: 1px solid #ccc !important;',
'    margin-right: 5px !important;',
'    margin-bottom: 5px !important;',
'    cursor: pointer !important;',
'    border-radius: 5px !important;',
'    color: #fff !important;',
'}',
'}',
'',
'/*',
'.regionPai{',
'    background-color: #f2f2f2;',
'    width: 50%;',
'    margin-left: 23%;',
'    margin-top: 5%;',
'    border-radius: 8px;',
'}*/',
'',
'#P16_ATENDIMENTO_error{',
'    font-size: 17px;',
'    font-weight: 600;',
'    margin-left: 5px;',
'}',
'',
'#P16_INDICACAO_error{',
'    font-size: 17px;',
'    font-weight: 600;',
'    margin-left: 5px;',
'}',
'',
'.RegionAvaliacao {',
'    font-size: 22px;',
'    font-weight: 600;',
'    padding-top: 15px;',
'    margin-left: 10px;',
'    text-align: center;',
'}',
'',
'.TextoAvaliacao{',
'    padding-top: 15px;',
'    margin-left: 10px;',
'    text-align: center;',
'}',
'',
'',
'@media (max-width: 500px){',
'.t-Form-fieldContainer--floatingLabel .t-Form-label {',
'    color: #333333;',
'    font-size: 11px;',
'}',
'}',
'',
'@media (min-width: 501px){',
'.t-Form-fieldContainer--floatingLabel .t-Form-label {',
'    color: #333333;',
'    font-size: 15px;',
'}',
'}',
'',
'',
'/*#P16_ATENDIMENTO_RATEYO{',
'    display: flex;',
'    flex-direction: column;',
'    align-items: center;',
'    width: 250px !important;',
'    margin-top: 5px;',
'    margin-left: 10rem !important;',
'}*/',
'',
'.t-Form-inputContainer{',
'    display: flex;',
'    flex-direction: column;',
'    align-items: center;',
'}',
'',
'@media (max-width: 900px){',
'.t-Form-inputContainer {',
'    padding: -1% !important;',
'    width: 100% !important;',
'    margin-left: 0% !important;',
'    margin-top: 0% !important;',
'}',
'}',
'',
'',
'/*#P16_INDICACAO_RATEYO{',
'    display: flex;',
'    flex-direction: column;',
'    align-items: center;',
'    width: 250px !important;',
'    margin-top: 5px;',
'    margin-left: 12.4rem !important;',
'}*/',
'',
'.t-Form-itemWrapper{',
'    display: flex;',
'    flex-direction: column;',
'    align-items: center;',
'}',
'',
'',
'.style_atendimento{',
'    display: flex;',
'    flex-direction: column;',
'    align-items: center;',
'}',
'',
'#P16_ATENDIMENTO_LABEL{',
'    font-size: 15px;',
'    font-weight: bold;',
'    font-family: ''Open Sans'', sans-serif;',
'    display: flex;',
'    flex-direction: column;',
'    align-items: center;',
'}',
'',
'@media (max-width: 900px){',
'#P16_ATENDIMENTO_LABEL {',
'    font-size: 13px;',
'    /* font-weight: bold; */',
'    font-family: ''Open Sans'', sans-serif;',
'    display: flex;',
'    flex-direction: column;',
'    align-items: center;',
'    text-align: center;',
'    padding: 10px;',
'}',
'}',
'',
'',
'.style_atendimento_2{',
'    display: flex;',
'    flex-direction: column;',
'    align-items: center;',
'}',
'',
'#P16_INDICACAO_LABEL{',
'    font-size: 15px;',
'    font-weight: bold;',
'    font-family: ''Open Sans'', sans-serif;',
'    display: flex;',
'    flex-direction: column;',
'    align-items: center;',
'}',
'',
'@media (max-width: 900px){',
'#P16_INDICACAO_LABEL {',
'    font-size: 13px;',
'    /* font-weight: bold; */',
'    font-family: ''Open Sans'', sans-serif;',
'    display: flex;',
'    flex-direction: column;',
'    align-items: center;',
'    text-align: center;',
'    padding: 10px;',
'}',
'}',
'',
'',
'#P16_MOTIVO_NOTA_LABEL{',
'    display: flex;',
'    flex-direction: column;',
'    align-items: center;',
'    font-size: 14px;',
'    font-weight: bold;',
'    font-family: ''Open Sans'', sans-serif;',
'}',
'',
'@media (max-width: 900px){',
'#P16_MOTIVO_NOTA_LABEL {',
'    font-size: 13px;',
'    /* font-weight: bold; */',
'    font-family: ''Open Sans'', sans-serif;',
'    display: flex;',
'    flex-direction: column;',
'    align-items: center;',
'    text-align: center;',
'    padding: 10px;',
'}',
'}',
'',
'#REGIAO_PAI{',
'    background-color: #f6f8fa;',
'    display: flex;',
'    flex-direction: column;',
'    align-items: center;',
'}',
'',
'#regiao-fields .t-Region-bodyWrap .container{',
'    display: flex;',
'    flex-direction: column;',
'    align-items: center;',
'}',
'',
'#regiao-btn{',
'    display: flex;',
'    flex-direction: column;',
'    align-items: center;',
'    margin-top: 10%;',
'}',
'',
'#btnFinalizar{',
'    margin-bottom: 50px;',
'    font-size: 20px;',
'    font-weight: 600;',
'    width: 222px;',
'    height: 34px;',
'}',
''))
,p_step_template=>wwv_flow_imp.id(403879592100264662)
,p_page_template_options=>'#DEFAULT#'
,p_page_comment=>wwv_flow_string.join(wwv_flow_t_varchar2(
'@media (max-width: 900px){',
'.regionPai {',
'    background-color: #f2f2f2;',
'    border-radius:    8px;',
'    padding:          5%!important;',
'    width:            100%!important;',
'    margin-left:      0%!important;',
'    margin-top:       0%!important;',
'}',
'}',
'',
'.regionPai{',
'    background-color: #f2f2f2;',
'    width: 50%;',
'    margin-left: 23%;',
'    margin-top: 5%;',
'    border-radius: 8px;',
'}',
'',
'#P16_ATENDIMENTO_error{',
'    font-size: 17px;',
'    font-weight: 600;',
'    margin-left: 5px;',
'}',
'',
'#P16_INDICACAO_error{',
'    font-size: 17px;',
'    font-weight: 600;',
'    margin-left: 5px;',
'}',
'',
'#btnFinalizar{',
'    margin-top: 45px;',
'    margin-bottom: 50px;',
'    width: 185px;',
'    font-size: 20px;',
'    font-weight: 600;',
'    margin-left: 10px;',
'}',
'',
'.RegionAvaliacao {',
'    font-size: 22px;',
'    color: #333333;',
'    font-weight: 600;',
'    padding-top: 15px;',
'    margin-left: 10px;',
'}',
'',
'.TextoAvaliacao{',
'    font-size: 15px;',
'    color: #333333;',
'    font-weight: 600;',
'    padding-top: 15px;',
'    margin-left: 10px;',
'}',
'',
'@media (max-width: 500px){',
'.t-Form-fieldContainer--floatingLabel .t-Form-label {',
'    color: #333333;',
'    font-size: 11px;',
'}',
'}',
'',
'@media (min-width: 501px){',
'.t-Form-fieldContainer--floatingLabel .t-Form-label {',
'    color: #333333;',
'    font-size: 15px;',
'}',
'}',
'',
'',
'#P16_ATENDIMENTO_RATEYO{',
'    width: 250px;',
'    margin-top: 40px;',
'}',
'',
'',
'#P16_INDICACAO_RATEYO{',
'    width: 250px;',
'    margin-top: 40px;',
'}',
''))
,p_page_component_map=>'16'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(410696197684259713)
,p_plug_name=>unistr('Avalie sua experi\00EAncia!')
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--showIcon:t-Region--removeHeader:t-Region--textContent:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>20
,p_include_in_reg_disp_sel_yn=>'Y'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="regionPai" id="REGIAO_PAI">',
'',
unistr('    <div class="RegionAvaliacao"> Avalie sua experi\00EAncia! </div>'),
unistr('    <div class="TextoAvaliacao">Avaliando a sua experi\00EAncia at\00E9 o momento, em uma escala de <b>0 </b> a <b>10</b>, qual a probabilidade de voc\00EA indicar <b>nosso servi\00E7o</b> para um amigo ou familiar?</div>'),
'    <br>',
'    <!--- Notas !--->',
'    <style>',
'        .rating {',
'            display: flex;',
'            flex-direction: row;',
'            justify-content: center;',
'        }',
'',
'        .number {',
'            display: inline-block;',
'            width: 40px;',
'            height: 30px;',
'            text-align: center;',
'            line-height: 30px;',
'            border: 1px solid #ccc;',
'            margin-right: 5px;',
'            margin-bottom: 5px;',
'            cursor: pointer;',
'            border-radius: 5px;',
'            color: #fff;',
'        }',
'',
unistr('        /* Define as cores para os n\00FAmeros */'),
'        .number[data-value="0"] { background-color: #c50012; }',
'        .number[data-value="1"] { background-color: #e50021; }',
'        .number[data-value="2"] { background-color: #fd3401; }',
'        .number[data-value="3"] { background-color: #ff6403; }',
'        .number[data-value="4"] { background-color: #fbb103; }',
'        .number[data-value="5"] { background-color: #fed700; }',
'        .number[data-value="6"] { background-color: #e2ec00; }',
'        .number[data-value="7"] { background-color: #e5f702; }',
'        .number[data-value="8"] { background-color: #b7e417; }',
'        .number[data-value="9"] { background-color: #9ddc23; }',
'        .number[data-value="10"] { background-color: #34c548; }',
'    </style>',
'',
'    <script>',
'        function updateRating(value) {',
'            var numbers = document.querySelectorAll(''.number'');',
'',
'            numbers.forEach(function(number) {',
unistr('                number.style.backgroundColor = ''''; // Limpa a cor de fundo de todos os n\00FAmeros'),
'            });',
'',
'            var selectedNumber = document.querySelector(''.number[data-value="'' + value + ''"]'');',
unistr('            selectedNumber.style.backgroundColor = ''#fff''; // Define a cor de fundo para o n\00FAmero selecionado'),
'',
unistr('            // Atualiza o valor do item da p\00E1gina'),
'            $s(''P16_RATING'', value); ',
'        }',
'    </script>',
'',
'    <div class="rating">',
'        <span class="number" data-value="0" onclick="updateRating(0);">0</span>',
'        <span class="number" data-value="1" onclick="updateRating(1);">1</span>',
'        <span class="number" data-value="2" onclick="updateRating(2);">2</span>',
'        <span class="number" data-value="3" onclick="updateRating(3);">3</span>',
'        <span class="number" data-value="4" onclick="updateRating(4);">4</span>',
'        <span class="number" data-value="5" onclick="updateRating(5);">5</span>',
'        <span class="number" data-value="6" onclick="updateRating(6);">6</span>',
'        <span class="number" data-value="7" onclick="updateRating(7);">7</span>',
'        <span class="number" data-value="8" onclick="updateRating(8);">8</span>',
'        <span class="number" data-value="9" onclick="updateRating(9);">9</span>',
'        <span class="number" data-value="10" onclick="updateRating(10);">10</span>',
'    </div>',
'</div>    '))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(410695994596259711)
,p_plug_name=>'Fields'
,p_region_name=>'regiao-fields'
,p_parent_plug_id=>wwv_flow_imp.id(410696197684259713)
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--removeHeader:t-Region--textContent:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>30
,p_plug_display_point=>'SUB_REGIONS'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(204340012987001126)
,p_plug_name=>'button'
,p_region_name=>'regiao-btn'
,p_parent_plug_id=>wwv_flow_imp.id(410695994596259711)
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(401048254937715723)
,p_plug_display_sequence=>60
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(410696358870259715)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(204340012987001126)
,p_button_name=>'BTN_FINALIZAR'
,p_button_static_id=>'btnFinalizar'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_imp.id(401137767114715783)
,p_button_image_alt=>'Finalizar'
,p_grid_new_row=>'Y'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(410697072079259722)
,p_branch_name=>'BTN_FINALIZAR'
,p_branch_action=>'f?p=&APP_ID.:6:&SESSION.::&DEBUG.:6::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_when_button_id=>wwv_flow_imp.id(410696358870259715)
,p_branch_sequence=>10
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(183260076069601730)
,p_name=>'P16_MOTIVO_NOTA'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(410695994596259711)
,p_prompt=>'Gostaria de nos dizer o motivo de sua nota? Pode nos contar abaixo!'
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>100
,p_cHeight=>3
,p_tag_css_classes=>'input-motivo-style'
,p_grid_column_css_classes=>'style-motivo'
,p_field_template=>wwv_flow_imp.id(401136623207715780)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'N',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(183260195082601731)
,p_name=>'P16_RATING'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(410695994596259711)
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(410696067805259712)
,p_name=>'P16_ATENDIMENTO'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(410695994596259711)
,p_prompt=>unistr('J\00E1 conversou com nossa central de atendimento? Como foi sua experi\00EAncia?')
,p_display_as=>'PLUGIN_LAURESTON.STARRATING'
,p_grid_column_css_classes=>'style_atendimento'
,p_field_template=>wwv_flow_imp.id(401136623207715780)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'attribute_01', '50',
  'attribute_04', '5',
  'attribute_06', 'FULL_STAR',
  'attribute_08', 'N',
  'attribute_09', '#FDDC04',
  'attribute_10', '#FDDC04',
  'attribute_11', 'RANGE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(410696290789259714)
,p_name=>'P16_INDICACAO'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(410695994596259711)
,p_prompt=>unistr('J\00E1 utilizou atendimentos presenciais? Como foi sua experi\00EAncia?')
,p_display_as=>'PLUGIN_LAURESTON.STARRATING'
,p_grid_column_css_classes=>'style_atendimento_2'
,p_field_template=>wwv_flow_imp.id(401136623207715780)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'attribute_01', '50',
  'attribute_04', '5',
  'attribute_06', 'FULL_STAR',
  'attribute_08', 'N',
  'attribute_09', '#FDDC04',
  'attribute_10', '#FDDC04',
  'attribute_11', 'RANGE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(410696928454259720)
,p_name=>'P16_ID_AGENDAMENTO_TELECONSULTA'
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_imp.id(410695994596259711)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(410696658117259718)
,p_validation_name=>'VLD_ATENDIMENTO'
,p_validation_sequence=>10
,p_validation=>'P16_ATENDIMENTO'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>unistr('Preencha o n\00EDvel de avalia\00E7\00E3o para o atendimento.')
,p_always_execute=>'Y'
,p_when_button_pressed=>wwv_flow_imp.id(410696358870259715)
,p_associated_item=>wwv_flow_imp.id(410696067805259712)
,p_error_display_location=>'INLINE_WITH_FIELD'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(410696845078259719)
,p_validation_name=>'VLD_INDICACAO'
,p_validation_sequence=>20
,p_validation=>'P16_INDICACAO'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>unistr('Preencha se voc\00EA indicaria para amigos e familiares.')
,p_always_execute=>'Y'
,p_when_button_pressed=>wwv_flow_imp.id(410696358870259715)
,p_associated_item=>wwv_flow_imp.id(410696290789259714)
,p_error_display_location=>'INLINE_WITH_FIELD'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(410720365092744761)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'PRC_FINALIZAR'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'PKG_TELECONSULTA.PRC_AVALIACAO_TELECONSULTA(:P16_ID_AGENDAMENTO_TELECONSULTA,',
'                                             :P16_ATENDIMENTO,',
'                                             :P16_INDICACAO,',
'                                             :P16_RATING,',
'                                             :P16_MOTIVO_NOTA);',
'',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(410696358870259715)
,p_process_success_message=>unistr('Obrigado por utilizar nossos servi\00E7os')
,p_internal_uid=>291587931889702578
);
wwv_flow_imp.component_end;
end;
/
