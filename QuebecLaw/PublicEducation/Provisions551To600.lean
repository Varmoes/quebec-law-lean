namespace QuebecLaw.PublicEducation.Provisions551To600

/-- I-13.3 s. 305. Exclusive collector for a natural-person owner satisfying either English
    electoral link, subject to section 304. -/
def englishCentreCollectsExclusively (naturalPersonOwner section304Applies
    englishCentreHasTerritorialJurisdiction onLatestElectorsList
    sinceExercisedSection18VotingOption : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (naturalPersonOwner ∧ ¬ section304Applies ∧
    englishCentreHasTerritorialJurisdiction ∧ (onLatestElectorsList ∨
    sinceExercisedSection18VotingOption))

/-- I-13.3 s. 306. Owner’s effective election and three terminating events. -/
def chosenCentreCollectsExclusively (naturalPersonOwner sections304Or305Apply
    electionNoticeToChosenCentreBeforeApril1 revokedInPrescribedManner
    appliedForChildAdmissionToOtherCoveredCentre enteredEnglishElectorsList : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (naturalPersonOwner ∧ ¬ sections304Or305Apply ∧
    electionNoticeToChosenCentreBeforeApril1 ∧ ¬ revokedInPrescribedManner ∧ ¬
    appliedForChildAdmissionToOtherCoveredCentre ∧ ¬ enteredEnglishElectorsList)

/-- I-13.3 s. 307. Proportional assessment based on qualifying student counts. -/
def residualAssessmentShareMatches (standardizedAssessment share centreStudents totalStudents :
    Nat) (sections304Through306Inapplicable centreHasTerritorialJurisdiction
    verifiedCommonTerritoryCountsAtPriorSeptember30 jointlyDeterminedProportion : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (sections304Through306Inapplicable ∧
    centreHasTerritorialJurisdiction ∧ verifiedCommonTerritoryCountsAtPriorSeptember30 ∧
    jointlyDeterminedProportion ∧ 0 < totalStudents ∧ centreStudents ≤ totalStudents ∧ share *
    totalStudents = standardizedAssessment * centreStudents)

/-- I-13.3 s. 313. Owner liability and full collection against a partner or undivided co-owner. -/
def wholeSchoolTaxClaimAvailable (taxOnTaxableImmovable owner
    partnershipMemberForPartnershipImmovable undividedCoOwner : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (taxOnTaxableImmovable ∧ (owner ∨
    partnershipMemberForPartnershipImmovable ∨ undividedCoOwner))

/-- I-13.3 s. 313.1. Subrogation into priorities and legal hypothecs. -/
def thirdPartySchoolTaxSubrogationEffective (payerOtherThanDebtor paidSchoolTaxOwedByDebtor
    receiptStatesThirdPartyPaymentForDebtor : Prop) (verifiedArchivedVersionApplies : Prop) : Prop
    :=
  verifiedArchivedVersionApplies ∧ (payerOtherThanDebtor ∧ paidSchoolTaxOwedByDebtor ∧
    receiptStatesThirdPartyPaymentForDebtor)

/-- I-13.3 s. 314. Sending duty after July 1 and separate-collector exception. -/
def schoolTaxPaymentRequestRequired (afterJuly1OfSchoolYear taxableImmovableOwner
    anotherCentreEntrustedUnder304Or307 : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (afterJuly1OfSchoolYear ∧ taxableImmovableOwner ∧ ¬
    anotherCentreEntrustedUnder304Or307)

/-- I-13.3 s. 315. Ordinary 31- and 121-day due dates and threshold for second instalment. -/
def ordinarySchoolTaxPaymentTiming (tax threshold daysAfterBill : Nat) (secondInstalment : Bool)
    (debtorChoosesTwoEqualPayments differentDeadlineValidlyFixed : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (¬ differentDeadlineValidlyFixed ∧ (if secondInstalment then
    debtorChoosesTwoEqualPayments ∧ threshold ≤ tax ∧ daysAfterBill = 121 else daysAfterBill = 31))

/-- I-13.3 s. 316. Interest benchmark at Gazette publication and fiscal start. -/
def schoolTaxInterestRateMatches (billRate statutoryRateAtNoticePublication : Nat)
    (noticePublishedUnder303_7 applicableSchoolYearOnOrAfterJuly1 : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (noticePublishedUnder303_7 ∧ applicableSchoolYearOnOrAfterJuly1
    ∧ billRate = statutoryRateAtNoticePublication)

/-- I-13.3 s. 317. Exception to waiver ban for a bill strictly under two dollars. -/
def schoolTaxOrInterestWaiverAvailable (annualBillCents : Nat) (centreWaivesSchoolTaxOrInterest :
    Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (centreWaivesSchoolTaxOrInterest ∧ annualBillCents < 200)

/-- I-13.3 s. 317.1. Priority and hypothec attach concurrently; registration does not extinguish
    priority. -/
def schoolTaxHasPriorClaimAndLegalHypothec (schoolTaxDue taxableImmovableSubjectToTax : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (schoolTaxDue ∧ taxableImmovableSubjectToTax)

/-- I-13.3 s. 317.2. Registration and proof for a qualifying creditor request. -/
def priorClaimDeclarationRequestCoreComplies (executionProceedingsOrRegisteredHypothecaryNotice
    requestRegistered proofOfNotificationLodged : Prop) (verifiedArchivedVersionApplies : Prop) :
    Prop :=
  verifiedArchivedVersionApplies ∧ (executionProceedingsOrRegisteredHypothecaryNotice ∧
    requestRegistered ∧ proofOfNotificationLodged)

/-- I-13.3 s. 318. Three-year recovery prescription. -/
def schoolTaxRecoveryActionWithinPrescription (actionAgainstOwner forSchoolTax
    withinThreeYearsFromTaxPayableDate : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (actionAgainstOwner ∧ forSchoolTax ∧
    withinThreeYearsFromTaxPayableDate)

/-- I-13.3 s. 319. Montréal committee agreement exception to self-collection. -/
def comiteMayCollectForSchoolServiceCentre (agreementWithMontrealIslandSchoolTaxCommittee
    functionsWithinDelegatedScope : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (agreementWithMontrealIslandSchoolTaxCommittee ∧
    functionsWithinDelegatedScope)

/-- I-13.3 s. 322. Reciprocal remittances on the next April, July or November first. -/
def municipalSchoolTaxRemittanceDuty (municipalityHasAdditionalTaxToRemit
    centreHasOwnerReimbursementToRemit paidAtNearestFollowingStatutoryDate : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ ((municipalityHasAdditionalTaxToRemit ∨
    centreHasOwnerReimbursementToRemit) ∧ paidAtNearestFollowingStatutoryDate)

/-- I-13.3 s. 324. Municipal clerk duty to supply written-request information. -/
def municipalClerkInformationDutyApplies (centreWrittenRequest
    informationConcernsSchoolTaxOrSubstitutePayments : Prop) (verifiedArchivedVersionApplies :
    Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (centreWrittenRequest ∧
    informationConcernsSchoolTaxOrSubstitutePayments)

/-- I-13.3 s. 325. Civil Procedure Code default with special-rule precedence. -/
def movableExecutionOrdinaryProcedureApplies (executionSeizureOfMovableProperty
    specialSubdivisionRuleDisplaces : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (executionSeizureOfMovableProperty ∧ ¬
    specialSubdivisionRuleDisplaces)

/-- I-13.3 s. 326. Legal gate for movable enforcement with costs. -/
def movableSchoolTaxRecoveryAvailable (directorGeneral ownerTaxesDue movableWithinCentreTerritory
    exemptFromSeizure : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (directorGeneral ∧ ownerTaxesDue ∧ movableWithinCentreTerritory
    ∧ ¬ exemptFromSeizure)

/-- I-13.3 s. 327. Chair certificate, notice, court jurisdiction and filing. -/
def schoolTaxExecutionNoticeFilingComplies (noticePreparedByCentreChair
    chairCertificateStatesDebtAmountAndPayable competentCourtClerkByAmount filedAtCourtOffice :
    Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (noticePreparedByCentreChair ∧
    chairCertificateStatesDebtAmountAndPayable ∧ competentCourtClerkByAmount ∧ filedAtCourtOffice)

/-- I-13.3 s. 328. Bailiff routing and incorporated execution rules. -/
def bailiffExecutionProcedureComplies (noticeAddressedToBailiff
    bailiffUsesCivilProcedureExecutionRules : Prop) (verifiedArchivedVersionApplies : Prop) : Prop
    :=
  verifiedArchivedVersionApplies ∧ (noticeAddressedToBailiff ∧
    bailiffUsesCivilProcedureExecutionRules)

/-- I-13.3 s. 329. Sale day and place in public notice under procedural Code. -/
def movableSalePublicNoticeComplies (bailiffPublicNotice statesDayAndPlace
    civilProcedureCodeNoticeRequirementsMet : Prop) (verifiedArchivedVersionApplies : Prop) : Prop
    :=
  verifiedArchivedVersionApplies ∧ (bailiffPublicNotice ∧ statesDayAndPlace ∧
    civilProcedureCodeNoticeRequirementsMet)

/-- I-13.3 s. 330. Name and address contents for public notice. -/
def saleNoticeOwnerDetailsComply (statesNameOfPersonWhosePropertyWillBeSold
    statesAddressOfSamePerson : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (statesNameOfPersonWhosePropertyWillBeSold ∧
    statesAddressOfSamePerson)

/-- I-13.3 s. 331. Covered opposer, ordinary grounds or special annulment route. -/
def movableSaleOppositionGroundAvailable (debtorOrEntitledToClaimSeizedProperty article735Ground
    causeLikelyToAffectCentreClaim broughtAsAnnulmentInCompetentCourt : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (debtorOrEntitledToClaimSeizedProperty ∧ (article735Ground ∨
    (causeLikelyToAffectCentreClaim ∧ broughtAsAnnulmentInCompetentCourt)))

/-- I-13.3 s. 332. Oath, service on executing bailiff, court office and eight-day return. -/
def oppositionReturnProcedureComplies (daysAfterService : Nat)
    (oathAttestsTruthAndJusticeWithoutUnjustDelay servedOnExecutingBailiff
    returnedToCourtOfQuebecOffice : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (oathAttestsTruthAndJusticeWithoutUnjustDelay ∧
    servedOnExecutingBailiff ∧ returnedToCourtOfQuebecOffice ∧ daysAfterService ≤ 8)

/-- I-13.3 s. 333. Stay and return all proceedings after service. -/
def servedOppositionBailiffDutiesComply (daysAfterService : Nat) (oppositionServed
    proceedingsStayed proceedingsReturnedToCourtNamedInOpposition : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (oppositionServed → proceedingsStayed ∧
    proceedingsReturnedToCourtNamedInOpposition ∧ daysAfterService ≤ 8)

/-- I-13.3 s. 334. Proceedings follow relevant court rules. -/
def oppositionProceduralRule (coveredMovableSeizureAndSaleOpposition
    applyingRulesOfCourtWhereBrought : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (coveredMovableSeizureAndSaleOpposition ∧
    applyingRulesOfCourtWhereBrought)

/-- I-13.3 s. 335. Dismissal, resumed execution order, delivery and notice. -/
def saleMayResumeAfterDismissedOpposition (oppositionDismissed courtOrderedBailiffToProceed
    noticeAndJudgmentDelivered civilProcedureSaleNoticeGiven : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (oppositionDismissed ∧ courtOrderedBailiffToProceed ∧
    noticeAndJudgmentDelivered ∧ civilProcedureSaleNoticeGiven)

/-- I-13.3 s. 336. Unopposed branch and application of net proceeds to the taxes in notice. -/
def unopposedSaleProceedsApplicationComplies (noDistributionOpposition noticeAndProceedingsReturned
    netProceedsRemittedToDirectorGeneral netProceedsAppliedToSpecifiedTaxDebt : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (noDistributionOpposition ∧ noticeAndProceedingsReturned ∧
    netProceedsRemittedToDirectorGeneral ∧ netProceedsAppliedToSpecifiedTaxDebt)

/-- I-13.3 s. 337. Contested branch with holding deposit and court distribution. -/
def opposedSaleProceedsApplicationComplies (paymentOpposed netProceedsDepositedWithDirectorGeneral
    bailiffReturnedProceedingsToCourt paidAsCourtOrders : Prop) (verifiedArchivedVersionApplies :
    Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (paymentOpposed ∧ netProceedsDepositedWithDirectorGeneral ∧
    bailiffReturnedProceedingsToCourt ∧ paidAsCourtOrders)

/-- I-13.3 s. 338. Surplus is paid by director general to the former owner whose property was sold.
    -/
def surplusPaymentRequired (auctionProceedsSurplus recipientIsOwnerWhosePropertySold : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (auctionProceedsSurplus ∧ recipientIsOwnerWhosePropertySold)

/-- I-13.3 s. 339. Annual statement deadline and required owner and property particulars. -/
def annualArrearsStatementComplies (directorGeneralPreparedBeforeNovember
    ownerNamesAndAddressesIncluded taxableImmovablesDescribedFromRollAndUnderC19 : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (directorGeneralPreparedBeforeNovember ∧
    ownerNamesAndAddressesIncluded ∧ taxableImmovablesDescribedFromRollAndUnderC19)

/-- I-13.3 s. 340. Approval and transmission route under Municipal Code. -/
def municipalCodeArrearsStatementTransmissionComplies (coveredMunicipalCodeMunicipality
    immovableLocatedThere statementApprovedByBoard
    directorGeneralTransmittedToLocalClerkTreasurerBeforeNovember : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (coveredMunicipalCodeMunicipality ∧ immovableLocatedThere ∧
    statementApprovedByBoard ∧ directorGeneralTransmittedToLocalClerkTreasurerBeforeNovember)

/-- I-13.3 s. 341. Supplemental arrears statement sent before December 31. -/
def regionalArrearsStatementTransmissionComplies (municipalSaleStatementReceived
    previousTransmissionUnder340 statementSentToRegionalClerkTreasurerBeforeDecember31
    verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧
    ((municipalSaleStatementReceived ∧ ¬ previousTransmissionUnder340) →
      statementSentToRegionalClerkTreasurerBeforeDecember31)

/-- I-13.3 s. 342. Centre bid ceiling including sufficient amounts for covered prior or equal
    claims. -/
def schoolCentreAuctionBidWithinCap (bid taxPrincipal interest costs priorOrEqualClaims : Nat)
    (coveredSale authorisedSchoolCentreBidder : Prop) (verifiedArchivedVersionApplies : Prop) :
    Prop :=
  verifiedArchivedVersionApplies ∧ (coveredSale ∧ authorisedSchoolCentreBidder ∧ bid ≤ taxPrincipal
    + interest + costs + priorOrEqualClaims)

/-- I-13.3 s. 343. Redemption price components. -/
def redemptionPriceMatches (price acquisitionPrice statutoryInterest accruedMunicipalAndSchoolTaxes
    previouslyUnpaidTaxAmounts : Nat) (ownerExercisesRedemption coveredAuctionPurchase : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (ownerExercisesRedemption ∧ coveredAuctionPurchase ∧ price =
    acquisitionPrice + statutoryInterest + accruedMunicipalAndSchoolTaxes +
    previouslyUnpaidTaxAmounts)

/-- I-13.3 s. 344. Disposition obligation under s. -/
def unusedUnredeemedAuctionImmovableMustBeDisposed (acquiredByCentreAtAuction redeemed
    neededForCentreActivities : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (acquiredByCentreAtAuction ∧ ¬ redeemed ∧ ¬
    neededForCentreActivities)

end QuebecLaw.PublicEducation.Provisions551To600
