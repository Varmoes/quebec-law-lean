# Québec law formalization coverage

Updated December 9, 2026. This register reports the work recorded in this repository. The [provincial instrument inventory](inventory/README.md) contains 1,004 statutes and 492 regulations from the December 8, 2026 Données Québec export. These are instrument counts. The provision-level counts below measure formalization progress. A province-wide completion percentage is unavailable.

## Status criteria

| Milestone | Evidence required |
|---|---|
| Indexed | Stable provision identifier and primary source link. |
| Version pinned | Official text for the applicable version is archived or reproducibly identified, with effective dates and any transition rules that affect the model. |
| Modeled | Lean definitions encode the stated scope and document inputs, assumptions, and gaps. |
| Mechanically verified | The pinned Lean toolchain compiles the model, checks theorems for the stated properties, and checks examples for applicable branches and boundaries. |
| Legally reviewed | A Québec jurist reviews the encoded interpretation, edge cases, and version applicability, with the review recorded. |
| Complete for scope | All preceding milestones are met for the declared scope. Any residual scope is tracked separately. |

## Current counts

| Measure | Count |
|---|---:|
| Provisions indexed individually | 3,524 |
| Provisions with a pinned official version | 0 |
| Provisions with a partial Lean model | 72 |
| Provisions with a mechanically verified partial model | 72 |
| Provisions with recorded legal review | 0 |
| Provisions complete for declared scope | 0 |

## Residential lease chapter inventory

The official XML contains 121 article entries in the chapter *Special Rules
for Leases of Dwellings*, articles 1892–2000 including inserted articles.
The counts below refer to individual articles, and all current models are
partial. Article 1966 accounts for the repealed entry.

| Division | Indexed | Partial models | Repealed | Awaiting a model |
|---|---:|---:|---:|---:|
| Application | 3 | 0 | 0 | 3 |
| Lease | 10 | 0 | 0 | 10 |
| Rent | 7 | 0 | 0 | 7 |
| Condition of dwelling | 12 | 0 | 0 | 12 |
| Certain changes to dwelling | 8 | 0 | 0 | 8 |
| Access to and visit of dwelling | 6 | 0 | 0 | 6 |
| Right to maintain occupancy | 39 | 36 | 1 | 2 |
| Resiliation of lease | 9 | 9 | 0 | 0 |
| Assignment of lease | 4 | 4 | 0 | 0 |
| Special provisions as to certain leases | 23 | 23 | 0 | 0 |
| **Total** | **121** | **72** | **1** | **48** |

## Civil Code of Québec

The [article inventory](inventory/2026-12-08/ccq-1991-articles.csv) covers all ten books in the December 8, 2026 export. Indexing confirms that the article has a source identifier and link. The table below tracks the articles with Lean models.

| Provision | Scope | Index | Version | Model | Mechanical checks | Legal review | Overall |
|---|---|---|---|---|---|---|---|
| CCQ-1991, art. 1938 | Continued occupancy after cohabitation or death and the succession notice period when a co-resident does not exercise the right, and personal-service charges. | Indexed | Source snapshot identified; applicability pending | Partial | Passed for modeled scope | Pending | In progress |
| CCQ-1991, art. 1939 | Resiliation notice period after death without a co-resident and grounds for an earlier effective date and personal-service charges. | Indexed | Source snapshot identified; applicability pending | Partial | Passed for modeled scope | Pending | In progress |
| CCQ-1991, art. 1940 | Sublease termination, lack of right to maintain occupancy, and ten-day notice to vacate. | Indexed | Source snapshot identified; applicability pending | Partial | Passed for modeled scope | Pending | In progress |
| CCQ-1991, art. 1941 | Default fixed-term renewal duration and precedence of a different agreed duration. | Indexed | Source snapshot identified; applicability pending | Partial | Passed for modeled scope | Pending | In progress |
| CCQ-1991, art. 1942 | Lessor's notice period for a proposed rent increase or other lease modification. Covers selection of the relative window, checking a supplied lead time, and provisional calendar-date bounds. | Indexed | Source snapshot identified; applicability pending | Partial | Passed for modeled scope | Pending | In progress |

| CCQ-1991, art. 1943 | Content of a lease-modification notice, including proposed term and rent increase. | Indexed | Source snapshot identified; applicability pending | Partial | Passed for modeled scope | Pending | In progress |
| CCQ-1991, art. 1944 | Non-renewal after a sublease exceeding twelve months or after the lessee’s death without a co-resident. | Indexed | Source snapshot identified; applicability pending | Partial | Passed for modeled scope | Pending | In progress |
| CCQ-1991, art. 1944.1 | Response and deemed refusal after a qualifying long-sublease non-renewal notice. | Indexed | Source snapshot identified; applicability pending | Partial | Passed for modeled scope | Pending | In progress |
| CCQ-1991, art. 1945 | Lessee response to a qualifying modification notice and the effect of the article 1955 exception. | Indexed | Source snapshot identified; applicability pending | Partial | Passed for modeled scope | Pending | In progress |
| CCQ-1991, art. 1946 | Lessee non-renewal or resiliation in the absence of a lessor modification notice. | Indexed | Source snapshot identified; applicability pending | Partial | Passed for modeled scope | Pending | In progress |
| CCQ-1991, art. 1947 | Modification-objection and sublease filing effects, plus the special effect of a late dismissal. | Indexed | Source snapshot identified; applicability pending | Partial | Passed for modeled scope | Pending | In progress |
| CCQ-1991, art. 1948 | Contest of non-renewal by heir or liquidator and special relief after a late grant. | Indexed | Source snapshot identified; applicability pending | Partial | Passed for modeled scope | Pending | In progress |
| CCQ-1991, art. 1949 | Ground to contest an excessive or inadequate rent adjustment. | Indexed | Source snapshot identified; applicability pending | Partial | Passed for modeled scope | Pending | In progress |
| CCQ-1991, art. 1950 | Prior-rent comparison, prior court fixing, and relative application periods. | Indexed | Source snapshot identified; applicability pending | Partial | Passed for modeled scope | Pending | In progress |
| CCQ-1991, art. 1951 | Exclusion of a lessee by statutory continuation from the new-lessee remedy. | Indexed | Source snapshot identified; applicability pending | Partial | Passed for modeled scope | Pending | In progress |
| CCQ-1991, art. 1952 | Court duties on rent and relative value when authorizing a lease change. | Indexed | Source snapshot identified; applicability pending | Partial | Passed for modeled scope | Pending | In progress |
| CCQ-1991, art. 1953 | Regulatory standards, duration of fixed rent, and limits on spreading arrears. | Indexed | Source snapshot identified; applicability pending | Partial | Passed for modeled scope | Pending | In progress |
| CCQ-1991, art. 1954 | Duration of rent fixed on a new-lessee application and eligibility for annual fixing. | Indexed | Source snapshot identified; applicability pending | Partial | Passed for modeled scope | Pending | In progress |
| CCQ-1991, art. 1955 | Classification of dwellings subject to rent-fixing restrictions and whether the lessor may invoke a restriction. | Indexed | Source snapshot identified; applicability pending | Partial | Passed for modeled scope | Pending | In progress |
| CCQ-1991, art. 1955.1 | Qualifying conversion, first-lease rent and notice, and relative application periods. | Indexed | Source snapshot identified; applicability pending | Partial | Passed for modeled scope | Pending | In progress |

