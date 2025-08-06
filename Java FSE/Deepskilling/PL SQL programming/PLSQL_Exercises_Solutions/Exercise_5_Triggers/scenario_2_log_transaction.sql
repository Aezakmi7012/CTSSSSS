-- Scenario 2: Trigger to log transactions in AuditLog
CREATE TABLE AuditLog (
    LogID NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    TransactionID NUMBER,
    LogDate DATE,
    Action VARCHAR2(50)
);

CREATE OR REPLACE TRIGGER LogTransaction
AFTER INSERT ON Transactions
FOR EACH ROW
BEGIN
    INSERT INTO AuditLog (TransactionID, LogDate, Action)
    VALUES (:NEW.TransactionID, SYSDATE, 'Transaction Inserted');
END;
/
