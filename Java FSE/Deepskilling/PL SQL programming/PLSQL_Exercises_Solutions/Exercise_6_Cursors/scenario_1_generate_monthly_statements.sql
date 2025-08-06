-- Scenario 1: GenerateMonthlyStatements using explicit cursor
DECLARE
  CURSOR cur_transactions IS
    SELECT c.CustomerID, c.Name, t.TransactionDate, t.Amount, t.TransactionType
      FROM Customers c
      JOIN Accounts a ON c.CustomerID = a.CustomerID
      JOIN Transactions t ON a.AccountID = t.AccountID
     WHERE EXTRACT(MONTH FROM t.TransactionDate) = EXTRACT(MONTH FROM SYSDATE)
       AND EXTRACT(YEAR FROM t.TransactionDate) = EXTRACT(YEAR FROM SYSDATE)
     ORDER BY c.CustomerID, t.TransactionDate;
  v_last_customer_id NUMBER := NULL;
BEGIN
  FOR rec IN cur_transactions LOOP
    IF v_last_customer_id IS NULL OR v_last_customer_id != rec.CustomerID THEN
      DBMS_OUTPUT.PUT_LINE('Statement for Customer: ' || rec.Name);
      v_last_customer_id := rec.CustomerID;
    END IF;
    DBMS_OUTPUT.PUT_LINE('  Date: ' || TO_CHAR(rec.TransactionDate, 'YYYY-MM-DD') || ', Amount: ' || rec.Amount || ', Type: ' || rec.TransactionType);
  END LOOP;
END;
/
