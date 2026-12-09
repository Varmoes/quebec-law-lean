# Low-rental housing

[Residential leases](README.md) · [Coverage home](../../README.md)

## Provision status

| Provision | Scope | Index | Version | Model | Mechanical checks | Legal review | Overall |
|---|---|---|---|---|---|---|---|
| CCQ-1991, art. 1984 | Low-rental housing classification and the register and list exception. | Indexed | Source snapshot identified; applicability pending | Partial | Passed for modeled scope | Pending | In progress |
| CCQ-1991, art. 1985 | Application register, eligibility list and vacancy duties. | Indexed | Source snapshot identified; applicability pending | Partial | Passed for modeled scope | Pending | In progress |
| CCQ-1991, art. 1986 | Review of applications and eligibility listings. | Indexed | Source snapshot identified; applicability pending | Partial | Passed for modeled scope | Pending | In progress |
| CCQ-1991, art. 1987 | Review of misallocation and potential housing orders. | Indexed | Source snapshot identified; applicability pending | Partial | Passed for modeled scope | Pending | In progress |
| CCQ-1991, art. 1988 | Allocation following a misrepresentation. | Indexed | Source snapshot identified; applicability pending | Partial | Passed for modeled scope | Pending | In progress |
| CCQ-1991, art. 1989 | Re-entry on the eligibility list and contest reference event. | Indexed | Source snapshot identified; applicability pending | Partial | Passed for modeled scope | Pending | In progress |
| CCQ-1991, art. 1990 | Relocation to an appropriate unit and review of notice. | Indexed | Source snapshot identified; applicability pending | Partial | Passed for modeled scope | Pending | In progress |
| CCQ-1991, art. 1991 | Loss of automatic renewal when low-rental allocation eligibility ceases. | Indexed | Source snapshot identified; applicability pending | Partial | Passed for modeled scope | Pending | In progress |
| CCQ-1991, art. 1992 | Rent-increase notice and review of rent fixed contrary to the bylaws. | Indexed | Source snapshot identified; applicability pending | Partial | Passed for modeled scope | Pending | In progress |
| CCQ-1991, art. 1993 | Contest and deemed acceptance of modification or resiliation. | Indexed | Source snapshot identified; applicability pending | Partial | Passed for modeled scope | Pending | In progress |
| CCQ-1991, art. 1994 | Rent reduction after a change and restoration of prior rent. | Indexed | Source snapshot identified; applicability pending | Partial | Passed for modeled scope | Pending | In progress |
| CCQ-1991, art. 1995 | Assignment and subletting restrictions and lessee resiliation notice. | Indexed | Source snapshot identified; applicability pending | Partial | Passed for modeled scope | Pending | In progress |

## Articles 1984–1990 low-rental housing allocation

| Provision | Mechanically checked scope | Open work |
|---|---|---|
| 1984 | Checks the three paths to low-rental status and the exception to application register and list rules for a qualifying association selection where SHQ contributes to rent. | Derive qualifying ownership, subsidy, bylaw rent, and association status. |
| 1985 | Checks current registers and lists and the obligation to offer vacant units to eligible listed people in line with the bylaws. | Formalize the relevant allocation bylaws and their interaction with local bylaws. |
| 1986 | Selects the one-month reference event and potential corrective order for denial, removal or misclassification. | Determine bylaw compliance, evidence and actual dates. |
| 1987 | Checks one-month review eligibility, ordinary and urgent housing orders, and excess rent on equivalent housing. | Establish entitlement, urgency, equivalent housing and the court order. |
| 1988 | Checks a timely application within two months of learning of the misrepresentation, and whether it changed the allocation or terms. | Establish the causal counterfactual, discovery and filing dates. |
| 1989 | Checks right to seek re-entry and selects the reference event for a one-month challenge. | Verify how receipt of notice applies to a wrong-category allocation and compute the dates. |
| 1990 | Checks appropriate relocation on three months' notice and one-month review from receipt. | Verify the unit and actual service and review dates. |

French publisher metadata is `19990401` throughout articles 1984–1990.
English metadata is `20151101` for articles 1984 and 1988, `20140501` for
articles 1985–1987 and 1989, and `20160406` for article 1990.
Version applicability and Québec jurist review remain pending for the
departure, student-housing and low-rental models above.
[Articles 1984–1990](https://www.legisquebec.gouv.qc.ca/en/document/cs/CCQ-1991#se:1984)
· [Eligibility model](../../../QuebecLaw/ResidentialLease/LowRentalEligibility.lean)
· [Eligibility examples](../../../QuebecLaw/ResidentialLease/LowRentalEligibilityExamples.lean)
· [Continuation model](../../../QuebecLaw/ResidentialLease/LowRentalContinuation.lean)
· [Continuation examples](../../../QuebecLaw/ResidentialLease/LowRentalContinuationExamples.lean)

## Articles 1991–1995 low-rental lease changes

| Provision | Mechanically checked scope | Open work |
|---|---|---|
| 1991 | Loss of automatic renewal after cohabitation ceases or the lessee dies, when a protected occupant no longer meets allocation conditions. The lessor's route calls for three months' notice before expiry. | Establish occupancy rights and regulatory allocation eligibility. Compute actual notice dates. |
| 1992 | No amount disclosure or lessee response duty for an increase notice. Two-month review after rent is fixed when it conflicts with SHQ bylaws. | Formalize those bylaws and measure the review period. |
| 1993 | Distinguishes modification and resiliation notices, challenges within a month of receipt, and the corresponding deemed acceptance if the recipient fails to file. | Establish notice validity, receipt and occupancy status. |
| 1994 | Tests reduction eligibility given a request and qualifying income or household change, court application if the lessor refuses or neglects, restoration when income reaches the former level, and one-month review. | Determine rent under the bylaws and verify comparable income and household facts. |
| 1995 | A low-rental lessee cannot assign or sublet. Lessee resiliation requires three months' notice. | Determine service and actual resiliation date. |

French XML metadata is `19990401` for articles 1991–1995. English metadata
is `20140501` for article 1991 and `19990401` for articles 1992–1995.
[Articles 1991–1995](https://www.legisquebec.gouv.qc.ca/en/document/cs/CCQ-1991#se:1991)
· [Model](../../../QuebecLaw/ResidentialLease/LowRentalLeaseChanges.lean)
· [Examples](../../../QuebecLaw/ResidentialLease/LowRentalLeaseChangesExamples.lean)
