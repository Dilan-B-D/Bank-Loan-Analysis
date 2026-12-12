Use Bank_Loan_DB
GO

SELECT * FROM Bank_loan_data

-------------------------------------------------------
--Total loan applications
SELECT COUNT(id) AS Total_Loan_Applications
FROM Bank_loan_data

--MTD Loan application
SELECT COUNT(id) AS MTD_Total_Loan_Application
FROM Bank_loan_data
WHERE MONTH(issue_date) = 12 AND YEAR(issue_date) = 2021

--Previous Month to date loan application
SELECT COUNT(id) AS PMTD_Total_Application
FROM Bank_loan_data
WHERE MONTH(issue_date) = 11
--------------------------------------------------------------

--Total Funded Amount
SELECT SUM(loan_amount) AS Total_Funded_amount 
FROM Bank_loan_data

--MTD_Total_funded_amount
SELECT SUM(loan_amount) AS MTD_Total_Funded_amount
FROM Bank_loan_data
WHERE MONTH(issue_date) = 12

--PMTD Total_funded_amount
SELECT SUM(loan_amount) AS PMTD_Total_Funded_amount
FROM Bank_loan_data
WHERE MONTH(issue_date) = 11

---------------------------------------------------
--Total_Amount_Received

SELECT SUM(total_payment) AS Total_amount_received
FROM Bank_loan_data

--MTD Total_Amount_received

SELECT SUM(total_payment) AS MTD_Total_amount_received
FROM Bank_loan_data
WHERE MONTH(issue_date)=12

--PMTD Total_Amount_received

SELECT SUM(total_payment) AS MTD_Total_amount_received
FROM Bank_loan_data
WHERE MONTH(issue_date)=11
-----------------------------------------------------------------

--Average Intrest Rate
SELECT ROUND(AVG(int_rate),4) *100 AS Avg_int_rate
FROM Bank_loan_data

--MTD_Avg_Intrest_rate
SELECT ROUND(AVG(int_rate),4) * 100 AS MTD_avg_int_rate
FROM Bank_loan_data
WHERE MONTH(issue_date) = 12

--PMTD_Avg_Intrest_rate
SELECT ROUND(AVG(int_rate),4) * 100 AS PMTD_avg_int_rate
FROM Bank_loan_data
WHERE MONTH(issue_date) = 11
------------------------------------------------------------

--AVG DTI
SELECT AVG(dti)*100 AS Avg_dti 
FROM Bank_loan_data

--MTD_Avg_Dti
SELECT AVG(dti)*100 AS MTD_avg_dti
FROM Bank_loan_data
WHERE MONTH(issue_date) = 12

--PMTD_Avg_Dti
SELECT AVG(dti)*100 AS PMTD_Avg_dti
FROM Bank_loan_data
WHERE MONTH(issue_date) = 11
--------------------------------------------------

--GOOD LOAN ISSUED

--Good Loan Percentage
SELECT
	(COUNT(CASE WHEN loan_status = 'Fully Paid' OR loan_status = 'Current' THEN id
	END) * 100) / COUNT(id) 
	AS Good_Loan_Percentage
FROM Bank_loan_data


--GOOD Loan Application
SELECT COUNT(id) AS Good_loan_applicationS 
FROM Bank_loan_data
WHERE loan_status = 'Fully Paid' OR loan_status = 'Current'

--GOOD Loan funded Amount
SELECT SUM(loan_amount) AS Good_Loan_Funded_amount
FROM Bank_loan_data
WHERE loan_status = 'Fully Paid' OR loan_status = 'Current'

--GOOD Loan Amount received
SELECT SUM(total_payment) AS Good_loan_amount_received
FROM Bank_loan_data
WHERE loan_status = 'Fully Paid' OR loan_status = 'Current'

----------------------------------------------------------------
--BAD LOAN ISSUED


--Bad loan percentage
SELECT
	(COUNT(CASE WHEN loan_status = 'Charged Off' THEN id 
	END) * 100)/ COUNT(id) 
	AS Bad_Loan_Percentage
