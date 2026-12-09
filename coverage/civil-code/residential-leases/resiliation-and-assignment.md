# Resiliation and assignment

[Residential leases](README.md) · [Coverage home](../../README.md)

See [general termination and rent arrears](../general-leases/termination-and-renewal.md) for article 1883 and [general assignment and sublease](../general-leases/repair-accounting-and-transfer.md) for articles 1870–1874.

## Provision status

| Provision | Scope | Index | Version | Model | Mechanical checks | Legal review | Overall |
|---|---|---|---|---|---|---|---|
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

## Articles 1971–1974.1 lease resiliation coverage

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
· [Model](../../../QuebecLaw/ResidentialLease/LeaseResiliation.lean)
· [Examples](../../../QuebecLaw/ResidentialLease/NoticeExamples.lean)

## Articles 1975–1977 further lease resiliation coverage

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
· [Model](../../../QuebecLaw/ResidentialLease/AdditionalResiliation.lean)
· [Examples](../../../QuebecLaw/ResidentialLease/AdditionalResiliationExamples.lean)

## Articles 1978–1978.4 departure, assignment, and sublease rules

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
· [Model](../../../QuebecLaw/ResidentialLease/DepartureAfterLease.lean)
· [Examples](../../../QuebecLaw/ResidentialLease/DepartureAfterLeaseExamples.lean)
· [Assignment refusal and charges model](../../../QuebecLaw/ResidentialLease/DwellingAssignment.lean)
· [Assignment examples](../../../QuebecLaw/ResidentialLease/DwellingAssignmentExamples.lean)
