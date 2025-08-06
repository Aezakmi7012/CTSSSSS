-- Scenario 2: ApplyAnnualFee using explicit cursor
DECLARE
  CURSOR cur_accounts IS
    SELECT AccountID, Balance FROM Accounts;
  v_fee NUMBER := 100; -- Example annual fee
BEGIN
  FOR rec IN cur_accounts LOOP
    UPDATE Accounts SET Balance = Balance - v_fee WHERE AccountID = rec.AccountID;
  END LOOP;
  COMMIT;
END;
/
