prompt --application/pages/page_00077
begin
--   Manifest
--     PAGE: 00077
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
 p_id=>77
,p_name=>'PNB-PORTAL-BENE-LOGIN'
,p_alias=>'PNB-PORTAL-BENE-LOGIN'
,p_step_title=>'Login PNB'
,p_warn_on_unsaved_changes=>'N'
,p_autocomplete_on_off=>'OFF'
,p_html_page_header=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<!doctype html>',
'<html lang="pt-BR">',
'',
'    <head>',
'    <title>Login</title>',
'    <!-- Required meta tags -->',
'    <meta charset="utf-8">',
'    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=yes">',
'',
'    <!-- Bootstrap CSS -->',
'    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/css/bootstrap.min.css" integrity="sha384-ggOyR0iXCbMQv3Xipma34MD+dH/1fQ784/j6cY/iJTQUOhcWr7x9JvoRxT2MZw1T" crossorigin="anonymous">',
'            ',
'    <script src="https://ajax.googleapis.com/ajax/libs/jquery/2.1.1/jquery.min.js"></script>',
'    <script src="https://cdnjs.cloudflare.com/ajax/libs/jquery.mask/1.14.11/jquery.mask.min.js"></script>',
'  ',
'',
'    </head>',
'  <body style="font-size:1.5rem">    ',
'   ',
'      <div class="linha">',
'      ',
'        <div class="coluna8">',
'         <div id="carouselExampleFade" class="carousel slide carousel-fade" data-ride="carousel">',
'           <div class="carousel-inner">',
'            <div class="carousel-item active">',
'              <img src="#APP_IMAGES#bannerLoginPNB.jpg" class="d-block w-100" alt="...">',
'            </div>              ',
'           </div>           ',
'         </div>',
'		        </div>',
'         ',
'        <div class="coluna4">',
'            <div class="text-center">',
unistr('                <h4 class="portal" style="color: #1d3c85; font-size: 24pt; font-weight: bold;">Portal do<br>Benef\00EDciario</h4>'),
'                    <form class="form-signin">',
'                        <img class="mb-4" src="#APP_IMAGES#logoPNB.PNG" alt="loginBanner" style="margin-top: 30px; width: 300px;     margin-top: 85px;">',
'                            ',
unistr('                            <input type="email" id="inputCPF" class="form-control cpf-mask input-md" style="height: calc(0.5em + 2.75rem + 6px); font-size:1.5rem" placeholder="Digite o usu\00E1rio">'),
'	   ',
'			                            <br>',
'                            ',
'                            <input type="password" id="inputPassword" class="form-control" style="height: calc(0.5em + 2.75rem + 6px); font-size:1.5rem" placeholder="Digite a senha" required> <span class="iconeUserLogin" id="iconeUserLogin" style="ma'
||'rgin-right: 15px;  padding: 7px;  padding-left: 0px;  padding-right: 0px;"></span>',
'',
'                            <div class="checkbox mb-3" style="margin-top:13px">                            ',
'                            <!--',
'                            <br>',
'                             <p>',
'                              <a href="https://z8u0zwbfqujqnz6-rmsdevora.adb.sa-saopaulo-1.oraclecloudapps.com/ords/f?p=&APP_ID.:99::::::" style="text-decoration:none;">Esqueceu sua Senha?</a>',
'                             </p>',
'                            <br>',
'                             -->',
'                           <button class="btn btn-lg btn-primary btn-block" style="height:calc(1.5em + 2.75rem + 5px)" type="button" onclick="acessar()">Entrar</button>',
' ',
'                           <br>',
'                           <br>',
'                        <!--',
'                        <div class="adquirirPlano" >',
unistr('                           <a href="http://promocaocartoescaixa.maissaude.com.br/" style="text-decoration:none;">Solicite nosso Benef\00EDcio</a>'),
'                        </div>',
'                        -->',
'                                ',
'                        <div class="infoCentralLabel" id="infoCentralLabel"> Central de Atendimento</div>',
'                        <div class="infoCentralValor" id="infoCentralValor">0800 776 6013</div>    ',
'                        <div class="mt-5 mb-3 text-muted" id="cooperight">&copy; Cuidar Mais Pernambucanas | Todos os Direitos Reservados</div>',
'                    </form>',
'            </div>',
' </div>',
'</div>',
'        ',
'<script>',
'        ',
' document.getElementById(''inputPassword'').addEventListener(''keypress'', function(event) {',
'        if (event.keyCode == 13) {',
'            javascript:acessar();',
'        }',
'    });',
'        ',
'function acessar() {',
'  ',
'  var cpf, senha;',
'',
'  // Get the value of the input field with id="numb"',
'  cpf   = document.getElementById("inputCPF").value;',
'  senha = document.getElementById("inputPassword").value;',
'  ',
'  document.getElementById("P77_CPF").value   = cpf;',
'  document.getElementById("P77_SENHA").value = senha;',
'    ',
'  apex.submit(''acessar'');',
'   ',
'}',
'</script>',
'        ',
'    <script type="text/javascript">',
'        $(''#inputCPF'').mask(''000.000.000-00'');',
'    </script>',
'  ',
'',
'',
'    <!-- Optional JavaScript -->',
'    <!-- jQuery first, then Popper.js, then Bootstrap JS -->',
'    <script src="https://code.jquery.com/jquery-3.3.1.slim.min.js" integrity="sha384-q8i/X+965DzO0rT7abK41JStQIAqVgRVzpbzo5smXKp4YfRvH+8abtTE1Pi6jizo" crossorigin="anonymous"></script>',
'    <script src="https://cdnjs.cloudflare.com/ajax/libs/popper.js/1.14.7/umd/popper.min.js" integrity="sha384-UO2eT0CpHqdSJQ6hJty5KVphtPhzWj9WO1clHTMGa3JDZwrnQq4sF86dIHNDz0W1" crossorigin="anonymous"></script>',
'    <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/js/bootstrap.min.js" integrity="sha384-JjSmVgyd0p3pXB1rRibZUAYoIIy6OrQ6VrjIEaFf/nJGzIxFDsf4x0xIM+B07jRM" crossorigin="anonymous"></script>',
'  </body>',
'</html>'))
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'.t-PageBody--login {',
'    background-color: #fff;',
'}',
'',
'.w-100 {',
'    width: 1375px!important;',
'    height: 965px!important;',
'}',
'',
'.carousel-item {',
'    width: auto!important;',
'}',
'',
'.coluna4 {',
'    padding-top: 130px;',
'    padding-left: 130px;',
'    padding-right: 50px;',
'    background-color: #fff;',
'}',
'',
'.t-Login-container {',
'    background-color: #fff;',
'}',
'',
'',
'#t_PageBody{',
'    overflow: hidden;',
'}',
'',
'.carousel-inner {',
'    position: relative;',
'    width: 101%!important;',
'}',
'',
'.btn-primary {',
'    color: #fff;',
'    background-color: #1d3c85!important;',
'    border-color: #1d3c85!important;',
'}',
'',
'.carousel-control-prev-icon {   ',
'    display: none;',
'}',
'',
'.t-Footer {',
' display: none;',
'}',
'',
'',
'.t-Header {',
' visibility: hidden;',
'}',
'',
'.coluna9 {',
'    width: 106%;',
'}',
'',
'.linha{',
'    display: flex;',
'    margin-left: -15px;',
'}',
'',
'.carousel {',
'    position: relative;',
'    width: 104%;',
'    ',
'}',
'',
'#infoCentralLabel {',
'    font-size: 20px;',
'    color: #1d3c85;',
'    margin-top: 50px;',
'    font-weight: 700;',
'}',
'    ',
'#infoCentralValor {',
'    font-size: 22px;',
'    font-weight: 600;',
'    color: #1d3c85;',
'    margin-bottom: 200px;',
'}',
'',
'#cooperight{',
'    margin-top: 5px;',
'}',
'',
'@media (max-width: 1200px) {',
'.coluna9{',
'   display:none;',
'}',
'',
'.form-control {',
'    display: block;',
'    width: 100%;',
'    font-weight: 400;',
'    line-height: 1.5;',
'    color: #bb1016;',
'    background-color: #fff;',
'    background-clip: padding-box;',
'    border: 1px solid #ced4da;',
'    border-radius: .25rem;',
'    transition: border-color .15s ease-in-out,box-shadow .15s ease-in-out;',
'    font-size: 16px;',
'    --padding: 4px 100px;',
'    padding: .375rem 3.75rem;',
'    height: 40px;',
'    border-radius: 5px;',
'}'))
,p_step_template=>wwv_flow_imp.id(401028390345715704)
,p_page_template_options=>'#DEFAULT#'
,p_page_is_public_y_n=>'Y'
,p_page_component_map=>'16'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(501673279835990126)
,p_plug_name=>'Dados'
,p_plug_display_sequence=>30
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(410482284237975916)
,p_name=>'P77_CPF'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(501673279835990126)
,p_use_cache_before_default=>'NO'
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(410482684222975920)
,p_name=>'P77_SENHA'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(501673279835990126)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(410483481713975939)
,p_process_sequence=>30
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Set Username Cookie'
,p_process_sql_clob=>'apex_authentication.send_login_username_cookie(p_username => lower(:P77_CPF));'
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>291351048510933756
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(410483895082975940)
,p_process_sequence=>40
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Login'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'apex_authentication.login(',
'    p_username => REPLACE(REPLACE(:P77_CPF,''.''),''-''),',
'    p_password => REPLACE(REPLACE(:P77_SENHA,''.''),''-''));'))
,p_process_clob_language=>'PLSQL'
,p_process_error_message=>unistr('Usu\00E1rio ou senha inv\00E1lidos!')
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>291351461879933757
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(410484255178975940)
,p_process_sequence=>50
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_SESSION_STATE'
,p_process_name=>'Clear Page(s) Cache'
,p_attribute_01=>'CLEAR_CACHE_CURRENT_PAGE'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>291351821975933757
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(410483099801975938)
,p_process_sequence=>20
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Get Username Cookie'
,p_process_sql_clob=>':P77_CPF := apex_authentication.get_login_username_cookie;'
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>291350666598933755
);
wwv_flow_imp.component_end;
end;
/
