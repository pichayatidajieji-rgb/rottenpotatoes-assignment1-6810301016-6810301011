Feature: Enforce movie release policy

  Scenario: Happy path movie meets the release policy
    Given I am adding a movie "New Release" rated "PG-13" released in 2025
    When I submit the movie
    Then the movie "New Release" should be accepted

  Scenario: Sad path movie violates the release policy
    Given I am adding a movie "Invalid Movie" rated "R" released in 1920
    When I submit the movie
    Then the movie should be rejected