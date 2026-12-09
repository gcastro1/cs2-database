-- =====================================================================
-- 05_function.sql
-- Competitive CS2 Database (Team Stardust)
-- Giovanni Castro, Jaxon Constanzo, Noah Garcia, David Rendon
--
-- Purpose: Implements a stored function that calculates the number of
--          match wins a team needs to win a playoff series.
--
-- Function Implemented:
--   * series_wins_needed
--
-- Function Purpose:
--   * Calculates the number of wins required for a majority
--   * Provides a reusable calculation for determining a series winner
--
-- Input Parameters:
--   * p_best_of - Maximum number of matches in the series
--
-- Output:
--   * INT - Number of match wins required to win the series
--
-- Demonstration Queries:
--   * Calculate the wins needed in a best-of-three series
--   * Calculate the wins needed in a best-of-five series
--
-- Run after:
--   01_create_schema.sql
--
-- Expected Result:
--   A best-of-three series requires 2 match wins, and a best-of-five
--   series requires 3 match wins.
-- =====================================================================

CREATE FUNCTION series_wins_needed(p_best_of INT)
RETURNS INT
DETERMINISTIC
NO SQL
RETURN (p_best_of DIV 2) + 1;

-- =====================================================================
-- Demonstration Queries
-- =====================================================================

-- Calculate the wins needed for best-of-three and best-of-five series
SELECT series_wins_needed(3) AS best_of_3,
       series_wins_needed(5) AS best_of_5;