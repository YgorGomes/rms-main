prompt --application/pages/page_00066
begin
--   Manifest
--     PAGE: 00066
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
 p_id=>66
,p_name=>'Termo de Consentimento Livre e Esclarecido'
,p_alias=>'TERMO-DE-CONSENTIMENTO-LIVRE-ESCLARECIDO'
,p_page_mode=>'MODAL'
,p_autocomplete_on_off=>'OFF'
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
unistr('/* CSS para ajustar o t\00EDtulo da p\00E1gina modal pelo ID */'),
'',
'#titulo-responsivo {',
'    font-size: 2vw; /* Tamanho da fonte responsivo */',
'    white-space: normal; /* Permitir quebra de linha */',
unistr('    word-wrap: break-word; /* Quebra de palavra se necess\00E1rio */'),
'    text-align: center; /* Centralizar texto */',
'    font-weight: bold;',
'}',
'',
unistr('/* Ajuste adicional para telas com largura m\00E1xima de 375px */'),
'@media (max-width: 670px) {',
'    #titulo-responsivo {',
'        font-size: 4vw; /* Aumentar a fonte em telas menores */',
'    }',
'}',
''))
,p_step_template=>wwv_flow_imp.id(251255879017003865)
,p_page_template_options=>'#DEFAULT#'
,p_dialog_height=>'1000'
,p_dialog_width=>'1000'
,p_page_component_map=>'10'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(246326550143347408)
,p_plug_name=>'Termo'
,p_region_template_options=>'#DEFAULT#:t-Region--removeHeader:t-Region--textContent:t-Region--scrollBody:margin-left-md:margin-right-md'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>20
,p_include_in_reg_disp_sel_yn=>'Y'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'htp.p(',
'''',
'<h1 id="titulo-responsivo">',
'  Termo de Consentimento Livre e Esclarecido',
'</h1>',
'',
'',
'<div style="height:auto; max-width:900px;">',
'',
unistr('<p style="text-align:justify"><span style="font-size:11.0pt"><b>Dados para Consulta: REDE MAIS SAUDE LTDA.</b> sociedade empres\00E1ria inscrita no CNPJ sob o n\00BA 16.626.630/0001-06, com sede na Cidade de S\00E3o Paulo, Estado de S\00E3o Paulo, na Av. das Na\00E7\00F5es ')
||unistr('Unidas, 10.989, 2\00BA Andar, Vila Ol\00EDmpia, CEP: 04578-000.<o:p></o:p></span></p>'),
'',
unistr('<p style="text-align:justify"><span style="font-size:11.0pt">Este documento visa registrar a manifesta\00E7\00E3o livre, informada e inequ\00EDvoca pela qual o <b>TITULAR</b> de dados pessoais ou respons\00E1vel legal concorda com o tratamento de seus dados para fin')
||unistr('alidade espec\00EDfica em conformidade com a LGPD \2013 Lei Geral de Prote\00E7\00E3o de Dados Pessoais (Lei n\00BA 13.709/2018). Tamb\00E9m aborda os principais pontos relacionados ao teleatendimento, teleorienta\00E7\00E3o e teleconsulta, cujos atendimentos ocorrem de forma remot')
||unistr('a, conforme a Resolu\00E7\00E3o n.\00BA 2314/2022 do Conselho Federal de Medicina (CFM).<o:p></o:p></span></p>'),
'',
'<p style="text-align:justify"><strong>TRATAMENTO DOS DADOS PESSOAIS</strong><br>',
unistr('<span style="font-size:11.0pt">O <b>TITULAR</b> consente que a <b>REDE MAIS SA\00DADE</b> trate seus dados pessoais para as seguintes opera\00E7\00F5es: coleta, produ\00E7\00E3o, recep\00E7\00E3o, classifica\00E7\00E3o, utiliza\00E7\00E3o, acesso, reprodu\00E7\00E3o, transmiss\00E3o, distribui\00E7\00E3o, process')
||unistr('amento, armazenamento, elimina\00E7\00E3o, modifica\00E7\00E3o, comunica\00E7\00E3o, transfer\00EAncia, difus\00E3o ou extra\00E7\00E3o.<o:p></o:p></span></p>'),
'',
unistr('<p style="text-align:justify"><strong>Finalidade Espec\00EDfica do Tratamento</strong><br>'),
unistr('<span style="font-size:11.0pt">O tratamento dos dados ser\00E1 restrito ao estritamente necess\00E1rio para alcan\00E7ar os objetivos informados para o atendimento, bem como para cumprimento das legisla\00E7\00F5es vigentes. Ser\00E3o coletados dados para fins de cadastro, ')
||unistr('registro de anamnese, prontu\00E1rio m\00E9dico, relat\00F3rio m\00E9dico, armazenamento de laudos de exames laboratoriais, registro para teleconsulta, prescri\00E7\00E3o de receitu\00E1rio digital, registro na plataforma de telemedicina e servi\00E7o de concierge para apoio.<o:p><')
||'/o:p></span></p>',
'',
unistr('<p style="text-align:justify"><strong>Tratamento de Dados de Crian\00E7as ou Adolescentes</strong><br>'),
unistr('<span style="font-size:11.0pt">O genitor, genitora ou respons\00E1vel legal da crian\00E7a ou adolescente, identificado como \201Ctitular dos dados pessoais\201D, concorda com o tratamento dos dados pessoais da crian\00E7a ou adolescente para finalidade espec\00EDfica confo')
||unistr('rme exposto neste Termo. Os tratamentos dos dados pessoais da crian\00E7a ou adolescente ocorrer\00E3o com observ\00E2ncia ao seu melhor interesse, garantindo a necess\00E1ria prote\00E7\00E3o integral assegurada pela LGPD e pela Lei n\00BA 8.060/1990 (Estatuto da Crian\00E7a e do ')
||unistr('Adolescente \2013 \201CECA\201D).<o:p></o:p></span></p>'),
'',
unistr('<p style="text-align:justify"><strong>Dura\00E7\00E3o do Tratamento</strong><br>'),
unistr('<span style="font-size:11.0pt">Os dados ser\00E3o arquivados conforme o per\00EDodo obrigat\00F3rio pela legisla\00E7\00E3o do CFM, garantindo a manuten\00E7\00E3o de anamnese, hist\00F3rico e orienta\00E7\00E3o no prontu\00E1rio m\00E9dico.<o:p></o:p></span></p>'),
'',
'<p style="text-align:justify"><strong>Compartilhamento de Dados</strong><br>',
unistr('<span style="font-size:11.0pt">Os dados ser\00E3o compartilhados por meio digital com empresas (laborat\00F3rios, conv\00EAnios m\00E9dicos, empresas parceiras) que realizam laudos de exames laboratoriais e de imagens, armazenamento, processamento, fisiologia do exe')
||unistr('rc\00EDcio, radiologia, plataforma de telemedicina, receitu\00E1rio m\00E9dico, tratamento ou outros servi\00E7os integrados de sa\00FAde.<o:p></o:p></span></p>'),
'',
unistr('<p style="text-align:justify"><strong>Medidas de Seguran\00E7a da Informa\00E7\00E3o</strong><br>'),
unistr('<span style="font-size:11.0pt">Os dados ser\00E3o mantidos em ambientes controlados, armazenados com o uso de medidas de seguran\00E7a f\00EDsicas, l\00F3gicas, t\00E9cnicas e organizacionais, e ser\00E3o acessados somente pelos profissionais que efetivamente necessitarem e')
||unistr(' tiverem autoriza\00E7\00E3o para tanto.<o:p></o:p></span></p>'),
'',
unistr('<p style="text-align:justify"><strong>Legisla\00E7\00E3o Pertinente e Setorial Aplic\00E1vel</strong></p>'),
'<ul style="font-size:11.0pt">',
unistr('  <li>Lei Geral de Prote\00E7\00E3o de Dados Pessoais (LGPD)</li>'),
unistr('  <li>C\00F3digo Civil</li>'),
unistr('  <li>Estatuto da Crian\00E7a e do Adolescente (ECA)</li>'),
unistr('  <li>Outras legisla\00E7\00F5es aplic\00E1veis</li>'),
'</ul>',
'',
unistr('<p style="text-align:justify"><strong>Revoga\00E7\00E3o do Consentimento</strong></p>'),
'<ul style="font-size:11.0pt">',
unistr('  <li>O titular ou seu respons\00E1vel legal poder\00E1 revogar o consentimento dado, sendo informado de que a revoga\00E7\00E3o poder\00E1 impossibilitar a presta\00E7\00E3o dos servi\00E7os indicados neste documento.</li>'),
unistr('      A revoga\00E7\00E3o poder\00E1 ser parcial quando amparada por legisla\00E7\00F5es vigentes.'),
'</ul>',
'',
unistr('<p style="text-align:justify"><strong>Informa\00E7\00F5es sobre Teleatendimento, Teleorienta\00E7\00E3o e Teleconsulta</strong></p>'),
'<ul style="font-size:11.0pt">',
unistr('  <li>A Resolu\00E7\00E3o n.\00BA 2314/2022 do Conselho Federal de Medicina (CFM) regula a telemedicina.</li>'),
unistr('  <li>A Lei 14.510 de 27 de dezembro de 2022 autoriza a pr\00E1tica da telessa\00FAde em todo o Brasil.</li>'),
unistr('  <li>A consulta ser\00E1 feita pela plataforma de Telessa\00FAde da <b>REDE MAIS SA\00DADE</b>, com os dados armazenados em prontu\00E1rio m\00E9dico conforme as regras do CFM.</li>'),
unistr('  <li>A consulta \00E9 individual e n\00E3o garante atendimento em hor\00E1rios n\00E3o combinados.</li>'),
unistr('  <li>O atendimento a dist\00E2ncia \00E9 limitado, pois n\00E3o permite exame f\00EDsico presencial. \00C9 importante fornecer todas as informa\00E7\00F5es relevantes sobre sua sa\00FAde.</li>'),
unistr('  <li>O m\00E9dico pode pedir exames complementares para ajudar no diagn\00F3stico.</li>'),
unistr('  <li>O m\00E9dico pode interromper a teleconsulta e encaminhar para atendimento presencial ou de emerg\00EAncia para garantir sua seguran\00E7a.</li>'),
unistr('  <li>O m\00E9dico deve registrar um prontu\00E1rio com os dados cl\00EDnicos necess\00E1rios para o acompanhamento do caso.</li>'),
unistr('  <li>Receitas, relat\00F3rios e atestados m\00E9dicos a dist\00E2ncia s\00E3o v\00E1lidos em meio eletr\00F4nico conforme a Portaria do Minist\00E9rio da Sa\00FAde n.\00BA 467 de 20 de mar\00E7o de 2020.</li>'),
unistr('  <li>Seu e-mail e telefone ser\00E3o usados para enviar o link da teleconsulta com as devidas precau\00E7\00F5es para seguran\00E7a dos dados.</li>'),
'</ul>',
'',
unistr('<p style="text-align:justify"><strong>Limita\00E7\00F5es da Telemedicina</strong></p>'),
'<ul style="font-size:11.0pt">',
unistr('  <li>A telemedicina tem limita\00E7\00F5es devido \00E0 impossibilidade de exame m\00E9dico presencial. Em alguns casos, pode ser necess\00E1rio usar v\00EDdeo e/ou fotos.</li>'),
unistr('  <li>Pode haver perda de conex\00E3o durante a teleconsulta, necessidade de nova conex\00E3o, varia\00E7\00E3o na qualidade da conex\00E3o e risco de vazamento de dados pela internet.</li>'),
unistr('  <li>A privacidade ser\00E1 mantida e todas as informa\00E7\00F5es sens\00EDveis ser\00E3o preservadas por meio do sigilo.</li>'),
unistr('  <li>A <b>REDE MAIS SA\00DADE</b> manter\00E1 a confidencialidade das imagens, dados, di\00E1logos, orienta\00E7\00F5es, prescri\00E7\00F5es e de todo o conte\00FAdo relacionado \00E0 telemedicina.</li>'),
unistr('  <li>N\00E3o \00E9 permitido gravar, fotografar ou editar qualquer momento do teleatendimento.</li>'),
'</ul>',
'',
unistr('<p style="text-align:justify"><strong>Atendimento Psicol\00F3gico</strong><br>'),
unistr('<span style="font-size:11.0pt">O atendimento psicol\00F3gico por teleconsulta segue as normas do Conselho Federal de Psicologia (CFP) e pode ser usado para avalia\00E7\00E3o, psicoterapia e/ou orienta\00E7\00E3o. O psic\00F3logo pode interromper o atendimento se a privacida')
||'de e a confidencialidade forem violadas.<o:p></o:p></span></p>',
'',
unistr('<p style="text-align:justify"><strong>Para Pacientes com Conv\00EAnios</strong><br>'),
unistr('<span style="font-size:11.0pt">Os servi\00E7os de telemedicina ser\00E3o pagos conforme acordo entre m\00E9dico, institui\00E7\00E3o e operadora.<o:p></o:p></span></p>'),
'',
'<p style="text-align:justify"><strong>Para Pacientes Particulares</strong><br>',
unistr('<span style="font-size:11.0pt">O pre\00E7o da teleconsulta ser\00E1 informado no momento da contrata\00E7\00E3o e a <b>REDE MAIS SA\00DADE</b> \00E9 respons\00E1vel pela emiss\00E3o do recibo/nota fiscal.<o:p></o:p></span></p>'),
'',
'<p style="text-align:justify"><strong>Direitos dos Titulares dos Dados</strong></p>',
'<span style="font-size:11.0pt">De acordo com a LGPD (Artigo 18), o titular dos dados possui os seguintes direitos:<o:p></o:p></span></p>',
'<ul style="font-size:11.0pt">',
'  <li>Acesso aos dados pessoais</li>',
unistr('  <li>Corre\00E7\00E3o de dados incompletos, inexatos ou desatualizados</li>'),
unistr('  <li>Anonimiza\00E7\00E3o, bloqueio ou elimina\00E7\00E3o de dados desnecess\00E1rios, excessivos ou tratados em desconformidade com a LGPD</li>'),
unistr('  <li>Portabilidade dos dados a outro fornecedor de servi\00E7o ou produto</li>'),
unistr('  <li>Elimina\00E7\00E3o dos dados pessoais tratados com o consentimento do titular</li>'),
unistr('  <li>Informa\00E7\00E3o sobre o compartilhamento de dados com entidades p\00FAblicas e privadas</li>'),
unistr('  <li>Revoga\00E7\00E3o do consentimento</li>'),
'</ul>',
'',
unistr('<p style="text-align:justify"><strong>AUTORIZA\00C7\00C3O</strong><br>'),
unistr('<span style="font-size:11.0pt">Autorizo a realiza\00E7\00E3o do teleatendimento, teleorienta\00E7\00E3o e teleconsulta, conforme descrito acima, e o uso dos meus dados, conforme necess\00E1rio.<o:p></o:p></span></p>'),
'',
'</div>''',
');',
''))
,p_plug_source_type=>'NATIVE_PLSQL'
,p_plug_comment=>wwv_flow_string.join(wwv_flow_t_varchar2(
'Termo antigo: demanda https://app.clickup.com/t/86a3paa2n',
'',
'titulo style: style="text-align: center; font-size: 2vw; white-space: normal; word-wrap: break-word; font-weight: bold;"',
'',
'htp.p(',
'''<div style="height:auto; max-width:900px;">',
'',
'<p align=center style="text-align:center"><strong><u><span style="font-size:',
'11.0pt;font-weight:normal">Termo de Consentimento para Tratamento de Dados<o:p></o:p></span></u></strong></p>',
'',
'<p style="text-align:justify"><span style="font-size:11.0pt">Por conta da nova <u>Lei',
unistr('Geral de Prote\00E7\00E3o de Dados (Lei 13.709/2018)</u> ou <u>LGPD</u>, que tem como'),
unistr('objetivo refor\00E7ar a responsabilidade e a transpar\00EAncia no tratamento dos seus'),
unistr('dados pessoais <br/>(nome completo, endere\00E7o, localiza\00E7\00E3o, hist\00F3rico de navega\00E7\00E3o na'),
unistr('internet <span class=SpellE>etc</span>), assim como os seus dados de sa\00FAde'),
unistr('(dados sens\00EDveis), e tamb\00E9m no desempenho do nosso papel, gostar\00EDamos <br/> de pedir'),
unistr('o seu consentimento para armazen\00E1-los e utiliz\00E1-los (os seus dados) com toda'),
unistr('seguran\00E7a e privacidade.<o:p></o:p></span></p>'),
'',
'<p style="text-align:justify"><span style="font-size:11.0pt">Termos o',
unistr('conhecimento de como podemos melhor lhe atender no tratamento dos seus dados, \00E9'),
unistr('muito importante para n\00F3s. Para isso \00E9 necess\00E1rio que d\00EA o aceite ao <b'),
'style="mso-bidi-font-weight:normal"><span style="color:#2E74B5;mso-themecolor:',
'accent1;mso-themeshade:191">Termo de Consentimento para Tratamento de Dados</span></b>. <br/>',
unistr('Ele sinaliza que voc\00EA concorda com tratamento seguro e respons\00E1vel de suas'),
unistr('informa\00E7\00F5es, al\00E9m de pressupor o conhecimento sobre as pr\00E1ticas estipuladas na <b'),
'style="mso-bidi-font-weight:normal"><span style="color:#2E74B5;mso-themecolor:',
unistr('accent1;mso-themeshade:191">Pol\00EDtica de Privacidade</span></b>.<o:p></o:p></span></p>'),
'',
unistr('<p style="text-align:justify"><span style="font-size:11.0pt">Ent\00E3o, para que possamos dar '),
unistr('continuidade \00E0 presta\00E7\00E3o de nossos servi\00E7os, e ao tratamento de seus dados,'),
' assinale abaixo o seu consentimento.<o:p></o:p></span></p>',
'',
unistr('<p style="text-align:justify"><span style="font-size:11.0pt">A concord\00E2ncia com'),
unistr('o termo permitir\00E1 manter a privacidade dos seus dados e continuar assegurando'),
unistr('os benef\00EDcios do desenvolvimento de novas formas de tratamento, <br/> melhoria da'),
unistr('qualidade do servi\00E7o e garantia da seguran\00E7a, que dependem do uso e tratamento'),
'dos seus dados.&nbsp;<o:p></o:p></span></p>',
'',
'<p style="text-align:justify"><span style="font-size:11.0pt">Ressaltamos',
unistr('que \00E9 poss\00EDvel retirar, a qualquer tempo, o seu consentimento para o tratamento'),
unistr('dos dados nas finalidades referidas neste Instrumento, que passar\00E1 a valer a'),
unistr('partir da data desta altera\00E7\00E3o. <br/>Tamb\00E9m ser\00E1 poss\00EDvel solicitar o acesso aos'),
unistr('seus dados pessoais, bem como a sua retifica\00E7\00E3o, elimina\00E7\00E3o, limita\00E7\00E3o do seu'),
unistr('tratamento atrav\00E9s do site: <span style="color:red"> ''|| PKG_RMS_UTIL .FNC_RETORNA_PARAMETRO_CUSTOMIZACAO_CLIENTE (:GLOBAL_ID_CLIENTE_CONTRATO, ''URL_FORM_LGPD'') ||'),
'''</span><o:p></o:p></span></p>',
'</div>''',
');'))
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(246326692711347410)
,p_plug_name=>unistr('Bot\00F5es')
,p_parent_plug_id=>wwv_flow_imp.id(246326550143347408)
,p_region_template_options=>'#DEFAULT#:t-Region--removeHeader:t-Region--textContent:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>10
,p_plug_display_point=>'SUB_REGIONS'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(178105526414457865)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(246326692711347410)
,p_button_name=>'ok'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--large:t-Button--danger:t-Button--iconRight:t-Button--hoverIconPush:t-Button--stretch:t-Button--gapTop:t-Button--gapBottom'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'Estou de acordo'
,p_icon_css_classes=>'fa-check'
,p_grid_new_row=>'Y'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(178106373570457906)
,p_branch_name=>'RTN_HOME'
,p_branch_action=>'f?p=&APP_ID.:6:&SESSION.::&DEBUG.:::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>10
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(178105926246457902)
,p_process_sequence=>10
,p_process_point=>'ON_SUBMIT_BEFORE_COMPUTATION'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'PRC_CLIENTE_ACEITE'
,p_process_sql_clob=>'PKG_RMS_CLIENTE.PRC_BENE_ACEITE_TERMO (:GLOBAL_ID_CLIENTE_BENEFICIARIO);'
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(178105526414457865)
,p_internal_uid=>58973493043415719
);
wwv_flow_imp.component_end;
end;
/
