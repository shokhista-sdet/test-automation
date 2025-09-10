

@S_chName @regression
Feature: Student Change Name

  Background:
    Given I open url "http://ask-qa.portnov.com/#/login"
    And I type "vaid1974@dayrep.com" into element with xpath "//input[@formcontrolname='email']"
    And I type "welcome2" into element with xpath "//input[@formcontrolname='password']"
    And I click on element with xpath "//button[@type='submit']"
    And I wait for 2 sec
    When I click on element with xpath "//*[text()='settings']"
    And I wait for 2 sec

  @S_chName_H
  Scenario: Student changes name with valid input
    When I click on element with xpath "//span[text()='Change Your Name']"
    When I clear element with xpath "//input[@formcontrolname='name']"
    And I wait for 2 sec
    And I type "rashi rosy" into element with xpath "//input[@formcontrolname='name']"
    And I click on element with xpath "//span[text()='Change']"
    And I wait for 2 sec
    Then element with xpath "//h3" should contain text "rashi rosy"
    And I wait for 2 sec


  @S_chName_negative
  Scenario: Change button is disabled when name has extra spaces
    When I click on element with xpath "//span[text()='Change Your Name']"
    And I clear element with xpath "//input[@formcontrolname='name']"
    And I type "Rashi      Rosy" into element with xpath "//input[@formcontrolname='name']"
    Then element with xpath "//span[text()='Change']" should be disabled
    Then element with xpath "//mat-error" should contain text "Should contain only first and last name"
    And I wait for 2 sec

  @S_chName_negative
  Scenario: Change button is disabled when name field is empty
    When I click on element with xpath "//span[text()='Change Your Name']"
    And I clear element with xpath "//input[@formcontrolname='name']"
    Then element with xpath "//span[text()='Change']" should be disabled

  @S_chName_negative
#    Students -settings - allowing change you name wuth one space and profile is updated with empty name
#    This is considered as JIRA  AUG25-236
  Scenario: Change button should not allow blank or white space as  name
    When I click on element with xpath "//span[text()='Change Your Name']"
    And I clear element with xpath "//input[@formcontrolname='name']"
    And I type " " into element with xpath "//input[@formcontrolname='name']"
    Then element with xpath "//span[text()='Change']" should be disabled
    And I wait for 2 sec

  @S_chName_negative
  Scenario: Change button is disabled until user types a space after name characters
#    The Change button becomes enabled only after typing a space at the end of the name, which is unexpected behavior.
#      This is considered as JIRA  AUG25-2025
    When I click on element with xpath "//span[text()='Change Your Name']"
    And I clear element with xpath "//input[@formcontrolname='name']"
    And I type "fghfhghjghgjgjg" into element with xpath "//input[@formcontrolname='name']"
    And I type " " into element with xpath "//input[@formcontrolname='name']"
    Then element with xpath "//span[text()='Change']" should be enabled
    And I wait for 2 sec

  @S_chName_negative
  Scenario: Change button accepts  single space before a valid name
    When I click on element with xpath "//span[text()='Change Your Name']"
    And I clear element with xpath "//input[@formcontrolname='name']"
    And I type " shwey" into element with xpath "//input[@formcontrolname='name']"
    Then element with xpath "//span[text()='Change']" should be enabled
    And I click on element with xpath "//span[text()='Change']"
    And I wait for 2 sec
    Then element with xpath "//h3" should contain text "shwey"
    And I wait for 2 sec


