# Repossession and eviction

[Residential leases](README.md) · [Coverage home](../../README.md)

See also the [article 1956 overview](rent-fixing.md).

## Provision status

| Provision | Scope | Index | Version | Model | Mechanical checks | Legal review | Overall |
|---|---|---|---|---|---|---|---|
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

## Articles 1956–1959.1 low-rental housing, repossession, and eviction coverage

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
· [Model](../../../QuebecLaw/ResidentialLease/RepossessionGrounds.lean)
· [Examples](../../../QuebecLaw/ResidentialLease/NoticeExamples.lean)

## Articles 1960–1964 repossession and eviction procedure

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
· [Model](../../../QuebecLaw/ResidentialLease/RepossessionProcedure.lean)
· [Examples](../../../QuebecLaw/ResidentialLease/NoticeExamples.lean)

## Article 1959.2 and articles 1965–1970 eviction and repossession consequences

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
· [Model](../../../QuebecLaw/ResidentialLease/RepossessionConsequences.lean)
· [Examples](../../../QuebecLaw/ResidentialLease/NoticeExamples.lean)
