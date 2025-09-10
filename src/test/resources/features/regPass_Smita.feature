@reg_pass @regression
Feature: Registration Password and Confirm Password

  Background:
    Given I open url "http://ask-qa.portnov.com/#/registration"
    Then I should see page title contains "Assessment Control"
    When I type "Julia" into element with xpath "//*[@formcontrolname='firstName']"
    And I type "Roberts" into element with xpath "//*[@formcontrolname='lastName']"
    When I type "Dely1930@gustr.com" into element with xpath "//*[@formcontrolname='email']"
    And I type "ABC" into element with xpath "//*[@formcontrolname='group']"

  @reg_pass_H @smoke
  Scenario: Password and Confirm Password - mixed characters(Happy path)
    When I type "w@!ec&1e" into element with xpath "//*[@formcontrolname='password']"
    And I type "w@!ec&1e" into element with xpath "//*[@formcontrolname='confirmPassword']"
#    Verify password masked and copy paste disabled
    Then element with xpath "//*[@formcontrolname='password']" should have attribute "type" as "password"
    And element with xpath "//*[@formcontrolname='confirmPassword']" should have attribute "type" as "password"
    When I click on element with xpath "//*[@type='submit']"
    And I wait for element with xpath "//ac-registration-confirmation-page" to be present
    Then element with xpath "//h4" should contain text "You have been Registered"
    And I wait for 3 sec

  @reg_pass_max
  Scenario: Password and Confirm Password - Max 32 characters(Happy path)
    When I type "as2345#@$sdggjjas2345#@$sdggjj2w" into element with xpath "//*[@formcontrolname='password']"
    And I type "as2345#@$sdggjjas2345#@$sdggjj2w" into element with xpath "//*[@formcontrolname='confirmPassword']"
#    Verify password masked and copy paste disabled
    Then element with xpath "//*[@formcontrolname='password']" should have attribute "type" as "password"
    And element with xpath "//*[@formcontrolname='confirmPassword']" should have attribute "type" as "password"
    When I click on element with xpath "//*[@type='submit']"
    And I wait for element with xpath "//ac-registration-confirmation-page" to be present
    Then element with xpath "//h4" should contain text "You have been Registered"
    And I wait for 3 sec

  @reg_pass_min
  Scenario: Password and Confirm Password - Min 5 characters(Happy path)
    When I type "as45#" into element with xpath "//*[@formcontrolname='password']"
    And I type "as45#" into element with xpath "//*[@formcontrolname='confirmPassword']"
#    Verify password masked and copy paste disabled
    Then element with xpath "//*[@formcontrolname='password']" should have attribute "type" as "password"
    And element with xpath "//*[@formcontrolname='confirmPassword']" should have attribute "type" as "password"
    When I click on element with xpath "//*[@type='submit']"
    And I wait for element with xpath "//ac-registration-confirmation-page" to be present
    Then element with xpath "//h4" should contain text "You have been Registered"
    And I wait for 3 sec

  @reg_pass_mismatch
  Scenario: Password and Confirm Password - mismatch error
    When I type "as45#" into element with xpath "//*[@formcontrolname='password']"
    And I type "as23#" into element with xpath "//*[@formcontrolname='confirmPassword']"
#    Verify password masked and copy paste disabled
    Then element with xpath "//*[@formcontrolname='password']" should have attribute "type" as "password"
    And element with xpath "//*[@formcontrolname='confirmPassword']" should have attribute "type" as "password"
    When I click on element with xpath "//*[@type='submit']"
    And I wait for 3 sec
    Then element with xpath "//mat-error" should contain text "Entered passwords should match"

  @reg_pass_errors
  Scenario Outline: Password and Confirm Password - error messages
    When I type <text> into element with xpath <password>
    And I type <text> into element with xpath <confirmPassword>
    When I click on element with xpath "//*[@type='submit']"
    And I wait for 2 sec
    Then element with xpath <error> should contain text <error-messages>
    Examples:
      | text    | password                              | confirmPassword                                     | error               | error-messages      |
      | "" | "//*[@formcontrolname='password']" | "//*[@formcontrolname='confirmPassword']"              | "//mat-error" | "This field is required" |
      | " " | "//*[@formcontrolname='password']" | "//*[@formcontrolname='confirmPassword']"              | "//mat-error" | "Whitespaces are not allowed" |
      | " q2w3e" | "//*[@formcontrolname='password']" | "//*[@formcontrolname='confirmPassword']"              | "//mat-error" | "Whitespaces are not allowed" |
      | "aq  23w" | "//*[@formcontrolname='password']" | "//*[@formcontrolname='confirmPassword']"              | "//mat-error" | "Whitespaces are not allowed" |
      | "aq2w3 " | "//*[@formcontrolname='password']" | "//*[@formcontrolname='confirmPassword']"              | "//mat-error" | "Whitespaces are not allowed" |
   #   | "as2345#@$sdggjjas2345#@$sdggjj2wq" | "//*[@formcontrolname='password']" | "//*[@formcontrolname='confirmPassword']"              | "//mat-error" | "This field is required" |
      | "as23" | "//*[@formcontrolname='password']" | "//*[@formcontrolname='confirmPassword']"              | "//mat-error" | "at least 5 characters" |