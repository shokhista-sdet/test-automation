@forgotpswd
Feature: Forgot password

  @forgotpswd_R
  Scenario: Registered Email
    Given I open url "http://ask-qa.portnov.com/#/login"
    Then I should see page title contains "Assessment Control"
    When I click on element using JavaScript with xpath "//*[@href='/#/forgot-password']"
    Then I wait for element with xpath "//h4[contains(text(),'Reset Password Request')]" to be present
    Then I type "lairger1928@cuvox.de" into element with xpath "//input[@id='mat-input-2']"
    When I click on element using JavaScript with xpath "//button[@type='submit']"
    Then I wait for element with xpath "//h4[contains(text(),'Your request is confirmed')]" to be present
    And I wait for 2 sec

  @forgotpswd_NR
  Scenario: Non-Registered Email
    Given I open url "http://ask-qa.portnov.com/#/login"
    Then I should see page title contains "Assessment Control"
    When I click on element using JavaScript with xpath "//*[@href='/#/forgot-password']"
    Then I wait for element with xpath "//h4[contains(text(),'Reset Password Request')]" to be present
    Then I type "lair2r198@cuv4.dert" into element with xpath "//input[@id='mat-input-2']"
    When I click on element using JavaScript with xpath "//button[@type='submit']"
    And I wait for element with xpath "//snack-bar-container[contains(@class,'error')]//simple-snack-bar" to be present
    And I wait for 1 sec
    Then element with xpath "//snack-bar-container[contains(@class,'error')]//simple-snack-bar" should contain text "User not found"
    And I wait for 2 sec

  @forgotpswd_Err
  Scenario: Email field is Required
    Given I open url "http://ask-qa.portnov.com/#/login"
    Then I should see page title contains "Assessment Control"
    When I click on element using JavaScript with xpath "//*[@href='/#/forgot-password']"
    Then I wait for element with xpath "//h4[contains(text(),'Reset Password Request')]" to be present
    Then I type "" into element with xpath "//input[@id='mat-input-2']"
    When I click on element using JavaScript with xpath "//button[@type='submit']"
    And I wait for 1 sec
    Then element with xpath "//mat-error" should be present
    And element with xpath "//mat-error" should contain text "required"
    And I wait for 2 sec