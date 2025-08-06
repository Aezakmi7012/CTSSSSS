-- Scenario 1: ProcessMonthlyInterest procedure for all savings accounts
CREATE OR REPLACE PROCEDURE ProcessMonthlyInterest AS
BEGIN
  FOR rec IN (SELECT AccountID, Balance FROM Accounts WHERE AccountType = 'Savings') LOOP
    UPDATE Accounts
    SET Balance = Balance + (Balance * 1/100)
    WHERE AccountID = rec.AccountID;
  END LOOP;
  COMMIT;
END;
/
