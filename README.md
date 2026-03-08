# 🏦 Banking Application — QA Testing

Complete QA testing documentation for a Banking Web Application covering Account Creation, Fund Transfer, and Transaction History modules.

---

## 📋 Project Overview

| Field | Details |
|-------|---------|
| **Application** | Banking Web Application |
| **Testing Type** | Manual — Functional, Negative, Boundary Value Analysis |
| **Modules Tested** | Account Creation, Fund Transfer, Transaction History |
| **Total Test Cases** | 45 |
| **Bugs Found** | 8 |
| **Tools Used** | JIRA, Postman, MySQL, Excel |
| **Tester** | Sachin Maurya |

---

## 📁 Folder Structure

```
banking-app-qa-testing/
│
├── Test-Cases/
│   ├── AccountCreation_TestCases.xlsx      # 15 test cases
│   ├── FundTransfer_TestCases.xlsx         # 15 test cases
│   └── TransactionHistory_TestCases.xlsx   # 15 test cases
│
├── Bug-Reports/
│   └── Bug_Report.xlsx                     # 8 bugs logged
│
├── Test-Summary/
│   └── Test_Summary_Report.xlsx            # Execution summary
│
└── SQL-Queries/
    └── validation_queries.sql              # DB validation queries
```

---

## ✅ Test Execution Summary

| Module | Total | Passed | Failed | Pass % |
|--------|-------|--------|--------|--------|
| Account Creation | 15 | 14 | 1 | 93% |
| Fund Transfer | 15 | 13 | 2 | 87% |
| Transaction History | 15 | 12 | 3 | 80% |
| **Total** | **45** | **39** | **6** | **87%** |

---

## 🐛 Defect Summary

| Bug ID | Module | Title | Severity | Status |
|--------|--------|-------|----------|--------|
| BUG_B_001 | Account | Welcome email not sent | Medium | Open |
| BUG_B_002 | Transfer | Account not locked after wrong OTP | High | Open |
| BUG_B_003 | Transfer | NEFT after hours not queued | Medium | In Progress |
| BUG_B_004 | Transaction | Running balance missing | High | Open |
| BUG_B_005 | Transaction | Excel download fails | Medium | Open |
| BUG_B_006 | Security | Session not expiring | Critical | Open |
| BUG_B_007 | UI | Mobile layout broken | Low | Fixed |
| BUG_B_008 | Security | SQL injection not blocked | Critical | Open |

---

## 🧪 Testing Types Performed

- ✅ Functional Testing
- ✅ Negative Testing
- ✅ Boundary Value Analysis
- ✅ Database Validation (MySQL)
- ✅ Security Testing (SQL Injection)
- ✅ API Testing (Postman)
- ✅ Regression Testing
- ✅ Smoke & Sanity Testing

---

## 🛠️ Tools Used

| Tool | Purpose |
|------|---------|
| Excel | Test case design |
| JIRA | Bug tracking |
| MySQL | Database validation |
| Postman | API testing |
| Chrome DevTools | Network & UI inspection |

---

## 👨‍💻 Author

**Sachin Maurya**
- 📧 officialsachin2k4@gmail.com
- 💼 [LinkedIn](https://linkedin.com/in/sachin-mourya)
- 🐙 [GitHub](https://github.com/sachn2k4)
