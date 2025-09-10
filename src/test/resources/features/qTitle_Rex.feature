@qTitle @regression
Feature: Quiz Demo


  Background:
    Given I open url "http://ask-qa.portnov.com/#/login"
    Then I should see page title contains "Assessment Control"
    When I type "ask_instr@aol.com" into element with xpath "//*[@formcontrolname='email']"
    And I type "ABC123" into element with xpath "//*[@formcontrolname='password']"
    When I click on element with xpath "//*[@type='submit']"
    And I wait for element with xpath "//mat-icon[contains(text(),'home')]" to be present
    Then element with xpath "//*[@class='info']" should contain text "TEACHER"
    When I click on element with xpath "//*[text()='Quizzes']"
    And I wait for element with xpath "//*[@class='controls']" to be present
    And I wait for 1 sec
    When I click on element with xpath "//*[text()='Create New Quiz']"
    And I wait for 1 sec
    And I wait for element with xpath "//*[@formcontrolname='name']" to be present

  @qTitle_H
  Scenario: Create a Quiz - Happy Path
    When I type "1" into element with xpath "//*[@formcontrolname='name']"
    Then element with xpath "//mat-error" should not be present
    Then element with xpath "//*[text()='add_circle']" should be displayed
    And I wait for 1 sec
    When I clear element with xpath "//*[@formcontrolname='name']"
    When I type "This is a Quiz !@#$%^" into element with xpath "//*[@formcontrolname='name']"
    Then element with xpath "//mat-error" should not be present
    And I wait for 1 sec


  @qTitle_Lead_Trail
  Scenario: Create a Quiz - Leading White Spaces Are Eliminated
    When I type "  This is a Quiz With Leading Spaces   " into element with xpath "//*[@formcontrolname='name']"
    And I click on element with xpath "//*[text()='add_circle']"
    And I wait for 1 sec
    # Select Question Type
    When I click on element with xpath "//*[contains(text(),'Q1')]/../../..//*[contains(text(),'Textual')]"
    And I type "Question 1" into element with xpath "//*[contains(text(),'Q1')]/../../..//*[@formcontrolname='question']"
    Then element with xpath "//*[contains(text(),'Q1')]" should contain text "Question 1"
    When I click on element with xpath "//span[normalize-space()='Save']"
    And I wait for element with xpath "//*[@class='controls']" to be present
    And I wait for 1 sec
    # I want to search for exact text instead of contains to verify no leading spaces
    # //mat-panel-title[text()='This is a Quiz With Leading Spaces']
    Then element with xpath "//mat-panel-title[(text()='This is a Quiz With Leading Spaces']" should be displayed

  @qTitle_Lead_Trail
  Scenario: Cleanup
    And I wait for 1 sec
    When I click on element with xpath "//button[@class='mat-raised-button mat-primary']"
    And I wait for element with xpath "//*[@class='controls']" to be present
    And I wait for 1 sec
    When I click on element with xpath "//mat-panel-title[contains(text(),'This is a Quiz With Leading Spaces')]"
    And I wait for 1 sec
    # Delete Quiz
    When I click on element with xpath "//mat-panel-title[contains(text(),'This is a Quiz With Leading Spaces')]/../../..//*[text()='Delete']"
    And I wait for element with xpath "//ac-modal-confirmation" to be present
    And I click on element with xpath "//ac-modal-confirmation/..//*[text()='Delete']"
    And I wait for 1 sec
    Then element with xpath "//mat-panel-title[contains(text(),'This is a Quiz With Leading Spaces')]" should not be present


  @qTitle_max
  Scenario: Create a Quiz - Error Scenarios
    When I type "" into element with xpath "//*[@formcontrolname='name']"
    And I click on element with xpath "//form"
    And I wait for 1 sec
    Then element with xpath "//mat-error" should contain text "This field is required"
    And I wait for 1 sec
    When I type "kladsjflksjfklsdjfdkf akdjfljaslkfjasdlfjlsadjfsadlfjsdklf kadjflsajdklfjsaldkfjlkasdjfklasdjflkjaslkfjsadlkadfj kajfkljaslkladsjflksjfklsdjfdkf akdjfljaslkfjasdlfjlsadjfsadlfjsdklf kadjflsajdklfjsaldkfjlkasdjfklasdjflkjaslkfjsadlkadfj kajfkljaslkladsjflksjfklsdjfdkf akdjfljaslkfjasdlfjlsadjfsadlfjsdklf kadjflsajdklfjsaldkfjlkasdjfklasdjflkjaslkfjsadlkadfj kajfkljaslkladsjflksjfklsdjfdkf akdjfljaslkfjasdlfjlsadjfsadlfjsdklf kadjflsajdklfjsaldkfjlkasdjfklasdjflkjaslkfjsadlkadfj kajfkljaslkladsjflksjfklsdjfdkf akdjfljaslkfjasdlfjlsadjfsadlfjsdklf kadjflsajdklfjsaldkfjlkasdjfklasdjflkjaslkfjsadlkadfj kajfkljaslkladsjflksjfklsdjfdkf akdjfljaslkfjasdlfjlsadjfsadlfjsdklf kadjflsajdklfjsaldkfjlkasdjfklasdjflkjaslkfjsadlkadfj kajfkljaslkladsjflksjfklsdjfdkf akdjfljaslkfjasdlfjlsadjfsadlfjsdklf kadjflsajdklfjsaldkfjlkasdjfklasdjflkjaslkfjsadlkadfj kajfkljaslkladsjflksjfklsdjfdkf akdjfljaslkfjasdlfjlsadjfsadlfjsdklf kadjflsajdklfjsaldkfjlkasdjfklasdjflkjaslkfjsadlkadfj kajfkljaslkladsjflksjfklsdf" into element with xpath "//*[@formcontrolname='name']"
    And I wait for 3 sec
    # Failed AUG25-251
    Then element with xpath "/mat-error" should contain text "This text is too long"