@regression @T_chRole
Feature: Change User Role
  Background:
    Given I open url "http://ask-qa.portnov.com/#/login"
    Then I should see page title contains "Assessment Control"
    When I type "Thervelp85@gustr.com" into element with xpath "//*[@formcontrolname='email']"
    And I type "welcome1" into element with xpath "//*[@formcontrolname='password']"
    When I click on element with xpath "//*[@type='submit']"
    And I wait for element with xpath "//mat-icon[contains(text(),'home')]" to be present
    Then element with xpath "//*[@class='info']" should contain text "TEACHER"
    When I click on element with xpath "//*[text()='Users Management']"
    And I wait for 1 sec

  @T_chRole
  Scenario: Happy Path - Change User role from student to teacher
    And I wait for element with xpath "//ac-user-management-page" to be present
    When I click on element with xpath "//*[text()='Becky Ray']"
    And I wait for element with xpath "//ac-user-details-page" to be present
    And I wait for 1 sec
    When I click on element using JavaScript with xpath "//span[@class='mat-button-wrapper']"
    And I click on element using JavaScript with xpath "(//button[@role='menuitem'])[2]"
    And I wait for 1 sec
    And element with xpath "//mat-dialog-container" should be displayed
    Then I wait for 1 sec
    When I click on element with xpath "//*[contains(text(),'Change Role')]"
    And I wait for 1 sec
    Then element with xpath "//*[@class='left']" should contain text "TEACHER"
    And I wait for 2 sec

  @T_chRole
  Scenario: Happy Path - Change User role from teacher to student
    And I wait for element with xpath "//ac-user-management-page" to be present
    When I click on element with xpath "//*[@class='mat-tab-label-content']/..//*[contains(text(),'Teachers')]"
    And I wait for 1 sec
    When I click on element with xpath "//*[text()='Becky Ray']"
    And I wait for element with xpath "//ac-user-details-page" to be present
    When I click on element using JavaScript with xpath "//span[@class='mat-button-wrapper']"
    And I click on element using JavaScript with xpath "(//button[@role='menuitem'])[2]"
    And element with xpath "//mat-dialog-container" should be displayed
    Then I wait for 2 sec
    When I click on element with xpath "//*[contains(text(),'Change Role')]"
    And I wait for 5 sec
    Then element with xpath "//*[@class='left']" should contain text "STUDENT"
    And I wait for 2 sec
