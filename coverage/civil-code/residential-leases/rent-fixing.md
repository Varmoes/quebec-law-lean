# Rent fixing and adjustments

[Residential leases](README.md) · [Coverage home](../../README.md)

See also the [article 1948 overview](occupancy-and-renewal.md) and the [low-rental housing rules](low-rental-housing.md).

## Provision status

| Provision | Scope | Index | Version | Model | Mechanical checks | Legal review | Overall |
|---|---|---|---|---|---|---|---|
| CCQ-1991, art. 1949 | Ground to contest an excessive or inadequate rent adjustment. | Indexed | Source snapshot identified; applicability pending | Partial | Passed for modeled scope | Pending | In progress |
| CCQ-1991, art. 1950 | Prior-rent comparison, prior court fixing, and relative application periods. | Indexed | Source snapshot identified; applicability pending | Partial | Passed for modeled scope | Pending | In progress |
| CCQ-1991, art. 1951 | Exclusion of a lessee by statutory continuation from the new-lessee remedy. | Indexed | Source snapshot identified; applicability pending | Partial | Passed for modeled scope | Pending | In progress |
| CCQ-1991, art. 1952 | Court duties on rent and relative value when authorizing a lease change. | Indexed | Source snapshot identified; applicability pending | Partial | Passed for modeled scope | Pending | In progress |
| CCQ-1991, art. 1953 | Regulatory standards, duration of fixed rent, and limits on spreading arrears. | Indexed | Source snapshot identified; applicability pending | Partial | Passed for modeled scope | Pending | In progress |
| CCQ-1991, art. 1954 | Duration of rent fixed on a new-lessee application and eligibility for annual fixing. | Indexed | Source snapshot identified; applicability pending | Partial | Passed for modeled scope | Pending | In progress |
| CCQ-1991, art. 1955 | Classification of dwellings subject to rent-fixing restrictions and whether the lessor may invoke a restriction. | Indexed | Source snapshot identified; applicability pending | Partial | Passed for modeled scope | Pending | In progress |
| CCQ-1991, art. 1955.1 | Qualifying conversion, first-lease rent and notice, and relative application periods. | Indexed | Source snapshot identified; applicability pending | Partial | Passed for modeled scope | Pending | In progress |
| CCQ-1991, art. 1956 | Referral to the special rules for low-rental housing. | Indexed | Source snapshot identified; applicability pending | Partial | Passed for modeled scope | Pending | In progress |

## Articles 1948–1950 contest and rent-fixing coverage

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
· [Model](../../../QuebecLaw/ResidentialLease/RentFixingApplications.lean)
· [Examples](../../../QuebecLaw/ResidentialLease/NoticeExamples.lean)

## Articles 1951–1954 rent determination coverage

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
· [Model](../../../QuebecLaw/ResidentialLease/RentDetermination.lean)
· [Examples](../../../QuebecLaw/ResidentialLease/NoticeExamples.lean)

## Articles 1955 and 1955.1 rent-fixing coverage

| Provision | Mechanically checked scope | Open work |
|---|---|---|
| 1955 | Cooperative and qualifying building restrictions, lease disclosure, five-year maximum rent disclosure for qualifying buildings, and exclusion for a qualifying seniors’ dwelling conversion. | Compute the five-year period from readiness for intended use. Check lease disclosures and transitional rules. Verify how this classification feeds the article 1945 duty to vacate before connecting the models. |
| 1955.1 | Classifies the conversion and first lease. Computes prior rent less discontinued benefit costs plus a supplied permitted adjustment. Checks delivery and content of the notice. Selects one month from lease conclusion, two months from lease beginning when no notice was received, or two months from awareness of misrepresentation. | Derive the permitted adjustment from regulations. Verify cost allocation, notice classification, actual filing dates, and legal applicability. |

The December 8, 2026 bilingual XML export records `20260224` for article 1955
and `20220610` for article 1955.1 as publisher metadata. The models use
classified facts. Historical applicability and Québec jurist review remain open.
[Article 1955](https://www.legisquebec.gouv.qc.ca/en/document/cs/CCQ-1991#se:1955)
· [Article 1955.1](https://www.legisquebec.gouv.qc.ca/en/document/cs/CCQ-1991#se:1955_1)
· [Restriction model](../../../QuebecLaw/ResidentialLease/RentFixingRestriction.lean)
· [First-lease model](../../../QuebecLaw/ResidentialLease/SeniorsConversionLease.lean)
· [Examples](../../../QuebecLaw/ResidentialLease/NoticeExamples.lean)
