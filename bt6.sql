CREATE TABLE accounts (
    account_id SERIAL PRIMARY KEY,
    account_name VARCHAR(50),
    balance NUMERIC
);

INSERT INTO accounts (account_name, balance) VALUES
('SenderAccount', 1000.00),
('ReceiverAccount', 500.00);

BEGIN TRANSACTION;

DECLARE transfer_amount NUMERIC := 200.00;
DECLARE sender_id INT := 1;
DECLARE receiver_id INT := 2;
DECLARE sender_balance NUMERIC;

SELECT balance INTO sender_balance FROM accounts WHERE account_id = sender_id FOR UPDATE;

IF sender_balance >= transfer_amount THEN
    -- a. Trừ tiền từ tài khoản gửi
    UPDATE accounts SET balance = balance - transfer_amount WHERE account_id = sender_id;

    -- b. Cộng tiền vào tài khoản nhận
    UPDATE accounts SET balance = balance + transfer_amount WHERE account_id = receiver_id;

    -- c. Hoàn tất giao dịch (lưu thay đổi)
    COMMIT;
    SELECT 'Transaction successful. Money transferred.' AS status;
ELSE
    ROLLBACK;
    SELECT 'Transaction failed. Insufficient funds.' AS status;
END IF;

SELECT * FROM accounts;