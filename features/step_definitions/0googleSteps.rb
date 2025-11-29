#Then I see a link for the "SIAA"
Then('I see a link for the {string}') do |ucbLink|
  expect(page).to have_text(ucbLink)
end


#Then UCB is located at "M.M.Marques, Cochabamba" street
Then(/^I see that the UCB is located at "([^"]*)" street$/) do |adUCB|
  address = find(:xpath, '/html/body/div[7]/div/div[10]/div[2]/div/div/div[2]/div/div[3]/div/div/div/div/div[1]/div/div/div/div/div[4]/div/div/div/span[2]')
  if address.text != adUCB
    	raise "UCB address should be"+adUCB	
    end
end

#And I see text about working hours "Atención de lunes a viernes de 08:30 a 15:30"
Then('I see text about working hours {string}') do |workingHoursUCB|
  expect(page).to have_text(workingHoursUCB)
end

#And I see a direct link for "Calendario Académico"
Then('I see a direct link for {string}') do |directLinkText|
  expect(page).to have_link(directLinkText)
end

#Given I browse to the UCB page
Given('I browse to the UCB page') do
  page.driver.browser.manage.window.maximize
  visit ('/')
end

#Then all links are visible so I close the page
Then('all links are visible so I close the page') do
    Capybara.current_session.driver.quit
end

#Given I am on the Dynamo homepage
Given('I am on the Dynamo homepage') do
   page.driver.browser.manage.window.maximize
  visit ('https://www.houstondynamofc.com/club/front-office')
  if page.has_button?('Accept & Continue', wait: 5)
    click_button('Accept & Continue')
  elsif page.has_button?('Accept All Cookies', wait: 5)
    click_button('Accept All Cookies')
  end
end

# When I press the "Club" link
When('I press the {string} link') do |linkName|
  click_link(linkName, match: :first, wait: 10)
end

#Then I see that information show below
Then('I see that information show below') do |table|
  table.rows_hash.each do |name, role|
     expected_text = "#{name.strip} - #{role.strip}"
     expect(page).to have_text(expected_text)
  end
end
