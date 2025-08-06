-- Scenario 1: Apply 1% discount to loan interest rates for customers above 60 years old
BEGIN
  FOR rec IN (SELECT l.LoanID, l.InterestRate, c.DOB
                FROM Loans l JOIN Customers c ON l.CustomerID = c.CustomerID)
  LOOP
    IF MONTHS_BETWEEN(SYSDATE, rec.DOB) / 12 > 60 THEN
      UPDATE Loans SET InterestRate = InterestRate - 1
      WHERE LoanID = rec.LoanID;
    END IF;
  END LOOP;
END;
/