FROM Bank_loan_data

--Bad loan applications

SELECT COUNT(id) AS Bad_Loan_Applications
FROM Bank_loan_data
WHERE loan_status = 'Charged Off'

--Bad_Loan Funded Amount

SELECT SUM(loan_amount) AS Bad_Loan_Funded_amount 
FROM Bank_loan_data
WHERE loan_status = 'Charged Off'

--Bad Loan Amount Received
SELECT SUM(total_payment) AS Bad_loan_amount_received
FROM Bank_loan_data
WHERE loan_status = 'Charged Off'
-----------------------------------------------------------------

--LOAN STATUS

SELECT
	loan_status,
	COUNT(id) AS Loan_count,
	SUM(total_payment) AS Total_Amount_Received,
	SUM(loan_amount) AS Total_Funded_Amount,
	AVG(int_rate * 100) AS Interest_Rate,
	AVG(dti * 100) AS DTI
FROM Bank_loan_data
GROUP BY loan_status


--MTD
SELECT
	loan_status,
	COUNT(id) AS MTD_Loan_count,
	SUM(total_payment) AS MTD_Total_Amount_Received,
	SUM(loan_amount) AS MTD_Total_Funded_Amount
FROM Bank_loan_data
WHERE MONTH(issue_date)= 12
GROUP BY loan_status

-----------------------------------------------------------
--       | BANK LOAN REPORT | OVERVIEW  --

--MONTH
SELECT 
	MONTH(issue_date) AS MONTH_NUMBER,
	DATENAME(MONTH,issue_date) AS Month_name,
	COUNT(id) AS Total_Loan_Applications,
	SUM(loan_amount) AS Total_Funded_Amount,
	SUM(total_payment) AS Total_Amount_Received
FROM Bank_loan_data
GROUP BY MONTH(issue_date), DATENAME(MONTH, issue_date)
ORDER BY MONTH(issue_date)


--STATE
SELECT
	address_state AS state,
	COUNT(id) AS Total_Loan_Applications,
	SUM(loan_amount) AS Total_Funded_Amount,
	SUM(total_payment) AS Total_Amount_Received
FROM Bank_loan_data
GROUP BY address_state
ORDER BY address_state

--TERM
SELECT
	term AS TERM,
	COUNT(id) AS Total_Loan_Applications,
	SUM(loan_amount) AS Total_Funded_Amount,
	SUM(total_payment) AS Total_Received_amount
FROM Bank_loan_data
GROUP BY term
ORDER BY term


--EMPLOYEE LENGTH
SELECT 
	emp_length AS Employee_Length,
	COUNT(id) AS Total_Loan_Applications,
	SUM(loan_amount) AS Total_funded_amount,
	SUM(total_payment) AS Total_Amount_Received
from Bank_loan_data
GROUP BY emp_length
ORDER BY emp_length


--PURPOSE
SELECT 
	purpose AS PURPOSE,
	COUNT(id) AS Total_Loan_Applications,
	SUM(loan_amount) AS Total_Funded_Amount,
	SUM(total_payment) AS Total_Amount_Received
FROM Bank_loan_data
GROUP BY purpose
ORDER BY purpose


--HOME OWNERSHIP
SELECT 
	home_ownership AS Home_Ownership,
	COUNT(id) AS Total_loan_applications,
	SUM(loan_amount) AS Total_funded_amount,
	SUM(total_payment) AS Total_amount_received
FROM Bank_loan_data
GROUP BY home_ownership
ORDER BY home_ownership


--MULTIPLE FILTERS

SELECT
	purpose AS PURPOSE,
	COUNT(id) AS Total_Loan_Applications,
	SUM(loan_amount) AS Total_Funded_amount,
	SUM(total_payment) AS Total_Amount_Received47
FROM Bank_loan_data
WHERE grade = 'A'
GROUP BY purpose
ORDER BY purpose
