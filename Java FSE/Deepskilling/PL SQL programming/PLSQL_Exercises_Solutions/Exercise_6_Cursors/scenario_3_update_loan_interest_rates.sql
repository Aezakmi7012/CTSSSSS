-- Scenario 3: UpdateLoanInterestRates using explicit cursor
DECLARE
  CURSOR cur_loans IS
    SELECT LoanID, InterestRate FROM Loans;
  v_new_rate NUMBER;
BEGIN
  FOR rec IN cur_loans LOOP
    -- Example policy: increase all rates by 0.5%
    v_new_rate := rec.InterestRate + 0.5;
    UPDATE Loans SET InterestRate = v_new_rate WHERE LoanID = rec.LoanID;
  END LOOP;
  COMMIT;
END;
/
