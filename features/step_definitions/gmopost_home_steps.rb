Then('veo el titulo {string} y el mensaje de bienvenida {string}') do |titulo, mensaje|
  find(:css, 'h1 font', text: titulo)
  find(:xpath, "//p[@align='center']//em[contains(normalize-space(), \"#{mensaje}\")]")
end

When('presiono el boton {string} desde el home') do |texto_boton|
  find(:css, %(input[value="#{texto_boton}"])).click
end

Then('se carga la pagina del catalogo en linea') do
  raise "URL incorrecta: #{page.current_url}" unless page.current_url.match(/online-catalog\.htm/)
  find(:xpath, "//td[contains(normalize-space(), 'These are the items currently available')]")
end

Then('veo la pagina de informacion del sitio') do
  raise "URL incorrecta: #{page.current_url}" unless page.current_url.match(/about\.htm/)
  find(:css, 'h1', text: 'About This Site')
  find(:xpath, "//h4/font[contains(., 'DO NOT ENTER REAL BILLING OR SHIPPING INFORMATION')]")
end

Then('veo la pagina de prueba de navegadores') do
  raise "URL incorrecta: #{page.current_url}" unless page.current_url.match(/browser-test\.htm/)
  find(:xpath, "//h1/font[contains(normalize-space(), 'All Browsers Are Not Created Equal')]")
end

Then('regreso al home de GMO') do
  visit('http://demo.borland.com/gmopost/')
  find(:css, 'input[name="bSubmit"][value="Enter GMO OnLine"]')
end

Then('veo el enlace de contacto por correo') do
  link_text = 'Please let us know how you like our site.'
  find(:css, 'a[href^="mailto:"]', text: link_text)
end

Then('veo la advertencia de demostracion y fecha {string}') do |ultima_actualizacion|
  find('body', text: 'sample web site for demonstration purposes only')
  find(:xpath, "//font[contains(normalize-space(), '#{ultima_actualizacion}')]")
end
