# Hague Service Convention extrajudicial service and general clauses

[Civil procedure](README.md) · [Coverage home](../README.md)

These provisions of Schedule I to C-25.01 have partial, mechanically checked Lean models. The schedule's publisher XML date is `20160101` in both official languages. The Convention was done at The Hague on 15 November 1965.

| Provision | Modeled scope | Lean definitions and checked examples |
|---|---|---|
| Schedule I, art. 17 | Authority or judicial officer's extrajudicial document may be sent for service between contracting States under Convention methods and conditions. | `article17ExtrajudicialTransmissionAvailable`, checked contracting-State gate. |
| Schedule I, art. 18 | Contracting State may designate other authorities and specify competence. Direct central-authority request remains available. Federal State may designate multiple central authorities. | `article18OtherAuthorityDesignationAvailable`, `article18DirectCentralAuthorityRequestAvailable`, `article18MultipleCentralAuthoritiesAvailable`; checked each route. |
| Schedule I, art. 19 | Preserves other means permitted by receiving State's internal law for incoming documents for service within that State. | `article19InternalTransmissionMethodPreserved`, checked absence of domestic authorization. |
| Schedule I, art. 20 | Two or more contracting States can agree to dispense with duplicate documents, specified language rules, article 5 fourth paragraph or article 12 second paragraph. | `article20InterStateWaiverAvailable`, checked duplicate-document waiver and unlisted subject. |
| Schedule I, art. 21 | Notify Dutch Foreign Ministry of designations and, where applicable, oppositions, declarations and changes. Notification at ratification/accession deposit or later. | `article21MustNotifyDutchForeignMinistry`, `article21NotificationTimingAvailable`; checked certificate authority, absent opposition and timing. |
| Schedule I, art. 22 | Articles 1–7 of the relevant 1905 or 1954 Hague civil procedure convention replaced between qualifying States also party to the earlier convention. | `article22EarlierArticleReplaced`, checked articles 7 and 8. |
| Schedule I, art. 23 | Earlier convention article 23 of 1905 and article 24 of 1954 preserved when identical communication methods used. | `article23PreservedEarlierArticle`, `article23EarlierRulePreserved`; checked method condition. |
| Schedule I, art. 24 | Supplementary agreements preserved unless States agree otherwise. | `article24SupplementaryAgreementApplies`, checked contrary agreement. |
| Schedule I, art. 25 | Preserves other conventions on covered matters subject to articles 22 and 24. | `article25OtherConventionPreserved`, checked qualifying preservation. |
| Schedule I, art. 26 | Signature open to States represented at Tenth Session. Ratification and deposit with Dutch Foreign Ministry. | `article26StateMaySign`, `article26RatificationDepositCompliant`; checked representation and deposit. |
| Schedule I, art. 27 | Initial force on day 60 after third ratification deposit; same delay after each later signatory ratification deposit. | `article27EffectiveDay`, checked both triggers. |
| Schedule I, art. 28 | Accession after initial entry into force for unrepresented State, with deposit. Timely objection by State ratifying before deposit bars effect, otherwise effective first day of month after last six-month objection period. | `article28AccessionAvailable`, `article28ObjectionBlocksAccession`, `article28AccessionEffectiveDate`; checked accession timing, objection status and effective date. |
| Schedule I, art. 29 | Territorial extension declared at signature, ratification or accession takes effect when Convention enters into force for declaring State. Later extensions take effect 60 days after notification to Dutch Foreign Ministry. | `article29InitialExtensionEffectiveDate`, `article29LaterExtensionEffectiveDay`; checked both routes. |
| Schedule I, art. 30 | Five-year cycle from initial force, including later parties. Tacit renewal except effective denunciation on six-month advance notice to Dutch Foreign Ministry, potentially limited by territory, with effect only for notifying State. | `article30CycleLengthYears`, `article30CycleAnchor`, `article30DenunciationQualifies`, `article30TacitRenewal`, `article30DenunciationAffects`; checked cycle, timeliness and limited effect. |
| Schedule I, art. 31 | Dutch Foreign Ministry notifies article 26 States and acceding States of signatures and ratifications, initial force, accessions and extensions with dates, designations, oppositions, declarations and denunciations. | `article31DutchForeignMinistryMustNotify`, checked acceding-State notice. |
| Schedule I, final clause | Both English and French texts authentic. One original held by Dutch Government archives, with diplomatic transmission of certified copies to Tenth Session States. | `finalClauseAuthenticLanguages`, `finalClauseDepositAndTransmissionCompliant`; checked languages and transmission. |

## Remaining work

Determine actual State-party status, territorial coverage, recognized authorities, permitted transmission methods and relevant notices, declarations, objections and agreements. For article 22, establish the qualifying relationship under both language versions, including the French text's reference to ratification. Compute the calendar periods and the first day of the month based on legally effective deposit or notification dates. The model takes those dates and State classifications as inputs. Confirm status records, renewal cycles and foreign law directly before applying the rules. Legal review remains pending.

[Official French Schedule I](https://www.legisquebec.gouv.qc.ca/fr/document/lc/C-25.01#sc-nb:1)
· [Official English Schedule I](https://www.legisquebec.gouv.qc.ca/en/document/cs/C-25.01#sc-nb:1)
· [Model](../../QuebecLaw/CivilProcedure/HagueServiceGeneralClauses.lean)
· [Examples](../../QuebecLaw/CivilProcedure/HagueServiceGeneralClausesExamples.lean)