| CCQ-1991, art. 1956 | Referral to the special rules for low-rental housing. | Indexed | Source snapshot identified; applicability pending | Partial | Passed for modeled scope | Pending | In progress |
| CCQ-1991, art. 1957 | Ownership and beneficiary requirements for repossession. | Indexed | Source snapshot identified; applicability pending | Partial | Passed for modeled scope | Pending | In progress |
| CCQ-1991, art. 1958 | Restriction on repossession by an undivided co-owner. | Indexed | Source snapshot identified; applicability pending | Partial | Passed for modeled scope | Pending | In progress |
| CCQ-1991, art. 1959 | Classification of the three statutory eviction grounds. | Indexed | Source snapshot identified; applicability pending | Partial | Passed for modeled scope | Pending | In progress |
| CCQ-1991, art. 1959.1 | Senior tenant or spouse protection and repossession exceptions. | Indexed | Source snapshot identified; applicability pending | Partial | Passed for modeled scope | Pending | In progress |

| CCQ-1991, art. 1959.2 | Offer, tenant response, and challenge to replacement lease after a qualifying conversion. | Indexed | Source snapshot identified; applicability pending | Partial | Passed for modeled scope | Pending | In progress |
| CCQ-1991, art. 1960 | Relative repossession and eviction notice periods. | Indexed | Source snapshot identified; applicability pending | Partial | Passed for modeled scope | Pending | In progress |
| CCQ-1991, art. 1961 | Required content for repossession and eviction notices, and later effective dates. | Indexed | Source snapshot identified; applicability pending | Partial | Passed for modeled scope | Pending | In progress |
| CCQ-1991, art. 1962 | Lessee response and deemed refusal after one month without an effective response. | Indexed | Source snapshot identified; applicability pending | Partial | Passed for modeled scope | Pending | In progress |
| CCQ-1991, art. 1963 | Application conditions and court authorization after refusal. | Indexed | Source snapshot identified; applicability pending | Partial | Passed for modeled scope | Pending | In progress |
| CCQ-1991, art. 1964 | Comparable alternative dwelling as a bar to repossession absent lessee consent. | Indexed | Source snapshot identified; applicability pending | Partial | Passed for modeled scope | Pending | In progress |

| CCQ-1991, art. 1965 | Default eviction indemnity and moving expenses. | Indexed | Source snapshot identified; applicability pending | Partial | Passed for modeled scope | Pending | In progress |
| CCQ-1991, art. 1966 | Repealed in the source snapshot. | Indexed | Repealed marker verified | Historical model pending | Pending | Pending | Historical only |
| CCQ-1991, art. 1967 | Discretionary conditions on court authorization. | Indexed | Source snapshot identified; applicability pending | Partial | Passed for modeled scope | Pending | In progress |
| CCQ-1991, art. 1968 | Damages, good faith, and punitive damages. | Indexed | Source snapshot identified; applicability pending | Partial | Passed for modeled scope | Pending | In progress |
| CCQ-1991, art. 1969 | Renewal after a missed date or late refusal and the corresponding rent-fixing period. | Indexed | Source snapshot identified; applicability pending | Partial | Passed for modeled scope | Pending | In progress |
| CCQ-1991, art. 1970 | Court authorization for a different use and rent-fixing duty when letting is authorized. | Indexed | Source snapshot identified; applicability pending | Partial | Passed for modeled scope | Pending | In progress |

| CCQ-1991, art. 1971 | Resiliation grounds for late payment of rent. | Indexed | Source snapshot identified; applicability pending | Partial | Passed for modeled scope | Pending | In progress |
| CCQ-1991, art. 1972 | Application for resiliation where a dwelling becomes unfit for habitation. | Indexed | Source snapshot identified; applicability pending | Partial | Passed for modeled scope | Pending | In progress |
| CCQ-1991, art. 1973 | Court discretion to allow performance and resiliation upon noncompliance. | Indexed | Source snapshot identified; applicability pending | Partial | Passed for modeled scope | Pending | In progress |
| CCQ-1991, art. 1974 | Lessee grounds, documents, relative periods, and personal-service charges. | Indexed | Source snapshot identified; applicability pending | Partial | Passed for modeled scope | Pending | In progress |
| CCQ-1991, art. 1974.1 | Resiliation for safety threatened by qualifying violence. | Indexed | Source snapshot identified; applicability pending | Partial | Passed for modeled scope | Pending | In progress |

