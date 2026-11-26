CREATE DATABASE bank_loan_analysis;
USE bank_loan_analysis;

SELECT * FROM finance_1;
SELECT * FROM finance_2;


-- 1. Retreive the loan amount for each year.

SELECT year(issue_d) AS year_of_issue_d, sum(loan_amnt) AS total_loan_amount
FROM finance_1
GROUP BY year_of_issue_d
ORDER BY year_of_issue_d;


-- 2. Retreive the revolution balance for each grade and subgrade.

SELECT grade, sub_grade, sum(revol_bal) AS total_revol_bal
FROM finance_1 INNER JOIN finance_2
ON (finance_1.id = finance_2.id)
GROUP BY grade, sub_grade
ORDER BY grade, sub_grade;


-- 3. Compare the total payment for each verification status.

SELECT verification_status,
concat("$", format(round(sum(total_pymnt)/1000000,2),2),"M") AS total_payment
FROM finance_1 INNER JOIN finance_2
ON (finance_1.id = finance_2.id)
GROUP BY verification_status;


-- 4. Retreive the loan status for each state and last credit pull date.

SELECT addr_state, last_credit_pull_d, loan_status
FROM finance_1 INNER JOIN finance_2
ON (finance_1.id = finance_2.id)
GROUP BY addr_state, last_credit_pull_d, loan_status
ORDER BY last_credit_pull_d;


-- 5. Retreive the last payment amount for each home ownership type and last payment date.

SELECT home_ownership, last_pymnt_d, 
concat("$", format(round(sum(last_pymnt_amnt)/1000,2),2),"K") AS total_last_payment
FROM finance_1 INNER JOIN finance_2
ON (finance_1.id = finance_2.id)
GROUP BY home_ownership, last_pymnt_d
ORDER BY last_pymnt_d DESC, home_ownership DESC;

