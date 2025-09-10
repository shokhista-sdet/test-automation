@quiz @sc_showStopper @regression
Feature: Single Question - Show Stopper

  Background:
    Given I open url "http://ask-qa.portnov.com/#/login"
    Then I should see page title contains "Assessment Control"
    When I type "ask_instr@aol.com" into element with xpath "//input[@placeholder='Email *']"
    And I type "ABC123" into element with xpath "//input[@placeholder='Password *']"
    Then I click on element using JavaScript with xpath "//*[contains(text(), 'Sign In')]"
    And I wait for element with xpath "//mat-icon[contains(text(),'home')]" to be present
    Then element with xpath "//*[@class='info']" should contain text "TEACHER"
    When I click on element using JavaScript with xpath "//*[contains(text(),'Quizzes')]"
    And I wait for element with xpath "//*[contains(text(),'Create New Quiz')]" to be present
    Then I click on element using JavaScript with xpath "//*[contains(text(),'Create New Quiz')]"
    And I wait for element with xpath "//*[@placeholder = 'Title Of The Quiz *']" to be present
    When I type "ZZ Quiz Automation" into element with xpath "//*[@placeholder = 'Title Of The Quiz *']"
    Then I click on element using JavaScript with xpath "//*[text() = 'add_circle']"



  @sc_showStopper

  Scenario: Single Question - Show Stopper

  #  Single Question 1 - show-stopper
    When I click on element using JavaScript with xpath "//*[contains(text(),'Q1')]/../../..//*[contains(text(), 'Single')]"
    And I type "Question 1" into element with xpath "//*[contains(text(),'Q1')]/../../.././/*[@placeholder='Question *']"
    Then I type "A" into element with xpath "//*[contains(text(),'Q1')]/../../.././/*[@placeholder='Option 1*']"
    And I type "B" into element with xpath "//*[contains(text(),'Q1')]/../../.././/*[@placeholder='Option 2*']"
    Then I click on element with xpath "//*[contains(text(),'Q1')]/../../.././/*[@placeholder='Option 1*']/../../../../..//mat-radio-button"
    Then element with xpath "//*[contains(text(),'Q1')]/../../.././/*[contains(text(), 'Show-Stopper')]" should be displayed
    And I click on element with xpath "//*[contains(text(),'Q1')]/../../.././/*[contains(text(), 'Show-Stopper')]"
    And I wait for 1 sec
    And element with xpath "//*[contains(text(),'Q1')]" should contain text "*"

# Verify Show-Stopper is one per quiz
# create Quistion 2 and choose it as show-stopper
    When I click on element using JavaScript with xpath "//*[text() = 'add_circle']"
    When I click on element using JavaScript with xpath "//*[contains(text(),'Q2')]/../../..//*[contains(text(), 'Single')]"
    And I wait for 1 sec
    And I type "Question 2" into element with xpath "//*[contains(text(),'Q2')]/../../.././/*[@placeholder='Question *']"
    Then I type "A" into element with xpath "//*[contains(text(),'Q2')]/../../.././/*[@placeholder='Option 1*']"
    And I type "B" into element with xpath "//*[contains(text(),'Q2')]/../../.././/*[@placeholder='Option 2*']"
    Then I click on element with xpath "//*[contains(text(),'Q2')]/../../.././/*[@placeholder='Option 1*']/../../../../..//mat-radio-button"
    And I wait for 1 sec
    Then element with xpath "//*[contains(text(),'Q2')]/../../.././/*[contains(text(), 'Show-Stopper')]" should be displayed
    And I click on element with xpath "//*[contains(text(),'Q2')]/../../.././/*[contains(text(), 'Show-Stopper')]"
    And I wait for 1 sec
    And element with xpath "//*[contains(text(),'Q2')]" should contain text "*"
#  check Question 1 isn't show-stopper anymore
    When I click on element using JavaScript with xpath "//*[contains(text(),'Q1')]"
    And I wait for 1 sec
#  Attempt to verify that check box of Show-Stopper is empty now failed
#  Then element with xpath "//*[contains(text(),'Q1')]/../../.././/*[contains(text(),'Show-Stopper')]/../../../..//*[contains(@class,'anim-checked-unchecked')]" should be present
#  So we check that Q1 doesn't have asterisk anymore
    And element with xpath "//*[contains(text(),'Q1')]" should not contain text "*"

# Save and checking in Preview
    When I click on element with xpath "//span[normalize-space()='Save']"
    Then I wait for element with xpath "//*[@class='controls']" to be present
    And I wait for 1 sec
    Then element with xpath "//mat-panel-title[contains(text(),'ZZ Quiz Automation')]" should be displayed
    When I click on element with xpath "//mat-panel-title[contains(text(),'ZZ Quiz Automation')]"
    Then element with xpath "//mat-panel-title[contains(text(),'ZZ Quiz Automation')]/../../.././/*[contains(@class, 'mat-expansion-panel-content')]" should contain text "2"
    Then element with xpath "//mat-panel-title[contains(text(),'ZZ Quiz Automation')]/../../.././/*[contains(@class, 'mat-expansion-panel-content')]" should contain text "10"
    Then element with xpath "//mat-panel-title[contains(text(),'ZZ Quiz Automation')]/../../.././/*[contains(@class, 'mat-expansion-panel-content')]" should contain text "75"
    When I click on element using JavaScript with xpath "//mat-panel-title[contains(text(),'ZZ Quiz Automation')]/../../.././/*[contains(@class, 'mat-expansion-panel-content')]//span[contains(text(), 'Preview')]"
    And I wait for 1 sec
    Then element with xpath "//*[contains(text(), 'Question 2')]/..//*[contains(text(), 'Show-Stopper')]" should be displayed
    And I wait for 2 sec

#  Delete Quiz
    When I click on element with xpath "//button/span[contains(text(), 'Close')]"
    Then I click on element with xpath "//mat-panel-title[contains(text(),'ZZ Quiz Automation')]/../../..//*[text()='Delete']"
    And I wait for element with xpath "//ac-modal-confirmation" to be present
    And  I click on element with xpath "//ac-modal-confirmation/..//*[text()='Delete']"

    And I wait for 2 sec
