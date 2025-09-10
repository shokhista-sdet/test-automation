@reg_email @regression
Feature: Registration Demo - Email

  Background:
    Given I open url "http://ask-qa.portnov.com/#/registration"
    Then I should see page title contains "Assessment Control"
    And I type "Isaguirre" into element with xpath "//*[@formcontrolname='lastName']"
    When I type "Rex" into element with xpath "//*[@formcontrolname='firstName']"
    And I type "wwww" into element with xpath "//*[@formcontrolname='group']"
    When I type "12345" into element with xpath " //*[@formcontrolname='password']"
    And I type "12345" into element with xpath "//*[@formcontrolname='confirmPassword']"

  @reg_email_H @smoke
  Scenario: Email Happy Path
    When I type "Agge1985@cuvox.de" into element with xpath "//*[@formcontrolname='email']"
#        verify that password is masked  and copy/paste disabled
    Then element with xpath "//*[@formcontrolname='password']" should have attribute "type" as "password"
    When I click on element with xpath "//*[@type='submit']"
    And I wait for element with xpath "//ac-registration-confirmation-page" to be present
    Then element with xpath "//h4" should contain text "You have been Registered."

  @reg_email_empty
  Scenario: Email - This field is required
    When I type "" into element with xpath "//*[@formcontrolname='email']"
    When I click on element with xpath "//*[@type='submit']"
    Then element with xpath "//mat-error" should be displayed
    And element with xpath "//mat-error" should contain text "This field is required"
    And I wait for 3 sec

  @reg_email_format
  Scenario: Email - Max+1 characters for first portion of email
    When I type "rexkkadklfjalsjfajsfjsadjfadsjfklasjfklaskfldafdafadsfasfdsfadsff@gmail.com" into element with xpath "//*[@formcontrolname='email']"
    When I click on element with xpath "//*[@type='submit']"
    Then element with xpath "//mat-error" should be displayed
    And element with xpath "//mat-error" should contain text "Should be a valid email address"
    And I wait for 3 sec

  @reg_email_format
  Scenario: Email - Max+1 characters for second portion of email
    When I type "rex@akldjflajsfkjadslfjlasdjfkasdjfkljasdkfjasdfjasfljasdjfkalsdjflk.com" into element with xpath "//*[@formcontrolname='email']"
    When I click on element with xpath "//*[@type='submit']"
    Then element with xpath "//mat-error" should be displayed
    And element with xpath "//mat-error" should contain text "Should be a valid email address"
    And I wait for 3 sec

  @reg_email_format
  Scenario: Email - Max+1 characters for third portion of email
    When I type "rex@gmail.akldjflajsfkjadslfjlasdjfkasdjfkljasdkfjasdfjasfljasdjfkalsdjflk" into element with xpath "//*[@formcontrolname='email']"
    When I click on element with xpath "//*[@type='submit']"
    Then element with xpath "//mat-error" should be displayed
    And element with xpath "//mat-error" should contain text "Should be a valid email address"
    And I wait for 3 sec

  @email_white
  Scenario: Email - No White Spaces Allowed
    When I type "rex i@gmail.com" into element with xpath "//*[@formcontrolname='email']"
    When I click on element with xpath "//*[@type='submit']"
    Then element with xpath "//mat-error" should be displayed
    And element with xpath "//mat-error" should contain text "Should be a valid email address"
    And I wait for 3 sec

  @reg_email_max
  Scenario: Email - Max 128 +1 Characters
    When I type "adjflajslfjdsklfjjfaldsdjklfjaslfsaflfslkjf@kadjfklajdflkdslfjladsjflasjlajdfklajslflsjflas.lajdfkljadslfjladsjflajsfdajflkdjsdal" into element with xpath "//*[@formcontrolname='email']"
    When I click on element with xpath "//*[@type='submit']"
    And I wait for 1 sec
    Then element with xpath "//simple-snack-bar" should be displayed
    And element with xpath "//simple-snack-bar" should contain text "Data too long for column 'email' at row 1"
    And I wait for 3 sec

  @reg_email_outline
  Scenario Outline: Email Error Messages
    When I type <text> into element with xpath <email>
    When I click on element with xpath "//*[@type='submit']"
    And I wait for 1 sec
    And element with xpath <error> should contain text <error-message>
    Examples:
      | text | email                               | error        | error-message                  |
      | ""   | "//*[@formcontrolname='email']" | "//mat-error" | "This field is required" |
      | " "   | "//*[@formcontrolname='email']" | "//mat-error" | "Should be a valid email address" |
      | "rexkkadklfjalsjfajsfjsadjfadsjfklasjfklaskfldafdafadsfasfdsfadsff@gmail.com"   | "//*[@formcontrolname='email']" | "//mat-error"| "Should be a valid email address" |
      | "rex@akldjflajsfkjadslfjlasdjfkasdjfkljasdkfjasdfjasfljasdjfkalsdjflk.com"   | "//*[@formcontrolname='email']" | "//mat-error"| "Should be a valid email address" |
      | "rex@gmail.akldjflajsfkjadslfjlasdjfkasdjfkljasdkfjasdfjasfljasdjfkalsdjflk"   | "//*[@formcontrolname='email']" | "//mat-error" | "Should be a valid email address" |
      | "rex i@gmail.com"   | "//*[@formcontrolname='email']" | "//mat-error" | "Should be a valid email address" |
      | " rex@gmail.com"   | "//*[@formcontrolname='email']" | "//mat-error" | "Should be a valid email address" |
      | "rex@gmail.com "   | "//*[@formcontrolname='email']" | "//mat-error" | "Should be a valid email address" |
      | "adjflajslfjdsklfjjfaldsdjklfjaslfsaflfslkjf@kadjfklajdflkdslfjladsjflasjlajdfklajslflsjflas.lajdfkljadslfjladsjflajsfdajflkdjsdal"   | "//*[@formcontrolname='email']" | "//simple-snack-bar" | "Data too long for column 'email' at row 1" |