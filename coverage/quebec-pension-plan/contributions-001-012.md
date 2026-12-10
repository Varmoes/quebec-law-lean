# Contribution exemptions and payroll deductions

[Chapter coverage](README.md) · [Lean models](../../QuebecLaw/QuebecPensionPlan/Contributions001To012.lean) · [Checked examples](../../QuebecLaw/QuebecPensionPlan/Contributions001To012Examples.lean)

Positions 1–12 in the January 1, 2025 French and English LégisQuébec archive of the Regulation respecting contributions to the Québec Pension Plan. Each model requires verification that the edition and provision apply to the payroll event. The twelve provisions are modeled in part. Section 1 contains a nested revoked paragraph in both editions, which is outside the modeled scope. Neither edition flags a deferred provision in this range. Payroll amounts are represented in cents, with exact fractions where shown. The models independently address classification, exemption, rounding, and withholding bounds. Independent legal review remains open.

| Provision | Status | Modeled scope | Publisher date FR / EN | XML identifiers FR / EN | Remaining work |
|---|---|---|---|---|---|
| R-9, r. 2, s. 1 | Partial | Non-continuous employment classification and eligible employer conditions. | `20170412` / `20170412` | `22530` / `22505` | Model the other definitions and preserve the nested revoked paragraph as archival history. |
| R-9, r. 2, s. 2 | Partial | Exact continuous-job exemption fraction for regular and irregular pay. | `20120901` / `20120901` | `22531` / `22506` | Verify annual pay periods and count days in current year for irregular pay periods. |
| R-9, r. 2, s. 3 | Partial | Continuous-job floors of one fifty-third or one fifty-second. | `20120901` / `20120901` | `22532` / `22507` | Determine applicable paragraph and apply the floor before cent truncation. |
| R-9, r. 2, s. 4 | Partial | Non-continuous pay fractions of one two-thousandth by hour or one two-hundred-fortieth by day. | `20120901` / `20120901` | `22533` / `22508` | Extend whole pay units to verified fractional hours or days as applicable. |
| R-9, r. 2, s. 5 | Partial | Fractional cent of exemption discarded. | `20120901` / `20120901` | `22534` / `22509` | Combine the exemption calculation, floor and cent conversion. |
| R-9, r. 2, s. 6 | Partial | Combined deduction rate method, full table from 1987 and single use of payroll exemption. | `20250101` / `20250101` | `22535` / `22510` | Model Minister’s alternative Tables A and B and statutory subject wages cross-reference. |
| R-9, r. 2, s. 7 | Partial | Half-cent rounding for combined deduction. | `20120901` / `20120901` | `22536` / `22511` | Apply combined minimum and annual ceiling in the applicable payroll context. |
| R-9, r. 2, s. 7.1 | Partial | At least one cent under ordinary rate and rounding method when pay exceeds exemption. | `20200401` / `20200401` | `22537` / `22512` | Verify applicability of rate route and remaining annual ceiling. |
| R-9, r. 2, s. 8 | Partial | Ordinary combined cap after deducting prior amounts. | `20250101` / `20250101` | `22538` / `22513` | Calculate comparable-plan weighted deductions, fractional amounts, and predecessor employer rules. |
| R-9, r. 2, s. 8.1 | Partial | Second additional contribution rate method at 4% from 2024. | `20240101` / `20240101` | `238664` / `238667` | Model alternative Schedule C and integrate rounding, annual ceiling and subject wage classification. |
| R-9, r. 2, s. 8.2 | Partial | Half-cent rounding for second additional deduction. | `20240101` / `20240101` | `238665` / `238668` | Integrate with method and ceiling when computing actual payroll deductions. |
| R-9, r. 2, s. 8.3 | Partial | Ordinary second additional ceiling at 4% less verified preceding deductions in whole cents. | `20240101` / `20240101` | `238666` / `238669` | Model weighted similar-plan amount, fractions, predecessor reimbursement and successor employer route. |
