# Tax residence, establishments, control, elections and currency

[Chapter coverage](README.md) · [Lean models](../../QuebecLaw/TaxationAct/Provisions091To180.lean) · [Checked examples](../../QuebecLaw/TaxationAct/Provisions091To180Examples.lean)

The January 1, 2026 French and English XML editions agree on the ordering and section dates for positions 91–180, sections 11.1–21.4.25. The slice records 88 partial models and two repeals. Models require verified applicability, including the legal edition, historical date, entity classification and statutory purpose. Valuations, elections and cross-references are independently verified inputs. Independent legal review remains open.

| Provision | Status | Modeled scope, disposition and remaining work | Publisher date FR / EN | XML identifiers FR / EN |
|---|---|---|---|---|
| I-3, s. 11.1 | Partial | `federalNonResidenceDeeming`. Captures Part I deeming despite section 11, with statutory exception. | `20060301` / `20060301` | `214032` / `207741` |
| I-3, s. 11.1.1 | Partial | `foreignShippingCorporateResidence`. Captures foreign-residence gateway. Also models the ongoing 50% cost threshold via `shippingHoldingCostThresholdThroughout`. Verify eligible cost inputs, gross revenue and election. | `20251028` / `20251028` | `214033` / `207742` |
| I-3, s. 11.1.1.1 | Partial | `allocatedPartnershipProfitCountsAsGrossRevenue`. Captures deeming for §11.1.1 first paragraph b. | `20251028` / `20251028` | `231997` / `232332` |
| I-3, s. 11.1.1.2 | Partial | `shippingSupportEntityQualifies`. Captures gateway. Verify qualifying services, linked ownership, holder affiliation and statutory counterfactual. | `20251028` / `20251028` | `231998` / `232333` |
| I-3, s. 11.1.1.3 | Partial | `shippingSupportDeemingApplies`. Captures principal-business and designated service revenue deeming, limited to listed purposes. | `20251028` / `20251028` | `231999` / `232334` |
| I-3, s. 11.1.1.4 | Partial | `eligibleCorporateShippingInterest`. Captures corporate eligible interest thresholds. Models the trust and partnership value threshold separately in `eligibleTrustOrPartnershipShippingInterest`. Verify relevant interests, votes, and values. | `20251028` / `20251028` | `232000` / `232335` |
| I-3, s. 11.1.1.5 | Partial | `affiliateInterestAggregationApplies`. Captures attribution for eligible interests, including partnership affiliates. Verify holder and affiliate status. | `20170208` / `20170208` | `232001` / `232336` |
| I-3, s. 11.1.2 | Partial | `ceasedTrustDeemedResidentThroughYearEnd`. Captures residence deeming from cessation to year end. Earlier residence remains separate. | `20060301` / `20060301` | `214034` / `207743` |
| I-3, s. 11.2 | Repealed | Whole section repealed in both archived editions. Earlier use requires verified predecessor text and applicability. | `20060301` / `20060301` | `214035` / `207744` |
| I-3, s. 11.3 | Partial | `continuanceDeterminesIncorporationJurisdiction`. Captures location deeming interval. For §11, incorporation specifically deemed at continuation time. | `20060301` / `20060301` | `214036` / `207745` |
| I-3, s. 11.4 | Repealed | Whole section repealed in both archived editions. Earlier use requires verified predecessor text and applicability. | `20130605` / `20130605` | `214037` / `207746` |
| I-3, s. 11.5 | Partial | `nonresidentTaxYearFollowsResidentMethod`. Captures taxation-year method default. Income inclusion rule separately applies. | `20060301` / `20060301` | `214038` / `207747` |
| I-3, s. 12 | Partial | `establishmentAtBusinessPlace`. Captures basic location definition and fallback. | `20060301` / `20060301` | `214039` / `207748` |
| I-3, s. 13 | Partial | `establishmentViaDependentRepresentative`. Captures representation routes. Mere independent dealings, purchasing office or subsidiary control are insufficient alone. | `20060301` / `20060301` | `214040` / `207749` |
| I-3, s. 14 | Partial | `landOwnershipEstablishmentDeemed`. Captures land-specific provincial establishment. | `20060301` / `20060301` | `214041` / `207750` |
| I-3, s. 15 | Partial | `machineryEstablishmentDeemed`. Captures deemed location and sports exception. | `20060301` / `20060301` | `214042` / `207751` |
| I-3, s. 16 | Partial | `insurerEstablishmentDeemed`. Captures registered or permitted locations. | `20060301` / `20060301` | `214043` / `207752` |
| I-3, s. 16.0.1 | Partial | `headOfficeEstablishmentFallback`. Captures articles-based fallback. | `20110217` / `20110217` | `222022` / `221976` |
| I-3, s. 16.1 | Partial | `nonresidentActivityEstablishmentDeemed`. Captures listed Canadian activities and sports exception. | `20060301` / `20060301` | `214044` / `207753` |
| I-3, s. 16.1.1 | Partial | `sportsActivityExemptFromEstablishmentDeeming`. Captures exclusion from §§15 and 16.1 for related activities. | `20060301` / `20060301` | `214045` / `207754` |
| I-3, s. 16.1.2 | Partial | `treatyEstablishmentMeaningApplies`. Captures treaty override of §§12–16.1 for listed purposes. | `20151021` / `20151021` | `214046` / `207755` |
| I-3, s. 16.2 | Partial | `offshoreAreaCountsAsProvince`. Captures both live areas. Paragraphs c and d are repealed; verify federal boundaries. | `20161201` / `20161201` | `214047` / `207756` |
| I-3, s. 17 | Partial | `relatedGroup`. Captures pairwise relatedness among distinct group members. | `20060301` / `20060301` | `214048` / `207757` |
| I-3, s. 18 | Partial | `relatedPersonsNotAtArmsLength`. Captures Part I deeming. Personal trust route and residual fact tests separately apply. | `20090515` / `20090515` | `214049` / `207758` |
| I-3, s. 19 | Partial | `naturalPersonsRelated`. Captures subsection 1(a). `corporationsRelatedThroughSameCorporation` captures one corporate relatedness rule. Other control and amalgamation routes remain open. | `20060301` / `20060301` | `214050` / `207759` |
| I-3, s. 20 | Partial | `groupControlDeemed`. Captures related-group deeming regardless of larger controlling group. Rights and cross-corporate shareholder rules remain open. | `20060301` / `20060301` | `214051` / `207760` |
| I-3, s. 21 | Partial | `bloodRelationshipDefined`. Captures blood relationship and exception. Marriage and adoption separately defined. | `20060301` / `20060301` | `214052` / `207761` |
| I-3, s. 21.0.1 | Partial | `majorityInterestBeneficiaryThreshold`. Captures strict majority by income or capital value, including applicable affiliates. Other definitions remain open. | `20171207` / `20171207` | `214053` / `207762` |
| I-3, s. 21.0.2 | Partial | `selfAffiliationDeemed`. Captures reflexive affiliation and partnership inclusion. Trust and discretionary powers separate. | `20060301` / `20151026` | `214054` / `207763` |
| I-3, s. 21.0.3 | Partial | `spousesAreAffiliated`. Captures spouse route. Corporate, partnership and trust routes remain open. | `20060301` / `20060301` | `214055` / `207764` |
| I-3, s. 21.0.4 | Partial | `amalgamatedCorporationsDeemedAffiliated`. Captures conditional new and predecessor corporations’ affiliation. Verify counterfactual shareholding and affiliation. | `20060301` / `20060301` | `214056` / `207765` |
| I-3, s. 21.0.5 | Partial | `fixedTrustInterestRequiresRestrictedAppointmentPower`. Captures fixed-interest appointment-power exception. Verify nature of power and other definitions. | `20200924` / `20200924` | `232002` / `232337` |
| I-3, s. 21.0.6 | Partial | `lossRestrictionEvent`. Captures corporate and trust routes. Verify exceptions and deemed timing. | `20170208` / `20170208` | `232003` / `232338` |
| I-3, s. 21.0.7 | Partial | `investmentFundChangeExcluded`. Captures paragraph f. Other equity transfer or continuity exclusions remain open. | `20171207` / `20171207` | `232004` / `232339` |
| I-3, s. 21.0.8 | Partial | `newSubsidiaryMajorityInterestDeeming`. Captures paragraph a with two exceptions. Exchange/distribution route remains open. | `20170208` / `20170208` | `232005` / `232340` |
| I-3, s. 21.0.9 | Partial | `familyMembersAffiliatedForTrustLossChapter`. Captures paragraph a(ii). Modified control and anti-avoidance rules remain external. | `20171207` / `20171207` | `232006` / `232341` |
| I-3, s. 21.0.10 | Partial | `trustLossEventDeemedAtDayStart`. Captures start-of-day default and election exception. | `20170208` / `20170208` | `232007` / `232342` |
| I-3, s. 21.0.11 | Partial | `trustBalanceDueDeadlineSubstitution`. Captures specified trust deadlines tied to balance-due day. Reporting person deadline under b separately applies. | `20171207` / `20171207` | `234471` / `234536` |
| I-3, s. 21.1 | Partial | `corporateAcquisitionRulesApplyForListedPurpose`. Routes listed purposes to §§21.2–21.3.1. Verify full enumeration. | `20210604` / `20210604` | `214057` / `207766` |
| I-3, s. 21.2 | Partial | `amalgamationCausesAcquisitionOfPredecessorControl`. Captures paragraph b under its counterfactual test. Verify affected predecessor and subsidiaries; paragraph c and sole-cause rule separately apply. | `20060301` / `20060301` | `214058` / `207767` |
| I-3, s. 21.2.1 | Partial | `shareExchangeControlDeemed`. Captures deemed control of acquirer and its immediately pre-exchange subsidiaries. Verify relatedness, continuing ownership and §21.3. | `20060301` / `20060301` | `214059` / `207768` |
| I-3, s. 21.2.2 | Partial | `siftExchangeControlDeemed`. Captures qualifying SIFT/REIT exchange, redemption, surrender or distribution. Verify definitions, exceptions and §21.3. | `20151026` / `20151026` | `223160` / `223115` |
| I-3, s. 21.2.2.1 | Partial | `trustOrPartnershipExchangeControlDeemed`. Captures trust or partnership transaction gateway. Verify paragraph exceptions and §21.3. | `20210602` / `20210602` | `253292` / `253435` |
| I-3, s. 21.2.3 | Partial | `trustLossEventChangesCorporateControl`. Captures deemed acquisition at event for corporation and pre-event subsidiaries. | `20170208` / `20170208` | `232008` / `232343` |
| I-3, s. 21.3 | Partial | `relatedTransferAloneNotControlAcquisition`. Captures exception in paragraph a(i). Other exceptions remain open. | `20170208` / `20170208` | `214060` / `207769` |
| I-3, s. 21.3.1 | Partial | `shareDispositionAloneNotControlAcquisition`. Captures first-paragraph continuity rule. Other exceptions remain open. | `20170208` / `20170208` | `214061` / `207770` |
| I-3, s. 21.3.2 | Partial | `historicalSignificantOwnerControlException`. Captures 50% threshold. Verify attribution and modified dates under §21.3.7. | `20060613` / `20060613` | `220400` / `220257` |
| I-3, s. 21.3.3 | Partial | `deferredControlAcquisitionNowOccurs`. Captures first later acquisition trigger. | `20060613` / `20060613` | `220401` / `220258` |
| I-3, s. 21.3.4 | Partial | `historicalSignificantShareholderThreshold`. Captures individual threshold for post-June 11 application. Group requirements and modified dates remain open. | `20060613` / `20060613` | `220402` / `220259` |
| I-3, s. 21.3.5 | Partial | `intermediaryOwnershipDisregardedWhenAttributed`. Captures one anti-double-counting deeming under paragraph b. Verify attribution and statutory exceptions. | `20060613` / `20060613` | `220403` / `220260` |
| I-3, s. 21.3.6 | Partial | `intermediaryCorporateShareAttributionThreshold`. Captures 50% shareholder route. Group and multiple-intermediary caps remain open. | `20060613` / `20060613` | `220404` / `220261` |
| I-3, s. 21.3.7 | Partial | `modifiedHistoricControlDatesApply`. Captures substitution of March 30 and 31, 2004 for June 11 and 12, 2003 respectively. | `20071107` / `20071107` | `220405` / `220262` |
| I-3, s. 21.4 | Partial | `contingentControlDisregard`. Captures deemed absence of control only under full statutory conditions. Verify enforceable arrangement, expectation and remaining facts. | `20060301` / `20060301` | `214062` / `207771` |
| I-3, s. 21.4.0.1 | Partial | `tieredCorporateControl`. Captures direct upper corporation and its controllers. | `20060301` / `20060301` | `214063` / `207772` |
| I-3, s. 21.4.0.2 | Partial | `firstTierGroupControl`. Captures first-tier and replacement-group routes. | `20060301` / `20060301` | `214064` / `207773` |
| I-3, s. 21.4.0.3 | Partial | `expandedControlConstructionApplies`. Captures direct or indirect control reading for §§21.4.0.1–.2. | `20060301` / `20060301` | `214065` / `207774` |
| I-3, s. 21.4.1 | Partial | `qualifyingRightTreatedAsExercised`. Captures immediate, absolute exercise deeming when statutory purpose verified. Enumerated purposes external. | `20210604` / `20210604` | `214066` / `207775` |
| I-3, s. 21.4.1.1 | Partial | `nonShareCorporationDeemedShares`. Captures single-class share capital and participant-shareholder deeming. Minister’s reasonable share allocation external. | `20060301` / `20060301` | `214067` / `207776` |
| I-3, s. 21.4.2 | Partial | `corporateAcquisitionDeemedAtDayStart`. Captures day-start rule and exceptions. | `20100420` / `20100420` | `214068` / `207777` |
| I-3, s. 21.4.2.1 | Partial | `attributeTradingRestrictionDefined`. Captures definition. Verify provision enumeration and specified-provision distinction. | `20251028` / `20251028` | `232009` / `232344` |
| I-3, s. 21.4.2.2 | Partial | `valueThresholdCrossingTriggersControlRules`. Captures strict 75% threshold crossing and anti-avoidance conditions. Verify related valuation rules. | `20170208` / `20170208` | `232010` / `232345` |
| I-3, s. 21.4.2.3 | Partial | `attributeTradingControlAcquisitionDeemed`. Captures acquisition timing for corporation and controlled corporations. Continuing deeming and restricted purposes require separate analysis. | `20170208` / `20170208` | `232011` / `232346` |
| I-3, s. 21.4.2.4 | Partial | `thresholdAvoidanceTransactionsDisregarded`. Captures disregard under paragraph a. Deemed exercise of rights remains open. | `20170208` / `20170208` | `232012` / `232347` |
| I-3, s. 21.4.2.5 | Partial | `nilValueAssumedIncomeAndNetAssets`. Captures both statutory valuation assumptions. | `20170208` / `20170208` | `232013` / `232348` |
| I-3, s. 21.4.2.6 | Partial | `attributeTradingRestrictionsExtendToOtherCorporation`. Captures deemed application as if other corporation control acquired then. | `20241205` / `20241205` | `232014` / `232349` |
| I-3, s. 21.4.3 | Partial | `foreignDividendDeemedInterest`. Captures characterization for listed purposes. Verify excluded portion and specific deduction rules. | `20060301` / `20060301` | `214069` / `207778` |
| I-3, s. 21.4.3.1 | Partial | `dividendExcludedFromInterestDeeming`. Captures exclusion for qualifying portion. | `20190619` / `20190619` | `241989` / `242035` |
| I-3, s. 21.4.4 | Partial | `electionCoordinationChapterApplies`. Captures chapter gateway and elector status. | `20090515` / `20090515` | `221122` / `220964` |
| I-3, s. 21.4.5 | Partial | `actualAmendmentDateControls`. Captures actual date for specified Québec purposes. Rescission deeming remains open. | `20101027` / `20101027` | `221123` / `220965` |
| I-3, s. 21.4.6 | Partial | `federalElectionNoticeTimely`. Captures later of 30 days and filing deadline on serial days. `federalElectionNoticePackageComplies` captures the written package. Verify notifier and tax-liability exception. | `20120509` / `20120509` | `221124` / `220966` |
| I-3, s. 21.4.6.1 | Partial | `firstLiabilityElectionNotificationRequired`. Captures late-emerging notification trigger. Verify first-liable member filing date and exception. | `20120509` / `20120509` | `222264` / `222201` |
| I-3, s. 21.4.7 | Partial | `omissionPenaltyDollars`. Captures per-day amount and cap. | `20120509` / `20120509` | `221125` / `220967` |
| I-3, s. 21.4.8 | Partial | `federalElectionReliefPenaltyDollars`. Captures penalty formula. Verify timing and accrued complete months; notice and Québec election consequences remain open. | `20090515` / `20090515` | `221126` / `220968` |
| I-3, s. 21.4.9 | Partial | `olderQuebecElectionKeepsPriorRules`. Captures prior-version continuity subject to referenced exceptions. | `20090515` / `20090515` | `221127` / `220969` |
| I-3, s. 21.4.10 | Partial | `federalElectionMinisterialReliefPenalty`. Captures penalty formula for Minister-granted relief. Verify older election, dates and alternative routes. | `20090515` / `20090515` | `221128` / `220970` |
| I-3, s. 21.4.11 | Partial | `quebecElectionMinisterialReliefPenalty`. Captures penalty formula for granted application. Verify transitions, revocation and consent routes. | `20090515` / `20090515` | `221129` / `220971` |
| I-3, s. 21.4.12 | Partial | `partnershipPenaltyAssessmentPermitted`. Captures Minister’s determination and notice authority. | `20090515` / `20090515` | `221130` / `220972` |
| I-3, s. 21.4.13 | Partial | `combinedElectionPenaltyWithinCap`. Captures aggregate cap for a particular election. | `20090515` / `20090515` | `221131` / `220973` |
| I-3, s. 21.4.14 | Partial | `electionConsequentialAssessmentRequired`. Captures consequential assessments despite §§1010–1011. | `20090515` / `20090515` | `221132` / `220974` |
| I-3, s. 21.4.15 | Partial | `coveredOperationTreatedAsElection`. Captures election construction for listed acts including rescission and certain arrangements. | `20090515` / `20090515` | `221133` / `220975` |
| I-3, s. 21.4.16 | Partial | `canadianCurrencyYear`. Captures chapter definition. Verify year ordering and other currency/debt definitions. | `20210602` / `20210602` | `221704` / `221645` |
| I-3, s. 21.4.17 | Partial | `defaultForeignAmountUsesOriginDayRate`. Captures spot conversion to Canadian currency on origin day. Verify rate and statutory exceptions. | `20190619` / `20190619` | `221705` / `221646` |
| I-3, s. 21.4.18 | Partial | `functionalCurrencyRulesApply`. Captures Québec gateway via federal result. Election and revocation otherwise follow Chapter V.2. | `20100420` / `20100420` | `221706` / `221647` |
| I-3, s. 21.4.19 | Partial | `statutoryDollarReferenceUsesFirstDayRate`. Captures paragraph b. Other conversion, income and statutory language substitutions remain open. | `20190619` / `20190619` | `221707` / `221648` |
| I-3, s. 21.4.20 | Partial | `partnershipFirstFunctionalPeriodGate`. Captures initial partnership fiscal period. Remaining currency and year deeming external. | `20190619` / `20190619` | `221708` / `221649` |
| I-3, s. 21.4.21 | Partial | `foreignAffiliateIncomeCurrencyRuleApplies`. Routes determination to regulations under §579 accounting for federal §261(6.1). | `20100420` / `20100420` | `221709` / `221650` |
| I-3, s. 21.4.22 | Partial | `eligibleCarryoverCurrencyRateDay`. Captures conversion to elected functional currency. Verify enumerated amounts and eligibility. | `20251028` / `20251028` | `221710` / `221651` |
| I-3, s. 21.4.23 | Partial | `preTransitionDebtConversionRateDay`. Captures issue and opening principal rate date for other-currency debt. | `20100420` / `20100420` | `221711` / `221652` |
| I-3, s. 21.4.24 | Partial | `preTransitionDebtIssueTimeDeemed`. Captures issue immediately before first functional currency year for listed purposes only. | `20100420` / `20100420` | `221712` / `221653` |
| I-3, s. 21.4.25 | Partial | `deemedDebtPaymentCurrencyResult`. Captures exact proportional formula. Verify counterfactual gain or loss, debt currency, and two-stage reversion conversion. | `20100420` / `20100420` | `221713` / `221654` |

[Official French consolidation](https://www.legisquebec.gouv.qc.ca/fr/document/lc/I-3) · [Official English consolidation](https://www.legisquebec.gouv.qc.ca/en/document/cs/I-3)
