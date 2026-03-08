-- =====================================================
-- BANKING APPLICATION — DATABASE VALIDATION QUERIES
-- Prepared by: Sachin Maurya
-- Purpose: Backend data validation during QA Testing
-- =====================================================

-- =====================================================
-- 1. ACCOUNT CREATION VALIDATION
-- =====================================================

-- Check if new account was created
SELECT account_id, account_number, full_name, email, account_type, status, created_at
FROM accounts
WHERE email = 'sachin@gmail.com'
ORDER BY created_at DESC
LIMIT 1;

-- Verify account number is unique
SELECT COUNT(*) as duplicate_count
FROM accounts
WHERE account_number = '123456789012';

-- Check account status after KYC
SELECT account_id, full_name, kyc_status, account_status
FROM accounts
WHERE email = 'sachin@gmail.com';

-- Verify minimum age (18+)
SELECT full_name, date_of_birth,
       TIMESTAMPDIFF(YEAR, date_of_birth, CURDATE()) AS age
FROM accounts
WHERE TIMESTAMPDIFF(YEAR, date_of_birth, CURDATE()) < 18;

-- Count total accounts created today
SELECT COUNT(*) as accounts_today
FROM accounts
WHERE DATE(created_at) = CURDATE();

-- =====================================================
-- 2. FUND TRANSFER VALIDATION
-- =====================================================

-- Verify transfer was recorded in transactions table
SELECT txn_id, from_account, to_account, amount, txn_type, status, txn_date
FROM transactions
WHERE from_account = '123456789012'
ORDER BY txn_date DESC
LIMIT 5;

-- Check sender balance after transfer
SELECT account_number, full_name, balance
FROM accounts
WHERE account_number = '123456789012';

-- Check receiver balance after transfer
SELECT account_number, full_name, balance
FROM accounts
WHERE account_number = '987654321001';

-- Verify debit and credit both recorded
SELECT txn_type, COUNT(*) as count, SUM(amount) as total
FROM transactions
WHERE txn_date >= CURDATE()
GROUP BY txn_type;

-- Check daily transfer limit not exceeded
SELECT from_account, SUM(amount) as total_transferred_today
FROM transactions
WHERE from_account = '123456789012'
  AND DATE(txn_date) = CURDATE()
  AND txn_type = 'DEBIT'
GROUP BY from_account;

-- Find failed transactions
SELECT txn_id, from_account, amount, status, failure_reason, txn_date
FROM transactions
WHERE status = 'FAILED'
ORDER BY txn_date DESC
LIMIT 10;

-- =====================================================
-- 3. TRANSACTION HISTORY VALIDATION
-- =====================================================

-- Get all transactions for an account
SELECT txn_id, txn_type, amount, balance_after, description, txn_date
FROM transactions
WHERE account_number = '123456789012'
ORDER BY txn_date DESC;

-- Filter transactions by date range
SELECT txn_id, txn_type, amount, txn_date
FROM transactions
WHERE account_number = '123456789012'
  AND txn_date BETWEEN '2026-01-01' AND '2026-03-08'
ORDER BY txn_date DESC;

-- Get mini statement (last 5 transactions)
SELECT txn_id, txn_type, amount, description, txn_date
FROM transactions
WHERE account_number = '123456789012'
ORDER BY txn_date DESC
LIMIT 5;

-- Verify running balance calculation
SELECT txn_id, amount, txn_type,
       SUM(CASE WHEN txn_type='CREDIT' THEN amount ELSE -amount END)
       OVER (PARTITION BY account_number ORDER BY txn_date) AS running_balance,
       txn_date
FROM transactions
WHERE account_number = '123456789012'
ORDER BY txn_date;

-- =====================================================
-- 4. SECURITY VALIDATION QUERIES
-- =====================================================

-- Check failed login attempts
SELECT user_id, email, failed_attempts, locked_until
FROM users
WHERE email = 'sachin@gmail.com';

-- Find accounts locked due to wrong OTP
SELECT account_id, email, otp_attempts, is_locked, locked_at
FROM accounts
WHERE otp_attempts >= 3;

-- Detect suspicious activity (large transfers)
SELECT txn_id, from_account, amount, txn_date
FROM transactions
WHERE amount > 100000
  AND DATE(txn_date) = CURDATE()
ORDER BY amount DESC;

-- Check session timeout records
SELECT session_id, user_id, login_time, last_activity, is_active
FROM user_sessions
WHERE user_id = 1
ORDER BY login_time DESC;

-- =====================================================
-- 5. NEGATIVE TEST DATA CLEANUP
-- =====================================================

-- Count test accounts (for cleanup after testing)
SELECT COUNT(*) as test_accounts
FROM accounts
WHERE email LIKE '%test%'
   OR full_name LIKE '%Test%';

-- Verify no duplicate transactions
SELECT txn_id, from_account, to_account, amount, txn_date, COUNT(*) as duplicates
FROM transactions
GROUP BY from_account, to_account, amount, txn_date
HAVING COUNT(*) > 1;