| CCQ-1991, art. 1975 | Effect of abandonment with belongings or abandonment of an uninhabitable dwelling without notice. | Indexed | Source snapshot identified; applicability pending | Partial | Passed for modeled scope | Pending | In progress |
| CCQ-1991, art. 1976 | Resiliation and prior notice under an employment-related lease. | Indexed | Source snapshot identified; applicability pending | Partial | Passed for modeled scope | Pending | In progress |
| CCQ-1991, art. 1977 | Renewal after a late refusal of resiliation and resulting rent application period. | Indexed | Source snapshot identified; applicability pending | Partial | Passed for modeled scope | Pending | In progress |

| CCQ-1991, art. 1978 | Duty to clear movable effects and referral to forgotten-property rules. | Indexed | Source snapshot identified; applicability pending | Partial | Passed for modeled scope | Pending | In progress |
| CCQ-1991, art. 1978.1 | Date required in a dwelling lease assignment notice. | Indexed | Source snapshot identified; applicability pending | Partial | Passed for modeled scope | Pending | In progress |
| CCQ-1991, art. 1978.2 | Resiliation following refusal of an assignment for a non-serious reason. | Indexed | Source snapshot identified; applicability pending | Partial | Passed for modeled scope | Pending | In progress |
| CCQ-1991, art. 1978.3 | Prohibition on consideration exacted for assigning a dwelling lease. | Indexed | Source snapshot identified; applicability pending | Partial | Passed for modeled scope | Pending | In progress |
| CCQ-1991, art. 1978.4 | Maximum amount demanded from a sublessee. | Indexed | Source snapshot identified; applicability pending | Partial | Passed for modeled scope | Pending | In progress |
| CCQ-1991, art. 1979 | Student occupancy eligibility and the summer-only exclusion. | Indexed | Source snapshot identified; applicability pending | Partial | Passed for modeled scope | Pending | In progress |
| CCQ-1991, art. 1980 | Student renewal notice periods and relocation requirements. | Indexed | Source snapshot identified; applicability pending | Partial | Passed for modeled scope | Pending | In progress |
| CCQ-1991, art. 1981 | Student sublease and assignment restrictions. | Indexed | Source snapshot identified; applicability pending | Partial | Passed for modeled scope | Pending | In progress |
| CCQ-1991, art. 1982 | Student-housing resiliation eligibility and relative notice and contest periods. | Indexed | Source snapshot identified; applicability pending | Partial | Passed for modeled scope | Pending | In progress |
| CCQ-1991, art. 1983 | Automatic termination when studies end or enrollment ceases. | Indexed | Source snapshot identified; applicability pending | Partial | Passed for modeled scope | Pending | In progress |
| CCQ-1991, art. 1983.1 | Preservation of existing occupancy rights for leases predating owner recognition. | Indexed | Source snapshot identified; applicability pending | Partial | Passed for modeled scope | Pending | In progress |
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
| CCQ-1991, art. 1996 | Delivery and maintenance of a mobile-home site. | Indexed | Source snapshot identified; applicability pending | Partial | Passed for modeled scope | Pending | In progress |
| CCQ-1991, art. 1997 | Prohibition on requiring the lessor to move the mobile home. | Indexed | Source snapshot identified; applicability pending | Partial | Passed for modeled scope | Pending | In progress |
| CCQ-1991, art. 1998 | Prohibited restrictions and alienation notice for a mobile home. | Indexed | Source snapshot identified; applicability pending | Partial | Passed for modeled scope | Pending | In progress |
| CCQ-1991, art. 1999 | Transaction charges and the mandate exception. | Indexed | Source snapshot identified; applicability pending | Partial | Passed for modeled scope | Pending | In progress |
| CCQ-1991, art. 2000 | Site lease effect when a mobile home is acquired. | Indexed | Source snapshot identified; applicability pending | Partial | Passed for modeled scope | Pending | In progress |

### Articles 1991–1995 low-rental lease changes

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
· [Model](QuebecLaw/ResidentialLease/LowRentalLeaseChanges.lean)
· [Examples](QuebecLaw/ResidentialLease/LowRentalLeaseChangesExamples.lean)

### Articles 1996–2000 mobile-home site leases

| Provision | Mechanically checked scope | Open work |
|---|---|---|
| 1996 | Both delivery and maintenance must conform to applicable land-use standards. | Formalize the relevant statutory standards and assess evidence. |
| 1997 | A lessor cannot require that the lessor perform a move. | Assess the actual lease terms or demands. |
| 1998 | Prohibits restricting home replacement, alienation or leasing and requiring the lessor to act as or select a mandatary. Alienation requires immediate notice. | Assess contract terms and whether notice was immediate. |
| 1999 | A transaction-based demand for money is barred unless the lessor is the lessee's mandatary for that transaction. | Establish the mandate and reason for the demand. |
| 2000 | The acquirer becomes lessee of the site unless timely notice of intent to leave is given within a month after acquisition. | Establish acquisition and actual notice dates. |

