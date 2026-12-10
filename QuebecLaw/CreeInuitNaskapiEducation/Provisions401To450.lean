namespace QuebecLaw.CreeInuitNaskapiEducation.Provisions401To450

/-- Verify archived edition and territorial and institutional applicability. -/
structure Applicability where
  verifiedArchivedEdition : Prop

/-- I-14, s. 353. Standardized amount is used, assessment roll persists until replacement and amendments follow F-2.1. -/
def assessmentRollRules (law : Applicability)
    (standardizedTaxableAssessmentUsed : Prop)
    (priorRollReplaced : Prop)
    (priorRollRemainsInForce : Prop)
    (amendmentConformsToMunicipalTaxationAct : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (standardizedTaxableAssessmentUsed ∧ (¬ priorRollReplaced → priorRollRemainsInForce) ∧ amendmentConformsToMunicipalTaxationAct)

/-- I-14, s. 354. Statutory imposition window and target school year. Late imposition alone does not render the assessment null. -/
def schoolAssessmentTiming (law : Applicability)
    (imposedBetweenJune15AndAug1 : Prop)
    (schoolYearEndsFollowingJune30 : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (imposedBetweenJune15AndAug1 ∧ schoolYearEndsFollowingJune30)

/-- I-14, s. 354.1. Expenses under §226 exceeding 6 percent or rate exceeding 25 cents per 100 dollars trigger approval, except §45 or §220 special tax. -/
def assessmentRequiresElectorApproval (law : Applicability)
    (expenses netExpense rateCentsPerHundred : Nat)
    (specialTaxUnder45Or220 : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (¬ specialTaxUnder45Or220 ∧ (100 * expenses > 6 * netExpense ∨ rateCentsPerHundred > 25))

/-- I-14, s. 354.1.1. Eligibility and filing deadline for choosing a board where no child is enrolled. -/
def assessmentOptionTimely (law : Applicability)
    (ownerInCommonTerritoryWithNoChildEnrolledInEitherBoard : Prop)
    (optionMadeBeforePriorAprilFirst : Prop)
    (transmittedToChosenBoardBeforePriorAprilFirst : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (ownerInCommonTerritoryWithNoChildEnrolledInEitherBoard ∧ optionMadeBeforePriorAprilFirst ∧ transmittedToChosenBoardBeforePriorAprilFirst)

/-- I-14, s. 354.1.2. Election-based board payment for intervening school years absent option. -/
def electionBasedAssessmentDuty (law : Applicability)
    (qualifyingElectorWithoutOptionDuringElectionYear : Prop)
    (followingSchoolYearBeforeNextElectionYear : Prop)
    (payBoardWhereElectorVotes : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (qualifyingElectorWithoutOptionDuringElectionYear ∧ followingSchoolYearBeforeNextElectionYear ∧ payBoardWhereElectorVotes)

/-- I-14, s. 354.1.3. Payment to regional member board triggers regional payment obligation. -/
def regionalAssessmentDuty (law : Applicability)
    (assessmentPaidToMemberBoard : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (assessmentPaidToMemberBoard)

/-- I-14, s. 354.2. Classifies costs eligible for §354.1 net expense. -/
def netExpenseForApproval (law : Applicability)
    (grantEligibleOperatingExpense : Prop)
    (capitalizationFundDebtService : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (grantEligibleOperatingExpense ∧ ¬ capitalizationFundDebtService)

/-- I-14, s. 354.3. New limit applies for the following two school years. -/
def newApprovalLimitWindow (law : Applicability)
    (approvedByElectors : Prop)
    (yearsAfterApprovedSchoolYear : Nat) : Prop :=
  law.verifiedArchivedEdition ∧ (approvedByElectors ∧ 1 ≤ yearsAfterApprovedSchoolYear ∧ yearsAfterApprovedSchoolYear ≤ 2)

/-- I-14, s. 355. Trigger for immediate roll preparation after imposition or required approval. -/
def collectionRollTrigger (law : Applicability)
    (assessmentImposed : Prop)
    (electorApprovalRequired : Prop)
    (electorApprovalObtained : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (assessmentImposed ∧ (electorApprovalRequired → electorApprovalObtained))

/-- I-14, s. 356. Combined roll must identify each amount. -/
def combinedRollContent (law : Applicability)
    (singleRollForGeneralAndSpecialAssessment : Prop)
    (bothAmountsShown : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (singleRollForGeneralAndSpecialAssessment → bothAmountsShown)

/-- I-14, s. 357. Periods of roll inspection and post-homologation payment in the public notice. -/
def noticeTimeWindows (law : Applicability)
    (inspectionDays paymentDays : Nat)
    (homologationWithinS359Window : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (inspectionDays = 15 ∧ paymentDays = 20 ∧ homologationWithinS359Window)

/-- I-14, s. 358. Resolution can set discount no greater than five percent for timely payment. -/
def earlyPaymentDiscountPermitted (law : Applicability)
    (boardResolution : Prop)
    (paidWithinSection357TwentyDays : Prop)
    (discountBasisPoints : Nat) : Prop :=
  law.verifiedArchivedEdition ∧ (boardResolution ∧ paidWithinSection357TwentyDays ∧ discountBasisPoints ≤ 500)

/-- I-14, s. 359. Homologation and examination window following the 15-day inspection period. -/
def rollHomologationWindow (law : Applicability)
    (daysAfterInspectionPeriod : Nat) : Prop :=
  law.verifiedArchivedEdition ∧ (0 < daysAfterInspectionPeriod ∧ daysAfterInspectionPeriod ≤ 10)

/-- I-14, s. 360. Consider complaints in both forms and hear interested persons present. -/
def rollComplaintHearingDuty (law : Applicability)
    (oralAndWrittenComplaintsConsidered : Prop)
    (interestedPersonsPresentHeard : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (oralAndWrittenComplaintsConsidered ∧ interestedPersonsPresentHeard)

/-- I-14, s. 361. Roll amendments entered or annexed and initialed. -/
def rollAmendmentRecordComplies (law : Applicability)
    (enteredOnRollOrAnnex : Prop)
    (initialedBySecretaryTreasurer : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (enteredOnRollOrAnnex ∧ initialedBySecretaryTreasurer)

/-- I-14, s. 362. Roll force and tax exigibility follow filing and signatures on amendment declaration. -/
def rollTakesEffect (law : Applicability)
    (declarationEnteredOrAnnexed : Prop)
    (chairSigned : Prop)
    (secretaryTreasurerSigned : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (declarationEnteredOrAnnexed ∧ chairSigned ∧ secretaryTreasurerSigned)

/-- I-14, s. 365. Interest after 30 days at six percent unless a valid resolution sets a different rate. -/
def schoolTaxInterestRate (law : Applicability)
    (daysSinceExigibility : Nat)
    (validRateResolutionForYear : Bool)
    (resolvedRateBasisPoints rateBasisPoints : Nat) : Prop :=
  law.verifiedArchivedEdition ∧ (daysSinceExigibility > 30 ∧ rateBasisPoints = (if validRateResolutionForYear then resolvedRateBasisPoints else 600))

/-- I-14, s. 366. Municipal collection at the same time as local taxes triggered by qualifying overlap and request. -/
def municipalCollectionDuty (law : Applicability)
    (schoolBoardRequest : Prop)
    (schoolMunicipalityWhollyOrPartlyWithinLocalMunicipality : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (schoolBoardRequest ∧ schoolMunicipalityWhollyOrPartlyWithinLocalMunicipality)

/-- I-14, s. 367. Exclusive register, no municipal use and deposit on the board’s credit. -/
def collectedTaxSegregation (law : Applicability)
    (exclusiveRegister : Prop)
    (noMunicipalUse : Prop)
    (depositedToSchoolBoardCredit : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (exclusiveRegister ∧ noMunicipalUse ∧ depositedToSchoolBoardCredit)

/-- I-14, s. 368. Demand trigger for unpaid rolls where no §366 collection. -/
def unpaidAssessmentDemandDuty (law : Applicability)
    (noMunicipalCollectionUnder366 : Prop)
    (twentyDayPeriodExpired : Prop)
    (uncollectedRollAmount : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (noMunicipalCollectionUnder366 ∧ twentyDayPeriodExpired ∧ uncollectedRollAmount)

/-- I-14, s. 369. Separate qualified notice methods for resident and nonresident ratepayers. -/
def assessmentNoticeMethod (law : Applicability)
    (ratepayerResident : Bool)
    (residentPersonalOrQualifyingSubstituteOrRegisteredMail : Prop)
    (nonresidentQualifyingRegisteredMail : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (if ratepayerResident then residentPersonalOrQualifyingSubstituteOrRegisteredMail else nonresidentQualifyingRegisteredMail)

/-- I-14, s. 370. Written consent and qualifying receipt support subrogation for nondebtor payment. -/
def thirdPartySchoolTaxSubrogation (law : Applicability)
    (thirdPartyPaidTax : Prop)
    (debtorWrittenConsent : Prop)
    (receiptStatesThirdPartyPaymentForDebtor : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (thirdPartyPaidTax ∧ debtorWrittenConsent ∧ receiptStatesThirdPartyPaymentForDebtor)

/-- I-14, s. 371. Basic timing, ownership, location and exemption gate for movable execution. -/
def movableEnforcementWaitingPeriod (law : Applicability)
    (daysAfterNotice : Nat)
    (liableRollDebtor : Prop)
    (nonexemptDebtorGoodsInMunicipality : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (15 ≤ daysAfterNotice ∧ liableRollDebtor ∧ nonexemptDebtorGoodsInMunicipality)

/-- I-14, s. 372. Execution notice preparation and filing upon certificate of exigibility and amount. -/
def executionNoticeFiling (law : Applicability)
    (preparedByChair : Prop)
    (exigibilityAndAmountCertifiedByChair : Prop)
    (filedWithCompetentCourtClerk : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (preparedByChair ∧ exigibilityAndAmountCertifiedByChair ∧ filedWithCompetentCourtClerk)

/-- I-14, s. 373. Bailiff execution under oath and ordinary civil procedure rules. -/
def bailiffExecutionRequirements (law : Applicability)
    (addressedToBailiff : Prop)
    (officialOathObserved : Prop)
    (civilProcedureExecutionRulesObserved : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (addressedToBailiff ∧ officialOathObserved ∧ civilProcedureExecutionRulesObserved)

/-- I-14, s. 374. Public notice issuer and required sale and debtor information. -/
def movableSaleNoticeComplies (law : Applicability)
    (announcedBySeizingBailiffInOrdinaryManner : Prop)
    (saleDayAndPlaceIncluded : Prop)
    (debtorNameAndOccupationIncluded : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (announcedBySeizingBailiffInOrdinaryManner ∧ saleDayAndPlaceIncluded ∧ debtorNameAndOccupationIncluded)

/-- I-14, s. 375. Access authorization prerequisites in enforcement. -/
def judicialAccessAuthorization (law : Applicability)
    (statutoryAccessObstacle : Prop)
    (orderFromAuthorizedOfficial : Prop)
    (twoWitnessesPresent : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (statutoryAccessObstacle ∧ orderFromAuthorizedOfficial ∧ twoWitnessesPresent)

/-- I-14, s. 376. Standing and civil procedure or claim-affecting grounds. -/
def seizureOppositionAvailable (law : Applicability)
    (debtorOrPropertyOrPledgeHolder : Prop)
    (groundUnderCivilProcedure735 : Prop)
    (annulmentBeforeCompetentCourtOnClaimAffectingGround : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (debtorOrPropertyOrPledgeHolder ∧ (groundUnderCivilProcedure735 ∨ annulmentBeforeCompetentCourtOnClaimAffectingGround))

/-- I-14, s. 377. Affidavit, service and eight-day return to Court of Québec. -/
def seizureOppositionFilingComplies (law : Applicability)
    (truthAndGoodPurposeAffidavit : Prop)
    (servedOnBailiff : Prop)
    (returnedToCourtOfQuebec : Prop)
    (daysAfterService : Nat) : Prop :=
  law.verifiedArchivedEdition ∧ (truthAndGoodPurposeAffidavit ∧ servedOnBailiff ∧ returnedToCourtOfQuebec ∧ daysAfterService ≤ 8)

/-- I-14, s. 378. Stay and eight-day return after service on bailiff. -/
def bailiffReturnAfterOpposition (law : Applicability)
    (oppositionServed : Prop)
    (proceedingsStayed : Prop)
    (returnedToNamedCourtClerk : Prop)
    (daysAfterService : Nat) : Prop :=
  law.verifiedArchivedEdition ∧ (oppositionServed ∧ proceedingsStayed ∧ returnedToNamedCourtClerk ∧ daysAfterService ≤ 8)

/-- I-14, s. 379. Court’s movable-seizure opposition procedure applies. -/
def oppositionProcedureLink (law : Applicability)
    (movablesSeizureAndSaleOpposition : Prop)
    (rulesOfCourtSeizedApply : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (movablesSeizureAndSaleOpposition ∧ rulesOfCourtSeizedApply)

/-- I-14, s. 380. Conditions for sale after dismissal of opposition. -/
def seizureSaleResumption (law : Applicability)
    (oppositionDismissed : Prop)
    (courtOrderedExecution : Prop)
    (noticeAndJudgmentDelivered : Prop)
    (usualSaleNoticeGiven : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (oppositionDismissed ∧ courtOrderedExecution ∧ noticeAndJudgmentDelivered ∧ usualSaleNoticeGiven)

/-- I-14, s. 381. Apply net proceeds to claimed taxes when distribution is unopposed. -/
def unopposedSaleProceedsApplied (law : Applicability)
    (noDistributionOpposition : Prop)
    (bailiffReturnedExecutionAndProceedings : Prop)
    (netProceedsPaidToSecretaryTreasurer : Prop)
    (appliedToClaimedSchoolTaxes : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (noDistributionOpposition ∧ bailiffReturnedExecutionAndProceedings ∧ netProceedsPaidToSecretaryTreasurer ∧ appliedToClaimedSchoolTaxes)

/-- I-14, s. 382. Net deposit and return pending opposition ruling. -/
def opposedSaleProceedsDeposited (law : Applicability)
    (paymentOpposed : Prop)
    (netFundsDepositedWithSecretaryTreasurer : Prop)
    (proceedingsReturnedToNamedCourt : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (paymentOpposed ∧ netFundsDepositedWithSecretaryTreasurer ∧ proceedingsReturnedToNamedCourt)

/-- I-14, s. 383. Surplus paid to the ratepayer whose goods were sold. -/
def surplusOwedToRatepayer (law : Applicability)
    (surplusExists : Prop)
    (recipientIsRatepayerWhoseGoodsWereSold : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (surplusExists ∧ recipientIsRatepayerWhoseGoodsWereSold)

/-- I-14, s. 384. Two yearly November statements for arrears and unsuccessful execution with costs. -/
def novemberStatementsPrepared (law : Applicability)
    (preparedInNovember : Prop)
    (dueAssessmentsStatement : Prop)
    (unsatisfiedExecutionAndCostsStatement : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (preparedInNovember ∧ dueAssessmentsStatement ∧ unsatisfiedExecutionAndCostsStatement)

/-- I-14, s. 385. Board approval and transmission to both clerks before December 20. -/
def arrearsStatementsTransmitted (law : Applicability)
    (boardApproved : Prop)
    (transmittedBeforeDecember20 : Prop)
    (sentToLocalAndRegionalCountyClerks : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (boardApproved ∧ transmittedBeforeDecember20 ∧ sentToLocalAndRegionalCountyClerks)

/-- I-14, s. 386. Optional extension of preceding collection procedure for Cities and Towns Act municipalities. -/
def municipalProcedureExtension (law : Applicability)
    (propertiesInMunicipalityGovernedByCitiesAndTownsAct : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (propertiesInMunicipalityGovernedByCitiesAndTownsAct)

/-- I-14, s. 387. Supplementary assessment statement trigger and prior §385 exception. -/
def taxSaleStatementDuty (law : Applicability)
    (municipalImmovableSaleStatementReceived : Prop)
    (statementNotAlreadySentUnder385 : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (municipalImmovableSaleStatementReceived ∧ statementNotAlreadySentUnder385)

/-- I-14, s. 388. Qualified sale, authorized bidder and maximum bid under the statutory components. -/
def schoolBoardBidCeiling (law : Applicability)
    (authorizedBidder qualifyingSale : Prop)
    (bid taxPrincipalInterestAndCosts priorOrEqualClaims : Nat) : Prop :=
  law.verifiedArchivedEdition ∧ (authorizedBidder ∧ qualifyingSale ∧ bid ≤ taxPrincipalInterestAndCosts + priorOrEqualClaims)

/-- I-14, s. 389. Redemption price components including purchase price and ten-percent interest. -/
def boardPropertyRedemptionComponents (law : Applicability)
    (includesPurchaseAndTenPercentInterest : Prop)
    (includesCoveredPostAwardTaxesOrInstalments : Prop)
    (includesUnpaidPriorTaxAmounts : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (includesPurchaseAndTenPercentInterest ∧ includesCoveredPostAwardTaxesOrInstalments ∧ includesUnpaidPriorTaxAmounts)

/-- I-14, s. 390. Sale after redemption expiry within one year or approved extension. -/
def unredeemedImmovableSaleWindow (law : Applicability)
    (redemptionExpired : Prop)
    (qualifyingSaleByBoardResolution : Prop)
    (withinFollowingYearOrApprovedExtension : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (redemptionExpired ∧ qualifyingSaleByBoardResolution ∧ withinFollowingYearOrApprovedExtension)

/-- I-14, s. 391. Exact proportional allocation for corporate immovable using classified common-territory census counts. -/
def sharedCorporatePropertyApportionment (law : Applicability)
    (portion valuation denominationChildren totalChildren : Nat)
    (coveredImmovableAndQualifiedCensus : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (coveredImmovableAndQualifiedCensus ∧ 0 < totalChildren ∧ denominationChildren ≤ totalChildren ∧ portion * totalChildren = valuation * denominationChildren)

/-- I-14, s. 393. Assessment allocation for income immovables of qualified religious organizations. -/
def religiousIncomePropertyAssessment (law : Applicability)
    (incomeImmovableOfQualifiedReligiousInstitution : Prop)
    (assessedForAffiliatedMajorityOrMinorityOrPerDeclaration : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (incomeImmovableOfQualifiedReligiousInstitution ∧ assessedForAffiliatedMajorityOrMinorityOrPerDeclaration)

/-- I-14, s. 394. Fallback to §391 treatment absent defined affiliation or declaration. -/
def defaultReligiousPropertyAllocation (law : Applicability)
    (religiousBodyUndefined : Prop)
    (declarationNotMade : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (religiousBodyUndefined ∨ declarationNotMade)

/-- I-14, s. 395. Trigger for collection and transfer by ordinary board to dissentient board as directed. -/
def nonresidentDivisionDeclaration (law : Applicability)
    (nonresidentRatepayerOwner : Prop)
    (writtenDeclarationToBothBoards : Prop) : Prop :=
  law.verifiedArchivedEdition ∧ (nonresidentRatepayerOwner ∧ writtenDeclarationToBothBoards)

end QuebecLaw.CreeInuitNaskapiEducation.Provisions401To450
