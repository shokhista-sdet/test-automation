@GroupCode
Feature: Registration Demo Feature - Group Code

  Background:
    Given I open url "http://ask-qa.portnov.com/#/registration"
    Then I should see page title contains "Assessment Control"
    And I wait for 2 sec
    And I type "Jonas" into element with xpath "//input[@formcontrolname='firstName']"
    And I type "Jonaitis" into element with xpath "//input[@formcontrolname='lastName']"
    And I type "sarah2.p@gameofthrones.com" into element with xpath "//input[@formcontrolname='email']"
    And I type "123ABC" into element with xpath "//input[@formcontrolname='password']"
    And I type "123ABC" into element with xpath "//input[@formcontrolname='confirmPassword']"

  @GroupCode_H @Smoke
  Scenario: Group Code Happy path with upto 10 characters
    When I type "1234567890" into element with xpath "//input[@formcontrolname='group']"
    When I click on element with xpath "//button[@type='submit']"
    Then I wait for element with xpath "//h4[normalize-space()='You have been Registered.']" to be present
    Then element with xpath "//h4" should contain text "You have been Registered."
    When I type "0123456789" into element with xpath "//input[@formcontrolname='group']"
    When I click on element with xpath "//button[@type='submit']"
    Then I wait for element with xpath "//h4[normalize-space()='You have been Registered.']" to be present
    Then element with xpath "//h4" should contain text "You have been Registered."

  @GroupCode_char
  Scenario: Group Code special characters
    When I type "AV@!#$" into element with xpath "//input[@formcontrolname='group']"
    When I click on element with xpath "//button[@type='submit']"
    And I wait for 2 sec
    Then I wait for element with xpath "//h4[normalize-space()='You have been Registered.']" to be present
    Then element with xpath "//h4" should contain text "You have been Registered."

  @GroupCode_err
  Scenario: Group Code - This field is required
    When I type "" into element with xpath "//input[@formcontrolname='group']"
    When I click on element with xpath "//button[@type='submit']"
    Then element with xpath "//mat-error" should be displayed
    And element with xpath "//mat-error" should contain text "This field is required"


  @GroupCode_max
  Scenario: Group Code - Max (10) + 1 characters
    When I type "12345678999" into element with xpath "//input[@formcontrolname='group']"
    When I click on element with xpath "//button[@type='submit']"
    And I wait for 2 sec
    Then element with xpath "//mat-error" should be displayed
    And element with xpath "//mat-error" should contain text "Should no more than 10 character"


  @GroupCode_white
  Scenario: Group Code with white space
    When I clear element with xpath "//input[@formcontrolname='group']"
    Then I type " rrrr " into element with xpath "//input[@formcontrolname='group']"
    And I wait for 2 sec
    When I click on element with xpath "//button[@type='submit']"
    Then element with xpath "//mat-error" should be displayed
#    known issue Jira ticket AUG25-
    And element with xpath "//mat-error" should contain text "Whitespaces are not allowed"


  @GroupCode_outline
  Scenario Outline: Group Code error messages
    When I type <text> into element with xpath <groupCode>
    When I click on element with xpath "//*[@type='submit']"
    And I wait for 1 sec
    And element with xpath <error> should contain text <error-message>
    Examples:
      | text | groupCode                             | error        | error-message                  |
      | ""   | "//input[@formcontrolname='group']" | "//mat-error" | "This field is required" |
      | " "   | "//input[@formcontrolname='group']" | "//mat-error" | "Whitespaces are not allowed" |
      | " ABC"   | "//input[@formcontrolname='group']" | "//mat-error"| "Whitespaces are not allowed" |
      | "ABC "   | "//input[@formcontrolname='group']" | "//mat-error"| "Whitespaces are not allowed" |
      | "Jo AB"   | "//input[@formcontrolname='group']" | "//mat-error" | "Whitespaces are not allowed" |
#      Jira Aug25-
      | "vcvcvcvggggg"   | "//input[@formcontrolname='group']" | "//mat-error" | "Should be no more than 10 character" |