# Pharmacy authorizations from elsewhere in Canada

[Pharmacy Act coverage](README.md) · [Lean models](../../QuebecLaw/PharmacyAct/ExternalAuthorizations.lean) · [Checked examples](../../QuebecLaw/PharmacyAct/ExternalAuthorizationsExamples.lean)

The French archive document is dated July 23, 2026. The English archive document is a September 1, 2012 placeholder marked “See French Edition” and reproduces earlier French wording. The enabling references are Pharmacy Act section 3 and Professional Code section 94(q). The original is Decision of March 15, 2010, 2010 G.O. 2, 1153. The 2026 French archive records the section 2 amendment by OPQ 2026-1034, 2026 G.O. 2, 3970. The archived variants are modeled with verified applicability of the selected wording. [Official French consolidation](https://www.legisquebec.gouv.qc.ca/fr/document/rc/P-10,%20r.%205) · [Official English archive route](https://www.legisquebec.gouv.qc.ca/en/document/cr/P-10,%20r.%205)

| Provision | Status | Scope and remaining work | Publisher date FR / EN placeholder | XML identifiers FR / EN placeholder |
| --- | --- | --- | --- | --- |
| P-10, r. 5, s. 1 | Partial | `qualifiesForPermitRoute` models the legal authorization from another Canadian province or territory as opening the Order’s permit route. Verification of foreign-to-Québec credential status is external. | `20120901` / `20120901` | `140141` / `200696` |
| P-10, r. 5, s. 2 | Partial | `permitApplicationComplies` models a written application to the Secretary, proof of authorization and the fee under Professional Code section 86.0.1(8) in both versions. The earlier French text in the English placeholder also requires successful completion of Université de Montréal’s PHM-6510 course and proof accompanying the application. That requirement is absent from the July 23, 2026 French text. Fee amount and evidence review are external. | `20260723` / `20120901` | `140142` / `200697` |
| P-10, r. 5, s. 3 | Omitted | Both documents show “(Omis)” and cite section 3 of the original decision. Historical reconstruction requires that decision. | `20120901` / `20120901` | `140143` / `200698` |
