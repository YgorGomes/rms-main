prompt --application/pages/page_00121
begin
--   Manifest
--     PAGE: 00121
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
 p_id=>121
,p_name=>'Assistencia Maternidade'
,p_alias=>'ASSISTENCIA-MATERNIDADE'
,p_page_mode=>'MODAL'
,p_step_title=>'Assistencia Maternidade'
,p_warn_on_unsaved_changes=>'N'
,p_autocomplete_on_off=>'OFF'
,p_javascript_code=>wwv_flow_string.join(wwv_flow_t_varchar2(
'function BtnWhats(){',
unistr(' var URL = "https://wa.me/5511915510545?text=Ol\00E1";'),
' var win = window.open(URL, "_blank");',
'};',
''))
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
' ',
unistr('/* Bot\00E3o Telefone */'),
' #btnTelefone, #BtnWhatsApp, #BtnVideoChamada {',
'     margin-right: 8%;',
'     margin-top: 3%;',
'     width: 100%;',
'     max-width: 200px;',
unistr('    /* Limita a largura m\00E1xima para bot\00F5es */'),
'     height: auto;',
'}',
unistr('/* SubT\00EDtulo Responsivo */'),
'#subTitle_heading {',
'    text-align: center;',
'    padding: 1.2rem;',
'     width: 100%; /* Garante que o elemento ocupe toda a largura */',
'    margin: 0 auto; /* Centraliza o elemento na tela */',
'}',
'',
'.t-Region-headerItems--title {',
'    flex-grow: 1;',
'    /* flex-shrink: 0; */',
'    flex-basis: auto;',
'    text-align: left;',
'    padding: 1.2rem;',
'    display: flex;',
'    align-items: center;',
'}',
'/* Texto centralizado */',
'  .centered-text {',
'     text-align: center;',
'} ',
'',
'',
'.t-Region-title {',
'    text-align: center;',
'}',
unistr('/* Bot\00E3o "N\00E3o" */'),
' #btn_nao, #btn_sim {',
'     width: 100%;',
unistr('    /* Ocupa toda a largura dispon\00EDvel */'),
'     max-width: 33rem;',
'     height: 6rem;',
'     font-size: 20px;',
'     margin-left: auto;',
'     margin-right: auto;',
'     display: block;',
'}',
'',
'@media (max-width: 768px) {',
'    #btn_nao, #btn_sim {',
'        max-width: 100%; /* Ocupa toda a largura */',
unistr('        margin-bottom: 1rem; /* Espa\00E7amento entre os bot\00F5es */'),
'    }',
'}',
'/* Estilos para o CardView */',
' .a-CardView-fullLink, .a-CardView {',
'     border-radius: 10px !important;',
'}',
'/* Estilos do texto no Card */',
' .t-texto-card {',
'     color: #ce1d1d !important;',
'     font-family: ''Ubuntu'', sans-serif !important;',
'     font-weight: 700 !important;',
'}',
unistr('/* Tamanho do t\00EDtulo em telas maiores */'),
' @media (min-width: 930px) {',
'     h3 {',
'         font-family: ''Montserrat'', sans-serif;',
'         font-size: 16px;',
'         font-weight: 700;',
'         text-align: left;',
'       //  margin-left: 35%;',
'         margin-right: 30%;',
'    }',
'}',
unistr('/* Tamanho do t\00EDtulo em telas menores */'),
' @media (max-width: 929px) {',
'     h3 {',
'         font-family: ''Montserrat'', sans-serif;',
'         font-size: 16px;',
'         font-weight: 700;',
'         text-align: left;',
'         margin-left: 10%;',
'         margin-right: 10%;',
'        /* Garante margem em ambos os lados */',
'    }',
'}',
'/* Tamanho de texto ajustado */',
' h4, h5 {',
'     font-family: ''Montserrat'', sans-serif;',
'     font-size: 16px;',
'     margin-bottom: -10px;',
'     margin-top: 20px;',
'     margin-left: 10%;',
'     text-decoration: underline black;',
'}',
' h5 {',
'     font-size: 15px;',
'     margin-left: 10%;',
'}',
'/* Ajustes do modal */',
' .modal-dialog {',
'     max-width: 90%;',
'     margin: 1.75rem auto;',
'}',
' .modal-content {',
'     padding: 15px;',
'     border-radius: 8px;',
'}',
'/* Responsividade para telas menores */',
' @media (max-width: 768px) {',
'     #btnTelefone, #BtnWhatsApp, #BtnVideoChamada {',
'         width: 90%;',
'         margin: 10px auto;',
'    }',
'     #subTitle_heading {',
'        width: 228px;',
'        text-align: center',
'    }',
'',
'     h3 {',
'         margin-left: 5%;',
'         margin-right: 5%;',
'    }',
'     h4, h5 {',
'         margin-left: 5%;',
'    }',
'     .modal-dialog {',
'         max-width: 95%;',
'    }',
'     .modal-content {',
'         padding: 10px;',
'    }',
'}',
'',
'',
'/* .t-Region-headerItems--title {',
'    flex-grow: 1;',
'    /* flex-shrink: 0; */',
'    /* flex-basis: auto;',
'    text-align: left;',
'    padding: 1.2rem;',
'    display: flex;',
'    align-items: center;',
'} */ ',
'',
'',
unistr('/* ``` ### Principais altera\00E7\00F5es: 1. **Bot\00F5es (`#btnTelefone`, `#BtnWhatsApp`, `#BtnVideoChamada`)** *'),
'',
'/* CSS */',
'body {',
'            font-family: ''Inter'', sans-serif;',
'        }',
'        .bg-gradient-custom {',
'            background: linear-gradient(135deg, #fecaca, #fca5a5); /* Tom de vermelho claro */',
'        }',
'        .text-custom-dark {',
'            color: #000000; /* Preto */',
'        }',
'        .text-custom-light {',
'            color: #000000;  /* Preto */',
'        }',
'        .bg-card-custom {',
'            background-color: #fff; /* Branco */',
'        }',
'        .btn-primary-custom {',
'            background: linear-gradient(90deg, #ef4444, #dc2626); /* Tom de vermelho */',
'            color: white;',
'            padding: 1rem 2rem;',
'            border-radius: 0.5rem;',
'            font-weight: 600;',
'            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);',
'            transition: all 0.3s ease;',
'        }',
'        .btn-primary-custom:hover {',
'            background: linear-gradient(90deg, #c81e1e, #b11515);  /* Tom de vermelho mais escuro */',
'             box-shadow: 0 6px 8px rgba(0, 0, 0, 0.15);',
'            transform: translateY(-2px);',
'        }',
'        .btn-primary-custom:active{',
'             box-shadow: 0 2px 4px rgba(0, 0, 0, 0.15);',
'             transform: translateY(0);',
'        }',
'        .text-red{',
'            color: #ef4444;',
'        }'))
,p_step_template=>wwv_flow_imp.id(251255879017003865)
,p_page_template_options=>'#DEFAULT#'
,p_page_component_map=>'11'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(619889087571582938)
,p_plug_name=>unistr('Assist\00EAncia Maternidade')
,p_region_name=>'RegionOrientacaoSaude'
,p_region_template_options=>'#DEFAULT#:t-Region--stacked:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>20
,p_location=>null
,p_ai_enabled=>false
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'TEXT',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(258255500982698547)
,p_plug_name=>'buttons'
,p_parent_plug_id=>wwv_flow_imp.id(619889087571582938)
,p_plug_display_sequence=>40
,p_plug_display_point=>'SUB_REGIONS'
,p_location=>null
,p_ai_enabled=>false
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(618432551328741772)
,p_plug_name=>'Body'
,p_parent_plug_id=>wwv_flow_imp.id(619889087571582938)
,p_region_template_options=>'#DEFAULT#:t-Region--removeHeader:t-Region--textContent:t-Region--scrollBody:margin-top-md'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>20
,p_plug_display_point=>'SUB_REGIONS'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<body class="bg-gradient-custom flex justify-center items-center min-h-screen p-4">',
'    <div class="bg-card-custom rounded-lg shadow-xl p-6 w-full max-w-md">',
'        <div class="flex justify-center mb-4" style="text-align: center;">',
'            <img src="https://img.freepik.com/vetores-gratis/ilustracao-do-conceito-de-protecao-familiar_114360-21637.jpg?t=st=1746711943~exp=1746715543~hmac=60313acf712b225109a0f98527b660cfb65600156c58325a775a972e27dec001&w=826" style="width: 232px;'
||'" alt="Maternidade" class="rounded-full w-32 h-32 object-cover">',
'        </div>',
unistr('        <!-- <h1 class="text-2xl font-semibold text-red mb-4 text-left">Assist\00EAncia Maternidade</h1> -->'),
'        <p class="text-custom-light mb-6 text-sm text-left">',
unistr('            Orienta\00E7\00E3o e ferramentas para m\00E3es, pais e respons\00E1veis em decis\00F5es sobre cuidado, cria\00E7\00E3o e prote\00E7\00E3o infantil.'),
'        </p>',
'',
unistr('        <h2 class="text-lg font-semibold text-red mb-2 text-left">Servi\00E7os:</h2>'),
'        <ul class="list-disc list-inside text-custom-light mb-4 text-sm text-left">',
unistr('            <li>Orienta\00E7\00E3o via Chat WhatsApp</li>'),
unistr('            <li>Orienta\00E7\00E3o Online por V\00EDdeo</li>'),
'        </ul>',
'',
unistr('        <h2 class="text-lg font-semibold text-red mb-2 text-left">P\00FAblico-Alvo:</h2>'),
'        <p class="text-custom-light mb-4 font-semibold text-sm text-left">',
unistr('            M\00E3es, pais e respons\00E1veis por crian\00E7as de at\00E9 6 anos e 11 meses.'),
'        </p>',
'&nbsp',
'&nbsp',
'    </div>',
'</body>'))
,p_ai_enabled=>false
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(145621096291263896)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(258255500982698547)
,p_button_name=>'BTN_CONTATO'
,p_button_static_id=>'btn_nao'
,p_button_action=>'REDIRECT_URL'
,p_button_template_options=>'#DEFAULT#:t-Button--large:t-Button--stretch'
,p_button_template_id=>wwv_flow_imp.id(401137767114715783)
,p_button_image_alt=>'Entrar em contato agora'
,p_button_redirect_url=>'javascript:BtnWhats()'
,p_button_condition_type=>'NEVER'
,p_grid_new_row=>'Y'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(286917155738641911)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(258255500982698547)
,p_button_name=>'BTN_CONTATO_1'
,p_button_static_id=>'btn_nao'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--large:t-Button--stretch'
,p_button_template_id=>wwv_flow_imp.id(401137767114715783)
,p_button_image_alt=>'Entrar em contato agora'
,p_grid_new_row=>'Y'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(286917263220641912)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'PRC_ENVIA_CY_ASSIST'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'  V_QTD NUMBER;',
'BEGIN',
'  --',
'  SELECT COUNT(1)',
'    INTO V_QTD',
'    FROM RMS_CLIENTE_BENEFICIARIO_CY_ASSYST ASSIST',
'   WHERE STATUS = ''ativo''',
'    and produto = ''mae_2''',
'    AND ID_CLIENTE_BENEFICIARIO = :GLOBAL_ID_CLIENTE_BENEFICIARIO ; ',
'  ',
'  IF V_QTD = 0 THEN',
'    PKG_INTEGRACOES_CY_ASSIST.PRC_ADESAO_BENEFICIARIO(P_ID_BENEFICIARIO => :GLOBAL_ID_CLIENTE_BENEFICIARIO,',
'                                                      P_PRODUTO         => ''mae_2'');',
'  END IF;',
'',
unistr('  apex_util.redirect_url(''javascript:window.open(''''https://wa.me/5511915510545?text=Ol\00E1'''', ''''_blank'''');'');'),
'',
'',
'  --',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>167784830017599729
);
wwv_flow_imp.component_end;
end;
/
