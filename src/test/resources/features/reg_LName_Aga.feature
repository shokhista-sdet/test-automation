
@lastname @regression
Feature: Registration Last Name

  Background:
    Given I open url "http://ask-qa.portnov.com/#/registration"
    Then I should see page title contains "Assessment Control"
    When I type "Dowboy25279@armyspy.com" into element with xpath "//*[@formcontrolname='email']"
    And I type "AUG" into element with xpath "//*[@formcontrolname='group']"
    When I type "abcde" into element with xpath "//*[@formcontrolname='password']"
    And I type "abcde" into element with xpath "//*[@formcontrolname='confirmPassword']"


  @smoke @lastname_min
  Scenario: Last Name - Only 1 Character Allowed
    When I type "Agnieszka" into element with xpath "//*[@formcontrolname='firstName']"
    And I type "B" into element with xpath "//*[@formcontrolname='lastName']"
    When I click on element with xpath "//*[@type='submit']"
    And I wait for element with xpath "//ac-registration-confirmation-page" to be present
    Then element with xpath "//h4" should contain text "You have been Registered."

  @smoke @lastname-char
  Scenario: Last Name - Allowable characters: Alphanumeric & Special characters
    When I type "Agnieszka" into element with xpath "//*[@formcontrolname='firstName']"
    And I type "B@R1!K" into element with xpath "//*[@formcontrolname='lastName']"
    When I click on element with xpath "//*[@type='submit']"
    And I wait for element with xpath "//ac-registration-confirmation-page" to be present
    Then element with xpath "//h4" should contain text "You have been Registered"

  @smoke @lastname_max
  Scenario: Last Name - Max 254 characters (When the First name 1 char) Happy Path
    When I type "A" into element with xpath "//*[@formcontrolname='firstName']"
    And I type "OnlineCharacteCountToolansnjkdngkdngfhglkfhgohfgopsijhgophdfpohsopfjpsojfgodjfodsjfodjljfldj;ajf[sangkdngidhgishfilxhgfkdhgdighkgnxkbvnkdhfgosihfpsihgfoshgidshgidhgdohgidhgdighdihgdihdghdioghdifhgdohgiosfhgisdhgoshgsiosdhgsdghdighsihgisghisghgishgsihgiog" into element with xpath "//*[@formcontrolname='lastName']"
    When I click on element with xpath "//*[@type='submit']"
    And I wait for element with xpath "//ac-registration-confirmation-page" to be present
    Then element with xpath "//h4" should contain text "You have been Registered"


  @smoke @lastname_outline
  Scenario Outline: Last Name - Field Required, can't be empty
    When I type <text> into element with xpath <fName>
    And I type <text1> into element with xpath <lName>
    When I click on element with xpath "//*[@type='submit']"
    And I wait for 2 sec
    Then element with xpath <error> should contain text <error-message>
    Examples:
      | text        | fName                               | text1 | lName                             | error                                             | error-message                    |
      | "Agnieszka" | "//*[@formcontrolname='firstName']" | ""    | "//*[@formcontrolname='lastName']" | "//mat-error[@class='mat-error ng-star-inserted']" | "This field is required" |
      | "Agnieszka" | "//*[@formcontrolname='firstName']" | " "    | "//*[@formcontrolname='lastName']" | "//mat-error[@class='mat-error ng-star-inserted']" | "Whitespaces are not allowed" |
      | "Agnieszka" | "//*[@formcontrolname='firstName']" | " Smith"    | "//*[@formcontrolname='lastName']" | "//mat-error[@class='mat-error ng-star-inserted']" | "Whitespaces are not allowed" |
      | "Agnieszka" | "//*[@formcontrolname='firstName']" | "Smith "    | "//*[@formcontrolname='lastName']" | "//mat-error[@class='mat-error ng-star-inserted']" | "Whitespaces are not allowed" |
      | "Agnieszka" | "//*[@formcontrolname='firstName']" | "S m "    | "//*[@formcontrolname='lastName']" | "//mat-error[@class='mat-error ng-star-inserted']" | "Whitespaces are not allowed" |
      | "A" | "//*[@formcontrolname='firstName']" | "OnlineCharacteCountToolansnjkdngkdngfhglkfhgohfgopsijhgophdfpohsopfjpsojfgodjfodsjfodjljfldj;ajf[sangkdngidhgishfilxhgfkdhgdighkgnxkbvnkdhfgosihfpsihgfoshgidshgidhgdohgidhgdighdihgdihdghdioghdifhgdohgiosfhgisdhgoshgsiosdhgsdghdighsihgisghisghgishgsihgioga" | "//*[@formcontrolname='lastName']" | "//simple-snack-bar" | "too long" |
