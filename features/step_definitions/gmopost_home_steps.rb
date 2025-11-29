Then('veo el titulo {string} y el mensaje de bienvenida {string}') do |titulo, mensaje|
  expect(page).to have_content(titulo)
  expect(page).to have_content(mensaje)
end

When('presiono el boton {string} desde el home') do |texto_boton|
  click_button(texto_boton)
end

Then('se carga la pagina del catalogo en linea') do
  expect(page.current_url).to match(/online-catalog\.htm/)
  expect(page).to have_content('These are the items currently available')
end

Then('veo la pagina de informacion del sitio') do
  expect(page.current_url).to match(/about\.htm/)
  expect(page).to have_content('About This Site')
  expect(page).to have_content('DO NOT ENTER REAL BILLING OR SHIPPING INFORMATION')
end

Then('veo la pagina de prueba de navegadores') do
  expect(page.current_url).to match(/browser-test\.htm/)
  expect(page).to have_content('All Browsers Are Not Created Equal')
end

Then('regreso al home de GMO') do
  visit('http://demo.borland.com/gmopost/')
  expect(page).to have_content('GMO OnLine')
end

Then('veo el enlace de contacto por correo') do
  link_text = 'Please let us know how you like our site.'
  expect(page).to have_link(link_text, href: /^mailto:/)
end

Then('veo la advertencia de demostracion y fecha {string}') do |ultima_actualizacion|
  expect(page).to have_content('sample web site for demonstration purposes only')
  expect(page).to have_content(ultima_actualizacion)
end
