Given('abro la pagina de prueba de navegadores de GMO') do
  visit('http://demo.borland.com/gmopost/browser-test.htm')
end

Then('veo la cabecera {string}') do |titulo|
  find('h1', text: titulo)
end

Then('veo los iconos de navegadores y tecnologias') do
  find(:xpath, "//img[@alt='Netscape']")
  find(:css, 'img[alt="Internet Explorer"]')
  find(:xpath, "//a[@href='javaapplet.htm']/img")
  find(:css, 'a[href="activex.htm"] img')
end

Then('veo el texto animado de advertencia') do
  find(:xpath, "//marquee[contains(normalize-space(), \"Sometimes Even Left and Right Doesn't Mean Anything\")]")
end

When('abro el enlace de {string}') do |destino|
  case destino
  when 'Java Applet'
    find(:xpath, "//a[@href='javaapplet.htm']/img").click
  when 'ActiveX'
    find(:css, 'a[href="activex.htm"] img').click
  else
    raise "Destino no soportado: #{destino}"
  end
end

Then('se muestra la pagina de Java Applet') do
  raise "URL incorrecta: #{page.current_url}" unless page.current_url.match(/javaapplet\.htm/)
  find(:xpath, "//applet[@id='testApplet' or contains(@code, 'testApplet')]")
end

Then('se muestra la pagina de ActiveX Components') do
  raise "URL incorrecta: #{page.current_url}" unless page.current_url.match(/activex\.htm/)
  find(:xpath, "//object[@id='axText']")
  find(:css, 'object#axComboBox')
  find(:xpath, "//object[@id='axFormButton' or @name='axFormButton']")
end

Then('regreso a la pagina de prueba de navegadores') do
  visit('http://demo.borland.com/gmopost/browser-test.htm')
  find(:css, 'h1 font', text: 'All Browsers Are Not Created Equal')
end

When('activo el boton de alineacion lateral') do
  find(:xpath, "//input[@name='B2']").click
  @browser_alert_text = page.driver.browser.switch_to.alert.text
  page.driver.browser.switch_to.alert.accept
end

Then('veo el mensaje de alerta de alineacion y permanezco en la pagina de prueba') do
  raise "Alerta incorrecta: #{@browser_alert_text}" unless @browser_alert_text == 'This button AND the GMO image should be on the right edge of the page!'
  raise "URL incorrecta: #{page.current_url}" unless page.current_url.match(/browser-test\.htm/)
  find(:xpath, "//input[@name='I3' and @type='image']")
end
