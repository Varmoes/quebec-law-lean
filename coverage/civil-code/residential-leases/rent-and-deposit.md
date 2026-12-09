# Rent and deposit

[Residential leases](README.md) · [Coverage home](../../README.md)

See also [general lease obligations and repairs](../general-leases/obligations-and-repairs.md) and [repair accounting](../general-leases/repair-accounting-and-transfer.md) for articles 1867 and 1869.

[Civil Code of Québec, articles 1903–1909](https://www.legisquebec.gouv.qc.ca/en/document/cs/CCQ-1991#se:1903)

## Provision status

| Provision | Scope | Index | Version | Model | Mechanical checks | Legal review | Overall |
|---|---|---|---|---|---|---|---|
| CCQ-1991, art. 1903 | Checks that the lease states the rent and checks instalment shape and ordinary or agreed due day. | Indexed | Source snapshot identified; applicability pending | Partial | Passed for modeled scope | Pending | In progress |
| CCQ-1991, art. 1904 | Checks the one-month instalment cap, first-period advance cap, ban on advances for later periods, and bars on specified demands. | Indexed | Source snapshot identified; applicability pending | Partial | Passed for modeled scope | Pending | In progress |
| CCQ-1991, art. 1905 | Flags the ineffectiveness of an acceleration clause. | Indexed | Source snapshot identified; applicability pending | Partial | Passed for modeled scope | Pending | In progress |
| CCQ-1991, art. 1906 | Checks whether adjustment clauses are ineffective during specified fixed-term periods. | Indexed | Source snapshot identified; applicability pending | Partial | Passed for modeled scope | Pending | In progress |
| CCQ-1991, art. 1907 | Checks qualifying deposit procedure and nonperformance grounds, prior notice, and court authorization. | Indexed | Source snapshot identified; applicability pending | Partial | Passed for modeled scope | Pending | In progress |
| CCQ-1991, art. 1908 | Checks classified payee-related grounds, notice, and authorization for rent deposit. | Indexed | Source snapshot identified; applicability pending | Partial | Passed for modeled scope | Pending | In progress |
| CCQ-1991, art. 1909 | Classifies remittance and continued deposit routes, including discretionary remittance for performance. | Indexed | Source snapshot identified; applicability pending | Partial | Passed for modeled scope | Pending | In progress |

## Sources and remaining work

The dates below are publisher XML metadata. Version applicability and legal review remain open.

| Article | Publisher date FR / EN | Remaining work |
|---|---|---|
| 1903 | `19990401` / `20140501` | Validate the total against agreed rent, establish periods, and calculate payment dates. |
| 1904 | `19990401` / `19990401` | Validate each demand, establish the rental period and check tender. Supply comparable rent amounts for one month and for the first payment period. |
| 1905 | `19990401` / `20140501` | Classify the actual clause and its effect. |
| 1906 | `19990401` / `19990401` | Derive actual calendar boundaries and the applicable adjustment frequency. |
| 1907 | `19990401` / `20151101` | Model articles 1867 and 1869, notice validity, serious grounds, and authorization terms. |
| 1908 | `19990401` / `19990401` | Establish eligibility, notice dates, and court findings. |
| 1909 | `19990401` / `19990401` | Establish the required creditor, application, evidence, and actual order. Resolve refusal by a known payee and multiple concurrent deposit grounds. |

[DwellingRent model](../../../QuebecLaw/ResidentialLease/DwellingRent.lean) · [DwellingRent examples](../../../QuebecLaw/ResidentialLease/DwellingRentExamples.lean)
