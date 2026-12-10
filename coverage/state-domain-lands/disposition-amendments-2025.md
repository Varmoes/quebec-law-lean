# 2025 amendments to State land disposition

[Regulation register](regulations.md)

O.C. 1378-2025, made November 12, 2025, enacted the attached *Regulation to amend the Regulation respecting the sale, lease and granting of immovable rights on lands in the domain of the State*, under T-8.1 §71. Both official Gazette editions were published November 26, 2025, volume 157, Part 2, no. 48. The French text is on pp. 6261–6265, publication 86779, and the English text is on pp. 3919–3923, publication 107767. The regulation commenced January 1, 2026. This topic covers nine amending, transitional and commencement clauses of the original instrument. The rest of the consolidated regulation and its amendment history remain open. Legal review remains pending.

[French Gazette issue](https://www.publicationsduquebec.gouv.qc.ca/fileadmin/gazette/pdf_encrypte/gaz_entiere/2548-F.pdf) · [English Gazette issue](https://www.publicationsduquebec.gouv.qc.ca/fileadmin/gazette/pdf_encrypte/gaz_entiere/2548-A.pdf) · [Lean models](../../QuebecLaw/StateDomainLands/DispositionAmendments2025.lean) · [Checked examples](../../QuebecLaw/StateDomainLands/DispositionAmendments2025Examples.lean)

| Provision | Status | Scope and remaining work | French Gazette page | English Gazette page |
| --- | --- | --- | --- | --- |
| O.C. 1378-2025, s. 1 | Partial | `bodyTextChanges` records removal of the alternative appropriate-means phrase from the fourth paragraph of §3. Full publication or notice requirements of §3 remain open. | 6261 | 3919 |
| O.C. 1378-2025, s. 2 | Partial | `bodyTextChanges` records the cross-reference change from Schedule I §7 to §10.1 at the specified position in §28.1. The underlying §28.1 facts and calculation remain open. | 6261 | 3919 |
| O.C. 1378-2025, s. 3 | Partial | `section28_3_1Rent` takes the greater of the minimum and other applicable calculation. `bodyTextChanges` also records the cross-reference substitution in item 2. Determine the applicable minimum and computed rent independently, including effective adjustments. | 6261 | 3919 |
| O.C. 1378-2025, s. 4 | Partial | `bodyTextChanges` removes “minimum” and substitutes Schedule I §12.0.1 for §7 in §35.1. Full accessory-rent applicability is addressed in part under clause 7. | 6261 | 3919 |
| O.C. 1378-2025, s. 5 | Partial | `bodyTextChanges` records the substitution of Schedule I §11 for market-value percentage in §35.4 paragraph 3. Underlying lease facts and §11 rent computation remain open. | 6261 | 3919 |
| O.C. 1378-2025, s. 6 | Partial | `bodyTextChanges` records deletion of the last sentence of §39 paragraph 1. Its historical text and effect require baseline verification. | 6261 | 3919 |
| O.C. 1378-2025, s. 7 | Partial | Filing and examination charges, changed rents, expanded application-use categories, §11 cross-reference, §12.0.1 limits and rent classes, §13 replacement and exception amounts, §16 rate, and all 49 four-period reference-value rows under §17. See the subclause table for details and bilingual differences. | 6261–6264 | 3919–3922 |
| O.C. 1378-2025, s. 8 | Partial | `transitionalIndexationDates` and `transitionalFixedIncreasesDollars` record April 1 indexation in 2026–2028 and January 1 fixed increases in 2027–2028 for the enumerated rents. Actual §3 indexation and combined rent calculation remain open. | 6264–6265 | 3922–3923 |
| O.C. 1378-2025, s. 9 | Partial | `effectiveDate` records the January 1, 2026 commencement. | 6265 | 3923 |

## Schedule I amendment subclauses

| Clause | Scope and remaining work |
| --- | --- |
| 7(1) | Adds lease amendment to filing-fee coverage in Schedule I §1 and restates the non-refundable $131 filing fee. The French amendment text expressly retains non-refundable wording. The English replacement excerpt does not repeat that wording. Whether and how it is retained by surrounding base text remains open. |
| 7(2) | `applicationFeeDollars` models the five new fee categories in paragraph (b). The input classification separates §1 ordinary examination from temporary occupation-licence and superficies-amendment exceptions, and uses the renewal term over one year where applicable. `addedApplicationUses` models paragraph (d). Paragraph (a) changes the lead-in terminology and the schedule reference, paragraph (c) removes item 8, and paragraph (e) removes the second paragraph. Prior texts, effects of deletion, and whether a case incurs more than one fee remain open. |
| 7(3)–(7) | `baseRentDollars` records $429 for §§7–8, $137 for §9, $232 for §10 and $395 for §10.1. Schedule I §7 applies to §§21 and 35.2, and §10.1 applies to §§28.1 and 28.3.1. |
| 7(8) | `schedule11RentReferenceSections` records §§34 and 35.4. |
| 7(9) | `accessoryRentEligible` checks the 1,000 m² and complementary/accessory limits. `baseRentDollars` gives $137 for the §24 case, $171 for the cottage lease case and $187 for other cases. The French text prints “187 $” where the English prints “187”; both present that number as the rent. Case classification and later rent increases remain separate. |
| 7(10) | `schedule13OrdinaryReplacementAmounts` records $50 and $150 for the two substitutions in the first paragraph. The $150 applies for the term of the licence. `schedule13MunicipalOrNonprofitLicenceRentDollars` records the $150 licence-term exception for municipal or nonprofit holders. The respective ordinary amount triggers remain dependent on the baseline text. |
| 7(11) | `schedule16RateTenThousandths` gives the replacement $0.0892. Its use in the §16 formula remains open. |
| 7(12) | `urbanPoleReferenceValue` covers the 49 urban poles and four historical lease issue periods. For La Pêche leases issued before 2020, the official French table prints $32,232 and the English table prints $3,232. Lean preserves both values through an edition selector. Reconciliation and application of the table to particular leases remain open. |
