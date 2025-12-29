prompt --application/pages/page_00098
begin
--   Manifest
--     PAGE: 00098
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
 p_id=>98
,p_name=>'RMS-PORTAL-BENE-SELFTEST'
,p_alias=>'RMS-PORTAL-BENE-SELFTEST'
,p_page_mode=>'MODAL'
,p_step_title=>'Teste de Som e Imagem'
,p_autocomplete_on_off=>'OFF'
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'.contTeste{',
'    display: grid;',
'    justify-content: center;',
'}',
'',
'#cameraFeed{',
'    max-width: 300px;',
'    border-radius: 10px;',
'}',
'',
'h2 {',
'    font-family: ''Montserrat'', sans-serif;',
'} ',
'',
'@media (min-width: 930px){',
'h3 {',
'    font-family: ''Montserrat'', sans-serif;',
'    font-size: 16px;',
'    font-weight: 700;',
'    text-align: left;',
'    margin-left: 35%;',
'    margin-right: 30%;',
'}',
'}',
'',
'@media (max-width: 929px){',
'h3 {',
'    font-family: ''Montserrat'', sans-serif;',
'    font-size: 16px;',
'    font-weight: 700;',
'    text-align: left;',
'    margin-left: 10%;',
'}',
'}',
'',
'h4{',
'    font-family: ''Montserrat'', sans-serif;',
'    font-size: 16px;',
'    margin-bottom: -10px;',
'    margin-top: 20px;',
'    margin-left: 20%;',
'    text-decoration: underline black;',
'}',
'',
'h5{',
'    font-family: ''Montserrat'', sans-serif;',
'    font-size: 15px;',
'    margin-left: 22%;',
'',
'}'))
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'17'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(241122629690084516)
,p_plug_name=>'New'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(401049327609715723)
,p_plug_display_sequence=>10
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_display_point=>'REGION_POSITION_03'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(241971067898420031)
,p_plug_name=>'Teste de som e imagem'
,p_region_template_options=>'#DEFAULT#:t-Region--removeHeader:t-Region--textContent:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>20
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_grid_column_span=>10
,p_plug_display_column=>2
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="contTeste" >',
'    ',
'    <div id ="PermissionCheck">',
unistr('        <h2> Vamos verificar as permiss\00F5es do seu navegador, caso apare\00E7a alguma notifica\00E7\00E3o, clique em <b>Permitir.</b> </h2>'),
'        </br>',
'        </br>',
'    </div>    ',
'',
'    <div id="PermissionError" style="display: none;" align="center">',
'        <script src="https://cdn.lordicon.com/bhenfmcm.js"></script>',
'        <lord-icon',
'            src="https://cdn.lordicon.com/qxjdtzah.json"',
'            trigger="loop"',
'            delay="2000"',
'            colors="outline:#121331,primary:#3a3347,secondary:#f9c9c0"',
'            style="width:150px;height:150px">',
'        </lord-icon>',
'     </div>   ',
'',
'    <div id="cameraPermissionDenied" style="display: none;">',
unistr('        <h4><i class="fa fa-camera" style="margin-top:2px; margin-right:10px; color: red;" aria-hidden="true"></i>Permiss\00E3o de acesso a <b>C\00E2mera</b> negado.</h4>'),
unistr('        <h5>- Por favor verifique as permiss\00F5es do seu navegador, ou se outra guia ou programa j\00E1 est\00E1 utilizando sua c\00E2mera.</h5>'),
'    </div>',
'    ',
'    <div id="microphonePermissionDenied" style="display: none; margin-bottom:25px;">',
unistr('        <h4><i class="fa fa-microphone" style="margin-top:2px; margin-right: 10px; color: red;" aria-hidden="true"></i>Permiss\00E3o de acesso ao <b>Microfone</b> negado.</h4>'),
unistr('        <h5>- Por favor verifique as permiss\00F5es do seu navegador, ou se outra guia ou programa j\00E1 est\00E1 utilizando seu microfone.</h5>'),
'    </div>',
'    ',
'    <div id="cameraNotSupported" style="display: none;">',
unistr('        <h4><i class="fa fa-camera" style="margin-top:2px; margin-right:10px; color: red;" aria-hidden="true"></i>Acesso a <b>C\00E2mera</b> n\00E3o suportado pelo navegador.</h4>'),
'        <h5>- Por favor utilize outro navegador, ou instale nosso aplicativo.</h5>',
'    </div>',
'    ',
'    <div id="microphoneNotSupported" style="display: none;">',
unistr('        <h4><i class="fa fa-microphone" style="margin-top:2px; margin-right: 10px; color: red;" aria-hidden="true"></i>Acesso ao <b>Microfone</b> n\00E3o suportado pelo navegador.</h4>'),
'        <h5>- Por favor utilize outro navegador, ou instale nosso aplicativo.</h5>',
'    </div>',
'    ',
'    <div id="cameraContainer" style="display: none;" align="center">',
'        <div align="center">',
'            <video id="cameraFeed" autoplay playsinline></video>',
'        </div>',
'    </div>',
'    ',
'    <div id="microphoneContainer" style="display: none;">',
'        <div align="center">',
'            <i class="fa fa-microphone" style="margin-top: 10px; margin-bottom: 25px;" aria-hidden="true"></i>',
'            <audio id="microphoneFeed" autoplay></audio>',
'        </div>   ',
unistr('        <h3><i class="fa fa-camera" style="margin-top:2px; margin-right:2px;" aria-hidden="true"></i>&nbsp&nbspC\00E2mera<i class="fa fa-check" style="margin-top:4px; margin-left: 45%; color:rgb(0, 145, 29);" aria-hidden="true"></i></h3> '),
'        <h3><i class="fa fa-microphone" style="margin-top:2px; margin-right:2px;" aria-hidden="true"></i>&nbsp&nbspMicrofone<i class="fa fa-check" style="margin-top:4px; margin-left: 40%; color:rgb(0, 145, 29);" aria-hidden="true"></i></h3>   ',
'    </div>',
'',
'    <div id="cookiePermission">',
unistr('        <h3><i class="fa fa-info" style="margin-top:2px; margin-right:2px;" aria-hidden="true"></i>&nbsp&nbspPermiss\00E3o de cookies <span id="cookieStatus">Verificando...</span></h3>'),
'    </div>',
'',
'    <div id="buttonContinue" style="display: block;" align="center">',
'         <label>',
'            <input type="checkbox" style="margin-top: 10px;" id="checkbox" onchange="toggleButton()">',
'                Estou me vendo e ouvindo',
'         </label>',
'         <br><br>',
'         <button id="continuarButton" class="t-Button t-Button--icon t-Button--large t-Button--danger t-Button--iconLeft t-Button--hoverIconPush t-Button--padRight t-Button--gapBottom lto66286075143461369_0" disabled>Continuar</button>',
'    </div>',
'',
'    <script>',
'        function requestPermissions() {',
'                if (navigator.mediaDevices.getUserMedia) {',
'                    // Request permission to access the camera and microphone.',
'                    navigator.mediaDevices.getUserMedia({',
'                    video: true,',
'                    audio: true',
'                    }).then(function(stream) {',
'                    ',
'                     console.log(''OK'');',
'                    ',
'                    }, function(error) {',
'                     document.getElementById(''cameraPermissionDenied'').style.display = ''block'';',
'                     document.getElementById(''PermissionError'').style.display = ''block'';',
'                     document.getElementById(''microphonePermissionDenied'').style.display = ''block'';',
'                     document.getElementById(''buttonContinue'').style.display = ''none'';',
'',
'                    });',
'                } else {',
'                     document.getElementById(''cameraPermissionDenied'').style.display = ''block'';',
'                     document.getElementById(''PermissionError'').style.display = ''block'';',
'                     document.getElementById(''microphonePermissionDenied'').style.display = ''block'';',
'                     document.getElementById(''buttonContinue'').style.display = ''none'';',
'                }',
'        }',
'',
'',
'        function toggleButton() {',
'            var checkbox = document.getElementById("checkbox");',
'            var continuarButton = document.getElementById("continuarButton");',
'            continuarButton.disabled = !checkbox.checked;',
'        }',
'',
'        async function startCamera() {',
'            const cameraFeed = document.getElementById(''cameraFeed'');',
'            try {',
'                const stream = await navigator.mediaDevices.getUserMedia({ video: true });',
'                cameraFeed.srcObject = stream;',
'                document.getElementById(''cameraContainer'').style.display = ''block'';',
'                console.log (''camera sucesso'');',
'            } catch (error) {',
'                console.error(''Error accessing camera:'', error);',
'                document.getElementById(''cameraPermissionDenied'').style.display = ''block'';',
'                document.getElementById(''PermissionError'').style.display = ''block'';',
'                document.getElementById(''buttonContinue'').style.display = ''none'';',
'            }',
'        }',
'',
'        async function startMicrophone() {',
'            const microphoneFeed = document.getElementById(''microphoneFeed'');',
'            try {',
'                const stream = await navigator.mediaDevices.getUserMedia({ audio: true });',
'                microphoneFeed.srcObject = stream;',
'                document.getElementById(''microphoneContainer'').style.display = ''block'';',
'                console.log (''microfone sucesso'');',
'            } catch (error) {',
'                console.error(''Error accessing microphone:'', error);',
'                document.getElementById(''microphonePermissionDenied'').style.display = ''block'';',
'                document.getElementById(''PermissionError'').style.display = ''block'';',
'                document.getElementById(''buttonContinue'').style.display = ''none'';',
'            }',
'        }',
'',
'        async function checkCookiePermission() {',
'            if (navigator.cookieEnabled) {',
'                document.getElementById(''cookieStatus'').innerHTML = ''<i class="fa fa-check" style="margin-top:4px; margin-left: 11%; color:rgb(0, 145, 29);" aria-hidden="true"></i>'';',
'            } else {',
unistr('                document.getElementById(''cookieStatus'').textContent = ''N\00E3o permitido, verifique as permiss\00F5es do seu navegador.'';'),
'            }',
'        }',
'function displayPermissionError(permission) {',
'    document.getElementById(`${permission}PermissionDenied`).style.display = ''block'';',
'    document.getElementById(''PermissionError'').style.display = ''block'';',
'    document.getElementById(''buttonContinue'').style.display = ''none'';',
'}',
'',
'function displayUnsupportedError(permission) {',
'    document.getElementById(`${permission}NotSupported`).style.display = ''block'';',
'    document.getElementById(''PermissionError'').style.display = ''block'';',
'    document.getElementById(''buttonContinue'').style.display = ''none'';',
'}',
'',
'',
'      window.onload = async function () {',
'    ',
'    // Check for cookie permissions',
'    checkCookiePermission();',
'',
'    if (navigator.mediaDevices.getUserMedia) {',
'        try {',
'            const stream = await navigator.mediaDevices.getUserMedia({',
'                video: true,',
'                audio: true',
'            });',
'            ',
'            // Check camera permission',
'            const cameraPermission = await navigator.permissions.query({ name: ''camera'' });',
'            if (cameraPermission.state === ''granted'') {',
'                startCamera();',
'            } else if (cameraPermission.state === ''denied'') {',
'                displayPermissionError(''camera'');',
'            }',
'',
'            // Check microphone permission',
'            const microphonePermission = await navigator.permissions.query({ name: ''microphone'' });',
'            if (microphonePermission.state === ''granted'') {',
'                startMicrophone();',
'            } else if (microphonePermission.state === ''denied'') {',
'                displayPermissionError(''microphone'');',
'            }',
'            ',
'            if (cameraPermission.state === ''prompt'' || microphonePermission.state === ''prompt'') {',
'                // Handle the case when permissions are not granted or denied yet.',
'            }',
'            ',
'            if (cameraPermission.state === ''unsupported'') {',
'                displayUnsupportedError(''camera'');',
'            }',
'            ',
'            if (microphonePermission.state === ''unsupported'') {',
'                displayUnsupportedError(''microphone'');',
'            }',
'        } catch (error) {',
'            displayPermissionError(''camera'');',
'            displayPermissionError(''microphone'');',
'        }',
'    } else {',
'        displayPermissionError(''camera'');',
'        displayPermissionError(''microphone'');',
'    }',
'};',
'',
'    </script>',
'</div>',
''))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(182424653414833903)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(241122629690084516)
,p_button_name=>'Voltar'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--danger:t-Button--simple:t-Button--iconLeft:t-Button--hoverIconPush'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'Voltar'
,p_button_position=>'PREVIOUS'
,p_button_redirect_url=>'f?p=&APP_ID.:15:&SESSION.::&DEBUG.::P15_TIPO_SERVICO:&P98_TIPO_SERVICO.'
,p_icon_css_classes=>' fa-arrow-left'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(182425187859833903)
,p_branch_name=>'Go To Page 54'
,p_branch_action=>'f?p=&APP_ID.:54:&SESSION.::&DEBUG.:54:P54_TIPO_SERVICO:&P98_TIPO_SERVICO.&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>10
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(231767494670476889)
,p_name=>'P98_TIPO_SERVICO'
,p_item_sequence=>30
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp.component_end;
end;
/
