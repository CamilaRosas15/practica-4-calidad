Feature: Página "Acerca de" del sitio GMO
    Como usuario del catálogo en línea GMO
    Quiero ver información sobre el sitio web de GMO
    Para comprender cómo funciona esta página

Background:
  Given estoy en la página principal de GMO
  When hago clic en el botón "About The GMO Site"

Scenario: Ver la información del sitio GMO     
  Then debería ver el título "About This Site"
  And debería ver la imagen "images/gmo-animate.gif"
  And debería ver la siguiente tabla con tecnologías:
     | HTML 3.2                 | Style sheets          |
     | HTML Browser Extensions  | Multimedia            |
     | Animation                | VBscript              |
     | JavaScript               | Plug-Ins              |
     | CGI                      | IIOP                  |
     | Java                     | Cookies               |
     | ActiveX                  | Secure transactions   |
     | Client-side processes    | Database access       |
     | Server-side processes    |                       |

