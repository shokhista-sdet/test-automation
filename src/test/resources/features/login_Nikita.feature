@login @regression

Feature: Login Ask app


  Background:
    Given I open url "http://ask-qa.portnov.com/#/login"
    Then I should see page title contains "Assessment Control"
    Then element with xpath "//*[@formcontrolname='password']" should have attribute "type" as "password"


  @smoke @login_T
  Scenario: Login Happy Path Teacher
    When I type "Himeaugh89@gustr.com" into element with xpath "//*[@formcontrolname='email']"
    And I type "123456" into element with xpath "//*[@formcontrolname='password']"
    When I click on element with xpath "//*[@type='submit']"
    And I wait for element with xpath "//mat-icon[contains(text(),'home')]" to be present
    Then element with xpath "//*[@class='info']" should contain text "TEACHER"


  @smoke @login_S
  Scenario: Login Happy Path Student
    When I type "Dois1982@rhyta.com" into element with xpath "//*[@formcontrolname='email']"
    And I type "123ABC" into element with xpath "//*[@formcontrolname='password']"
    When I click on element with xpath "//*[@type='submit']"
    And I wait for element with xpath "//mat-icon[contains(text(),'home')]" to be present
    Then element with xpath "//*[contains(text(), 'STUDENT')]" should contain text "student"


  @login @login_E
  Scenario Outline: Login error messages
    When I type <email> into element with xpath <email field>
    And I type <password> into element with xpath <password field>
    And I wait for 1 sec
    And I click on element with xpath "//*[@type='submit']"
    And I wait for 1 sec
    And element with xpath <error> should contain text <error message>
    Examples:
      | email                   | email field                     | password   | password field                     | error                | error message |
      | "Himeaugh89 @gustr.com" | "//*[@formcontrolname='email']" | "123456"   | "//*[@formcontrolname='password']" | "//mat-error"        | "valid email" |
      | " Himeaugh89@gustr.com" | "//*[@formcontrolname='email']" | "123456"   | "//*[@formcontrolname='password']" | "//mat-error"        | "valid email" |
      | "Himeaugh89@gustr.com " | "//*[@formcontrolname='email']" | "123456"   | "//*[@formcontrolname='password']" | "//mat-error"        | "valid email" |
      | "Himeaugh89@gustr.com"  | "//*[@formcontrolname='email']" | "123 456"  | "//*[@formcontrolname='password']" | "//mat-error"        | "Whitespaces" |
      | "Himeaugh89@gustr.com"  | "//*[@formcontrolname='email']" | " 123456"  | "//*[@formcontrolname='password']" | "//mat-error"        | "Whitespaces" |
      | "Himeaugh89@gustr.com"  | "//*[@formcontrolname='email']" | "123456 "  | "//*[@formcontrolname='password']" | "//mat-error"        | "Whitespaces" |
      | ""                      | "//*[@formcontrolname='email']" | "123456"   | "//*[@formcontrolname='password']" | "//mat-error"        | "required"    |
      | "Himeaugh89@gustr.com"  | "//*[@formcontrolname='email']" | ""         | "//*[@formcontrolname='password']" | "//mat-error"        | "required"    |
      | ""                      | "//*[@formcontrolname='email']" | ""         | "//*[@formcontrolname='password']" | "//mat-error"        | "required"    |
      | "123@gmail.com"         | "//*[@formcontrolname='email']" | "hfgdsytr" | "//*[@formcontrolname='password']" | "//simple-snack-bar" | "failed"      |