French XML metadata is `19990401` for all five articles. English metadata
is `20140501` for articles 1996–1997 and `19990401` for articles 1998–2000.
Historical applicability and Québec jurist review remain pending for both groups.
[Articles 1996–2000](https://www.legisquebec.gouv.qc.ca/en/document/cs/CCQ-1991#se:1996)
· [Model](QuebecLaw/ResidentialLease/MobileHomeSiteLease.lean)
· [Examples](QuebecLaw/ResidentialLease/MobileHomeSiteLeaseExamples.lean)

### Articles 1978–1978.4 departure, assignment, and sublease rules

| Provision | Mechanically checked scope | Open work |
|---|---|---|
| 1978 | Distinguishes the duty to clear non-lessor-owned movable effects and referral to the Book on Property when effects remain after lease end or abandonment. | Assess ownership and classify effects. Determine how the forgotten-property procedures in articles 944–946 apply. |
| 1978.1 | A dwelling lease assignment notice must state the assignment date fixed by the lessee. | Check the other article 1870 requirements, effective notice, and consequences of deficiencies. |
| 1978.2 | Refusal for a classified non-serious reason resiliates the lease on the assignment date stated in the notice. | Establish grounds for refusal, effective notice, and the article 1871 procedure. |
| 1978.3 | The assigning lessee may not exact consideration for assignment. | Assess payments and other benefits alleged to be consideration. |
| 1978.4 | Caps the demand at the rent paid to the lessor plus qualifying service costs and reasonable expenses for use of lessee-owned movables. | Determine qualification, allocation and reasonableness of the amounts. |

Both languages record publisher dates `19990401` for article 1978 and
`20240221` for articles 1978.1–1978.4.
[Articles 1978–1978.1](https://www.legisquebec.gouv.qc.ca/en/document/cs/CCQ-1991#se:1978)
· [Model](QuebecLaw/ResidentialLease/DepartureAfterLease.lean)
· [Examples](QuebecLaw/ResidentialLease/DepartureAfterLeaseExamples.lean)
· [Assignment refusal and charges model](QuebecLaw/ResidentialLease/DwellingAssignment.lean)
· [Assignment examples](QuebecLaw/ResidentialLease/DwellingAssignmentExamples.lean)

### Articles 1979–1983.1 student housing

| Provision | Mechanically checked scope | Open work |
|---|---|---|
| 1979 | Full-time study at the leasing institution, or full-time study at an institution for leases from recognized owners. Excludes summer-only leases. | Verify regulatory recognition, enrollment and lease classification. |
| 1980 | Selects the one-month or three-to-six-month renewal notice period. Checks serious reasons, comparable dwelling type, neighbourhood and rent for relocation. | Determine actual deadline and evidence of comparable relocation. |
| 1981 | Institution leases cannot be subleased or assigned. Recognized-owner leases require owner consent. | Assess consent and other applicable assignment rules. |
| 1982 | Provider resiliation when full-time study ends, reciprocal route for a person studying who leases from an institution, and relative one-month notice and contest periods. | Verify effective notice, exact dates, whether additional requirements carry over to the reciprocal route, and the merits of a contest. |
| 1983 | An institution lease ends by operation of law when studies finish or enrollment at that institution ceases. | Verify triggering dates and interaction with article 1982. |
| 1983.1 | Preserves an existing occupancy right for a lease concluded before the owner obtained recognition, regardless of study status. | Verify the recognition date, lease date, and existence of the underlying right. |

Both languages record publisher date `20240221` for articles 1979–1983.1.
[Articles 1979–1983](https://www.legisquebec.gouv.qc.ca/en/document/cs/CCQ-1991#se:1979)
· [Model](QuebecLaw/ResidentialLease/StudentHousing.lean)
· [Examples](QuebecLaw/ResidentialLease/StudentHousingExamples.lean)
· [Pre-recognition lease model](QuebecLaw/ResidentialLease/SpecialDwellingProvisions.lean)
· [Examples for pre-recognition leases and long subleases](QuebecLaw/ResidentialLease/SpecialDwellingProvisionsExamples.lean)

### Articles 1984–1990 low-rental housing allocation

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
· [Eligibility model](QuebecLaw/ResidentialLease/LowRentalEligibility.lean)
· [Eligibility examples](QuebecLaw/ResidentialLease/LowRentalEligibilityExamples.lean)
· [Continuation model](QuebecLaw/ResidentialLease/LowRentalContinuation.lean)
· [Continuation examples](QuebecLaw/ResidentialLease/LowRentalContinuationExamples.lean)

### Articles 1975–1977 further lease resiliation coverage

| Provision | Mechanically checked scope | Open work |
|---|---|---|
| 1975 | Distinguishes automatic resiliation on unreasoned abandonment with movable effects from permissive resiliation on abandonment of an unfit dwelling without notice. | Assess evidence of abandonment, unfitness, reasons, and effective notice. |
| 1976 | Selects the one-month prior notice for the qualifying employer or employee route or follows a contrary employment term. | Determine whether a lease is accessory and establish employment cessation, contract terms, and effective dates. |
| 1977 | Where the court refuses resiliation after expiry of the applicable notice period, the lease renews and the lessor may seek rent fixing within one month from the final decision. | Establish finality and compute dates under the applicable notice period. |

Publisher XML metadata is `19990401` (French) and `20140501` (English) for
article 1975, `19990401` in both languages for article 1976, and `19990401`
(French) and `20151101` (English) for article 1977. Version applicability
and Québec jurist review remain open.
[Articles 1975–1977](https://www.legisquebec.gouv.qc.ca/en/document/cs/CCQ-1991#se:1975)
· [Model](QuebecLaw/ResidentialLease/AdditionalResiliation.lean)
· [Examples](QuebecLaw/ResidentialLease/AdditionalResiliationExamples.lean)

### Articles 1971–1974.1 lease resiliation coverage

| Provision | Mechanically checked scope | Open work |
|---|---|---|
| 1971 | More than three weeks late, or frequent late payment that causes serious injury to the lessor. Examples distinguish 21 and 22 days. | Derive overdue days, causation and seriousness from case facts, and integrate procedural and payment rules, including pre-judgment payment under article 1883. |
| 1972 | Either party may apply if the dwelling becomes unfit for habitation. | Determine unfitness and the procedural requirements before granting resiliation. |
| 1973 | The court may allow time for performance except when rent is more than three weeks late. Checks creditor application and noncompliance with the prior decision for the subsequent resiliation branch. | Model court choices, compliance, and procedural constraints in context. |
| 1974 | Represents four classified grounds and checks an authority acknowledgement and a certificate for permanent seniors' admission. Selects one or two months from sending notice, or an earlier effect by agreement or qualifying re-letting. Filters allocated personal-service charges by delivery before departure. | Establish documentary requirements for senior lessees proceeding on another ground. Resolve bilingual wording of qualifying care and services. Derive actual dates and assess admission, service, and charge evidence. |
| 1974.1 | Checks qualifying violence, threat to safety and the required attestation. Uses the same periods, earlier-effect exceptions, and pre-departure personal-service rule, including qualifying services to a child living with the lessee. | Model the official's designation, evidentiary assessment and duty to act promptly. Derive effective dates and verify service and costs. |

Publisher XML metadata is `19990401` (French) and `20140501` (English) for
article 1971. Both languages record `19990401` for articles 1972 and 1973,
`20111130` for article 1974, and `20241204` for article 1974.1.
Source version applicability and Québec jurist review remain pending.
[Articles 1971–1974.1](https://www.legisquebec.gouv.qc.ca/en/document/cs/CCQ-1991#se:1971)
· [Model](QuebecLaw/ResidentialLease/LeaseResiliation.lean)
· [Examples](QuebecLaw/ResidentialLease/NoticeExamples.lean)

### Article 1959.2 and articles 1965–1970 eviction and repossession consequences

| Provision | Mechanically checked scope | Open work |
|---|---|---|
| 1959.2 | Checks the prerequisite offer for eviction solely because of an article 1955.1 conversion. The offer must be early enough, propose an uninterrupted replacement lease with compliant rent, list discontinued benefits and their costs, and reproduce both articles. Checks refusal, including silence after a month from receipt, and the one-month challenge window for a lessee who accepts. | Compute dates, verify receipt and notice contents, and connect the separate rent and eviction grounds models. |
| 1965 | Computes the indemnity for uninterrupted whole years of lease, with a floor of three and cap of 24 months of rent. Distinguishes payment at expiry from a court-ordered payment time and checks for moving expense vouchers under the default rule. | Verify treatment of partial years and reasonableness of costs, and model the procedure for seeking a higher indemnity. |
| 1966 | The official XML marks the provision repealed. | Retrieve and model historical text and applicability where needed. |
| 1967 | Tracks discretion to impose just and reasonable conditions on authorization, including a moving-expenses indemnity on repossession. | Model actual orders and discretionary assessment. |
| 1968 | Tracks damages resulting from repossession or eviction subject to the lessor's proof of good faith. Punitive damages require the lessee to prove bad faith. | Assess proof and causation, and calculate damages or discretionary awards. |
| 1969 | Distinguishes renewal after a missed date with continued occupancy and consent from renewal after a court refusal after the relevant window. Selects the reference event for the corresponding one-month rent application period. | Compute notice and application dates and assess consent and finality of judgment. |
| 1970 | Captures the court-authorization requirement for a different use and the duty to fix rent when letting is authorized. | Verify the application of the restriction to particular re-letting scenarios and model the authorization and rent-fixing proceedings. |

Publisher XML metadata in both languages is `20220610` for article 1959.2,
`20240221` for articles 1965, 1966 and 1968, and `19990401` for articles
1967 and 1970. Article 1969 records `19990401` in French and `20140501`
in English. Version applicability and Québec jurist review remain pending.
[Article 1959.2](https://www.legisquebec.gouv.qc.ca/en/document/cs/CCQ-1991#se:1959_2)
· [Articles 1965–1970](https://www.legisquebec.gouv.qc.ca/en/document/cs/CCQ-1991#se:1965)
· [Model](QuebecLaw/ResidentialLease/RepossessionConsequences.lean)
· [Examples](QuebecLaw/ResidentialLease/NoticeExamples.lean)

### Articles 1960–1964 repossession and eviction procedure

| Provision | Mechanically checked scope | Open work |
|---|---|---|
| 1960 | One month before fixed-lease expiry for a term of at most six months. Six months before expiry for a longer fixed term, or six months before the proposed action in an indeterminate lease. | Establish the term and notice receipt dates, and compute calendar deadlines. |
| 1961 | Checks date, beneficiary and applicable relationship for repossession, and date and reason for eviction. Both notices must reproduce article 1959.1. A qualifying seniors' facility eviction notice must also reproduce articles 1955.1 and 1959.2. Requires both lessee application and court authorization for a later date. | Assess text and service of the notice, classify the facility, and integrate the article 1959.2 conditions. |
| 1962 | Distinguishes timely acceptance, timely refusal, a response window still open, and deemed refusal upon expiry without an effective response. | Compute the month from receipt and determine whether the response was effective. |
| 1963 | Tests refusal, an application within one month, proof of the genuine purpose stated in the notice, and lawful works or change of destination for eviction. Requires court authorization before proceeding under this provision. | Verify receipt and refusal dates, evidence and procedural requirements, including the separate eviction moratorium. |
| 1964 | Without consent, a qualifying available dwelling owned by the lessor bars repossession if it is of the same type, in the same neighbourhood, and at equivalent rent. | Assess ownership, availability, comparability and consent from evidence. |

Publisher XML metadata is `19990401` for articles 1960 and 1964,
`20220610` for article 1961, and `20240221` for articles 1962 and 1963,
in both languages. The model relies on classified facts and relative periods.
Version applicability and Québec jurist review remain pending.
[Articles 1960–1964](https://www.legisquebec.gouv.qc.ca/en/document/cs/CCQ-1991#se:1960)
· [Model](QuebecLaw/ResidentialLease/RepossessionProcedure.lean)
· [Examples](QuebecLaw/ResidentialLease/NoticeExamples.lean)

### Articles 1956–1959.1 low-rental housing, repossession, and eviction coverage

| Provision | Mechanically checked scope | Open work |
|---|---|---|
| 1956 | Flags when rent fixing or a change to another lease condition must follow the special low-rental housing rules. | Model the specific lease regime and classify covered dwellings. |
| 1957 | Checks owner-lessor status, qualifying beneficiaries, and the main-support conditions for the applicable relationships. | Derive ownership, relationships and support from evidence. Model actual residential purpose and the other requirements for repossession. |
| 1958 | An undivided co-owner passes this rule only when the sole other owner is their spouse. | Establish title, co-ownership and spouse facts. |
| 1959 | Classifies subdivision, substantial enlargement, and change of destination. | Establish the asserted ground and check any applicable moratorium, exceptions and transitional rules, including S.Q. 2024, c. 23. |
| 1959.1 | Checks age 65 or over, at least ten years of occupancy, and income at or below 125% of the supplied low-rental housing maximum for either the lessee or spouse. Checks all three repossession exceptions. | Derive applicable income limits from S-8, r. 1 and published thresholds. Determine age, occupancy and income at the event date. Verify statutory versions, transitions and legal interpretation. |

Publisher XML metadata in both languages is `19990401` for article 1956,
`20020624` for articles 1957 and 1958, and `20240606` for article 1959.1.
Article 1959 records `19990401` in French and `20140501` in English.
The models assess individual conditions rather than adjudicating an eviction
or repossession. Source version applicability and Québec jurist review are pending.
[Articles 1956–1959.1](https://www.legisquebec.gouv.qc.ca/en/document/cs/CCQ-1991#se:1956)
· [Model](QuebecLaw/ResidentialLease/RepossessionGrounds.lean)
· [Examples](QuebecLaw/ResidentialLease/NoticeExamples.lean)

### Articles 1938 and 1939 occupancy and succession coverage

| Provision | Mechanically checked scope | Open work |
|---|---|---|
| 1938 | Relationship and six-month cohabitation conditions after cohabitation ends. Co-resident occupancy and timely notice after death. Where the co-resident lets the two-month period expire without exercising the right, the liquidator or, failing a liquidator, an heir has one month to give one month's notice. | Calculate the calendar periods and assess service, continued occupancy and competing claims. Determine how to allocate the price of mixed-period services and assess which charges qualify. |
| 1939 | Without a co-resident at death, the liquidator or, failing a liquidator, an heir has six months after death to give two months' notice. Agreement on an earlier date or re-letting during the notice period can accelerate resiliation. | Compute effective dates and determine allocations for mixed-period services. Check the interaction with landlord-initiated non-renewal under article 1944. |

For both articles, the charge model retains the amount allocated to personal
services provided during the lessee's lifetime and excludes charges allocated
outside it. It applies to classified portions of the rent and to qualifying
charges under a separate contract with the lessor. Allocation and the
determination of the person liable are inputs.

The bilingual XML export records `20250630` for article 1938 and `20111130`
for article 1939 as publisher metadata. The Lean model takes receipt,
timeliness, and related facts as supplied inputs where applicable. Historical
applicability and Québec jurist review remain open.
[Article 1938](https://www.legisquebec.gouv.qc.ca/en/document/cs/CCQ-1991#se:1938)
· [Article 1939](https://www.legisquebec.gouv.qc.ca/en/document/cs/CCQ-1991#se:1939)
· [Model](QuebecLaw/ResidentialLease/OccupancyAndSuccession.lean)
· [Examples](QuebecLaw/ResidentialLease/NoticeExamples.lean)

### Articles 1940, 1941, 1944, 1944.1, and 1946 renewal and occupancy coverage

| Provision | Mechanically checked scope | Open work |
|---|---|---|
| 1940 | A sublessee has no right to maintain occupancy. A scheduled sublease end is capped by the principal lease end. The vacate check requires the sublease to have ended and ten elapsed days after notice from the sublessor or, in default, the principal lessor. | Determine effective receipt, day counting, and when the principal lessor can give notice in default of the sublessor. Check interactions with other rules. |
| 1941 | For an eligible fixed-term lease, a different agreed duration takes precedence. Otherwise the renewal has the same duration when the initial term is at most twelve months, and a twelve-month duration when it exceeds twelve months. | Derive eligibility to maintain occupancy, calculate the initial term from lease dates, and compose renewal with other changes or conditions. |
| 1944 | The sublease branch requires a sublease exceeding twelve months and timely notice to both lessee and sublessee. The deceased-lessee branch requires no co-resident at death and effective notice to the heir or liquidator. | Derive duration, notice timing and validity. Check the interaction with articles 1938–1939 and with the article 1947 remedy. |
| 1944.1 | After receipt of a qualifying long-sublease non-renewal notice, records a timely refusal or intent to vacate. Deems refusal on expiry of a month without an effective response. | Verify receipt, notice validity, the one-month deadline, and the connection to article 1947. |
| 1946 | With no lessor modification notice received and timely lessee notice given, distinguish fixed-term non-renewal from indeterminate-term resiliation. | Derive deadlines and assess receipt and service before deciding whether the lessee's notice was effective. |

In the bilingual XML export, article 1940 has publisher metadata dates of
`19990401` (French) and `20151101` (English). Article 1941 has dates of
`19990401` (French) and `20140501` (English). Both languages record
`19990401` for articles 1944 and 1946 and `20240221` for article 1944.1. Classified inputs, version
applicability, and Québec jurist review remain part of the open work.
[Article 1940](https://www.legisquebec.gouv.qc.ca/en/document/cs/CCQ-1991#se:1940)
· [Article 1941](https://www.legisquebec.gouv.qc.ca/en/document/cs/CCQ-1991#se:1941)
· [Article 1944](https://www.legisquebec.gouv.qc.ca/en/document/cs/CCQ-1991#se:1944)
· [Article 1946](https://www.legisquebec.gouv.qc.ca/en/document/cs/CCQ-1991#se:1946)
· [Sublease model](QuebecLaw/ResidentialLease/SubleaseOccupancy.lean)
· [Renewal model](QuebecLaw/ResidentialLease/RenewalAndNonRenewal.lean)
· [Long-sublease response model](QuebecLaw/ResidentialLease/SpecialDwellingProvisions.lean)
· [Examples](QuebecLaw/ResidentialLease/NoticeExamples.lean)

### Articles 1948–1950 contest and rent-fixing coverage

| Provision | Mechanically checked scope | Open work |
|---|---|---|
| 1948 | A timely contest by the heir or liquidator avoids deemed agreement to termination. A contest granted after the modification notice period renews the lease and opens one month from final judgment for the lessor to seek new rent. | Derive receipt, filing deadlines, standing, and the merits of the contest. |
| 1949 | Either party can contest an excessive or inadequate proposed or agreed adjustment where the lease provides for it. | Reconcile the English timing (“within one month from the date”) with the French wording (“dans le mois où le réajustement doit prendre effet”). Determine the exact filing window before encoding it. |
| 1950 | For a new lessee or sublessee, checks that the rent exceeds the applicable lowest prior rent and was not already fixed by the court. Selects the ten-day or two-month filing period and its reference event from the notice status. | Establish the lowest rent paid in the twelve-month lookback, verify disclosure and misrepresentation, and compute actual filing dates. |

In the bilingual XML export, publisher metadata for article 1948 is
`20240221` in both languages and for article 1949 is `19990401` in both.
Article 1950 records `19990401` in French and `20151101` in English.
The examples cover the deemed-agreement branch, strict rent comparison, prior
judicial fixing, and each article 1950 notice status. Historical applicability
and Québec jurist review are pending.
[Article 1948](https://www.legisquebec.gouv.qc.ca/en/document/cs/CCQ-1991#se:1948)
· [Article 1949](https://www.legisquebec.gouv.qc.ca/en/document/cs/CCQ-1991#se:1949)
· [Article 1950](https://www.legisquebec.gouv.qc.ca/en/document/cs/CCQ-1991#se:1950)
· [Model](QuebecLaw/ResidentialLease/RentFixingApplications.lean)
· [Examples](QuebecLaw/ResidentialLease/NoticeExamples.lean)

### Articles 1951–1954 rent determination coverage

| Provision | Mechanically checked scope | Open work |
|---|---|---|
| 1951 | The article 1950 remedy for a new lessee or sublessee excludes a lessee classified as having acquired the lease by statutory continuation. | Connect the classified status to article 1938 and establish how other occupancy transitions affect eligibility. |
| 1952 | When the court authorizes a lease change, the check requires fixing rent and consideration of the relative value of the change. | Assess how the court determines relative value from facts and applies it to rent. |
| 1953 | Records the obligation to consider regulatory standards. Accepts the renewed lease term or a separate positive whole-month term of at most twelve months. Checks that an arrears schedule follows an increase and does not exceed the renewed term, using durations in the same unit. | Encode the applicable regulatory standards, court discretion, and calendar calculations for terms and schedules. |
| 1954 | Rent fixed on a new lessee's application applies for the lease term, with annual applications available to the lessor for leases exceeding twelve months. | Verify annual period boundaries from the date fixed rent took effect and calculate the three-month advance filing deadline. |

Publisher XML metadata is `19990401` in both languages for articles
1951–1953. Article 1954 records `19990401` in French and `20140501` in
English. The models take adjudicated or classified facts as inputs. Historical
applicability and Québec jurist review remain open.
[Article 1951](https://www.legisquebec.gouv.qc.ca/en/document/cs/CCQ-1991#se:1951)
· [Article 1952](https://www.legisquebec.gouv.qc.ca/en/document/cs/CCQ-1991#se:1952)
· [Article 1953](https://www.legisquebec.gouv.qc.ca/en/document/cs/CCQ-1991#se:1953)
· [Article 1954](https://www.legisquebec.gouv.qc.ca/en/document/cs/CCQ-1991#se:1954)
· [Model](QuebecLaw/ResidentialLease/RentDetermination.lean)
· [Examples](QuebecLaw/ResidentialLease/NoticeExamples.lean)

### Articles 1955 and 1955.1 rent-fixing coverage

| Provision | Mechanically checked scope | Open work |
|---|---|---|
| 1955 | Cooperative and qualifying building restrictions, lease disclosure, five-year maximum rent disclosure for qualifying buildings, and exclusion for a qualifying seniors’ dwelling conversion. | Compute the five-year period from readiness for intended use. Check lease disclosures and transitional rules. Verify how this classification feeds the article 1945 duty to vacate before connecting the models. |
| 1955.1 | Classifies the conversion and first lease. Computes prior rent less discontinued benefit costs plus a supplied permitted adjustment. Checks delivery and content of the notice. Selects one month from lease conclusion, two months from lease beginning when no notice was received, or two months from awareness of misrepresentation. | Derive the permitted adjustment from regulations. Verify cost allocation, notice classification, actual filing dates, and legal applicability. |

The December 8, 2026 bilingual XML export records `20260224` for article 1955
and `20220610` for article 1955.1 as publisher metadata. The models use
classified facts. Historical applicability and Québec jurist review remain open.
[Article 1955](https://www.legisquebec.gouv.qc.ca/en/document/cs/CCQ-1991#se:1955)
· [Article 1955.1](https://www.legisquebec.gouv.qc.ca/en/document/cs/CCQ-1991#se:1955_1)
· [Restriction model](QuebecLaw/ResidentialLease/RentFixingRestriction.lean)
· [First-lease model](QuebecLaw/ResidentialLease/SeniorsConversionLease.lean)
· [Examples](QuebecLaw/ResidentialLease/NoticeExamples.lean)

### Articles 1945 and 1947 response coverage

| Provision | Mechanically checked scope | Open work |
|---|---|---|
| 1945 | A qualifying notice with no timely effective response leads to deemed agreement. A timely notice to vacate is distinguished from an objection. An objection branches by applicability of the article 1955 exception, including an unknown assessment. | Compute the one-month response deadline, verify service and notice validity, and establish whether the article 1955 exception may be invoked. |
| 1947 | For an eligible modification objection or refusal to vacate after a qualifying sublease, no timely application by expiry of the filing period results in renewal on the same conditions. A termination application dismissed after expiry of the modification notice period results in renewal and a one-month period from final judgment to seek new rent. | Calculate calendar deadlines from objection, refusal, and final judgment. Assess access to remedies, service, and how the branches apply to a combined proceeding. |

The December 8, 2026 XML export records `19990401` for article 1945 in both
languages and `20240221` (French) and `20260224` (English) for article 1947.
These are publisher metadata. The checked cases use classified facts, and
version applicability and Québec jurist review are pending.
[Article 1945](https://www.legisquebec.gouv.qc.ca/en/document/cs/CCQ-1991#se:1945)
· [Article 1947](https://www.legisquebec.gouv.qc.ca/en/document/cs/CCQ-1991#se:1947)
· [Model](QuebecLaw/ResidentialLease/RenewalResponse.lean)
· [Examples](QuebecLaw/ResidentialLease/NoticeExamples.lean)

### Article 1943 content coverage

| Requirement | What the model checks |
|---|---|
| Rights and remedies and prescribed particulars | Requires separately classified facts for article 1945, article 1947, and the applicable regulatory particulars. |
| Proposed term | Requires the proposed term when a term change is proposed. |
| Proposed rent increase | Accepts the new rent in dollars, the increase in dollars, or the increase as a percentage of current rent. |
| Percentage of rent to be determined | Requires that an application to fix or review that rent was already filed. |

The Boolean check is proved equivalent to the modeled proposition. Checked
examples include missing required content, the three ordinary rent expressions,
and the filing condition. The bilingual XML export records `20241226` as the
article’s `date-eev` in both languages. The model relies on classified facts
about the document. The regulatory particulars, historical applicability, and legal review remain open. The partial models
of articles 1945 and 1947 are tracked above.
[Article 1943](https://www.legisquebec.gouv.qc.ca/en/document/cs/CCQ-1991#se:1943)
· [Model](QuebecLaw/ResidentialLease/NoticeContent.lean)
· [Examples](QuebecLaw/ResidentialLease/NoticeExamples.lean)

### Article 1942 branch coverage

| Lease classification | Reference event | Inclusive lead time | Lean evidence |
|---|---|---|---|
| Fixed term of at least 12 months, other than a room | Lease expiry | 3–6 calendar months | Selector example |
| Fixed term under 12 months, other than a room | Lease expiry | 1–2 calendar months | Selector example |
| Indeterminate term, other than a room | Proposed modification | 1–2 calendar months | Selector example |
| Room lease with a fixed term | Lease expiry | 10–20 days | Selector examples on both sides of the 12-month cutoff |
| Room lease with an indeterminate term | Proposed modification | 10–20 days | Selector example |
| Room classification missing | Pending fact | — | Missing-fact example |
| Lease term classification missing | Pending fact | — | Missing-fact example |

The model accepts an already classified lease for which article 1942 applies. The Boolean lead-time check is proved equivalent to the inclusive interval proposition for every window. Sample checks cover 9, 10, 20, and 21 days and a negative lead time. `lake build` compiles the model, theorem, and examples with Lean 4.19.0. [Model](QuebecLaw/ResidentialLease/Notice.lean) · [Examples](QuebecLaw/ResidentialLease/NoticeExamples.lean)

The Tribunal administratif du logement's table confirmed the windows and reference events on December 9, 2026. The bilingual article text in the December 8 statutes archive confirms the numerical bounds in all categories and the expiry reference for fixed terms. For indeterminate leases, the model uses the Tribunal’s proposed-modification reference event. The amendment history, effective interval, and transitional applicability still need verification. [Archive provenance](inventory/README.md#civil-code-of-québec-article-inventory) · [Civil Code, art. 1942](https://www.legisquebec.gouv.qc.ca/en/document/cs/CCQ-1991#se:1942) · [Tribunal notice periods](https://www.tal.gouv.qc.ca/en/renewal-of-the-lease-and-fixing-of-rent/changing-a-condition-of-the-lease#table)

### Calendar-date calculation

The date query selects lease expiry or proposed modification from supplied
facts and reports a missing anchor when needed. It subtracts days or calendar
months from that anchor to compute inclusive bounds. The month calculation
uses the corresponding day in the target month or that month's last day
when the day number is absent. This clipping convention and the supplied
anchor date are assumptions awaiting legal review. Lean checks date inclusion
against the inclusive interval proposition and checks examples for leap and
non-leap February, year crossings, both boundary dates and their adjacent
dates, anchor selection, and missing input. [Date model](QuebecLaw/ResidentialLease/NoticeDates.lean)
· [Examples](QuebecLaw/ResidentialLease/NoticeExamples.lean)

### Open work in the pilot

| Item | Status | Evidence required to close |
|---|---|---|
| Official text and version | In progress | The bilingual source and archive hash are recorded. Verify the effective interval and applicable amendments or transitional provisions. |
| Applicability and lease classification | Pending | Identify governing provisions and encode when the input lease and proposed modification fall under the rule. Check the 12-month classification boundary from concrete lease dates. |
| Date calculation | Provisional implementation verified | Confirm the legal calendar-month computation, which date represents expiry, and any applicable adjustments for holidays or other deadline rules. |
| Notice delivery and validity | Pending | Inventory related provisions and identify which date counts, what constitutes delivery, and which validity questions belong to the query. |
| Historical rules | Pending | Record available versions and applicability. Add a version-sensitive example if the sourced rules differ in a way that changes the result. |
| Legal review | Pending | Record a Québec jurist's review of the statutory interpretation, applicability, and examples. |

## Remaining corpus

| Source area | Inventory status | Known coverage |
|---|---|---|
| Civil Code of Québec, residential leases | Article entries indexed | Articles 1938–1977 have partial models, including 1955.1, 1959.1, 1959.2 and 1974.1. Article 1966 is indexed as repealed. Mapping related articles to renewal, prescribed particulars, and remedies continues. |
| Civil Code of Québec, other provisions | Article entries indexed | All 3,524 article entries in the export are indexed across the ten books, including residential leases. The preliminary provision and historical versions remain open. |
| Other Québec statutes | Export indexed | The export contains 1,004 statutes in total, including the Civil Code. Reconciliation against the full live listings and inventory of uncodified Acts are pending. |
| Québec regulations | Export indexed | The export contains 492 regulations. Reconciliation against the full live listings is pending. |
| Municipal bylaws | Pending | No municipalities or instruments recorded. |
| Applicable federal and constitutional rules | Pending | No provisions recorded. |
| Case law | Pending | No decisions or interpretive propositions recorded. |

## Maintaining this register

Update this file in the same change as an added or revised rule. Record the provision, version, modeled scope, Lean module, proof and example coverage, and review status. Record the source date and effective interval separately. Add residual work if only part of a provision is implemented, and reconcile the counts when a provision reaches a milestone.
