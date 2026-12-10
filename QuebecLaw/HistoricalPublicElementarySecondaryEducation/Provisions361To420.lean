/-! Partial models for E-8.1 archive positions 361–420. -/

namespace QuebecLaw.HistoricalPublicElementarySecondaryEducation.Provisions361To420

/-- Verify the historical edition separately from the repeal date and any saving. -/
def historicalApplicability (verifiedVersion : Prop) (eventDate : Nat)
    (verifiedSaving : Prop) : Prop :=
  verifiedVersion ∧ (eventDate < 19890701 ∨ verifiedSaving)


/-- Section 361. Signed statement of collection roll amendments. -/
def rollAmendmentStatementCompliant (applies : Prop) (statementOnOrAttachedToRoll indicatesAmendments signedByChairAndDirectorGeneral : Prop) : Prop :=
  applies ∧ (statementOnOrAttachedToRoll ∧ indicatesAmendments ∧ signedByChairAndDirectorGeneral)

/-- Section 362. Homologation brings collection roll into force. -/
def collectionRollInForce (applies : Prop) (homologatedByCouncilOfCommissioners : Prop) : Prop :=
  applies ∧ (homologatedByCouncilOfCommissioners)

/-- Section 363. Direct collection notice to all owners within 20 days. -/
def schoolTaxDemandTimely (applies : Prop) (collectionNotEntrustedToMunicipality mailedAllListedOwners : Prop) (daysAfterHomologation : Nat) : Prop :=
  applies ∧ (collectionNotEntrustedToMunicipality ∧ mailedAllListedOwners ∧ daysAfterHomologation ≤ 20)

/-- Section 364. School taxes payable from day 31. -/
def schoolTaxDue (applies : Prop) (taxAccountSent : Prop) (daysAfterSending : Nat) : Prop :=
  applies ∧ (taxAccountSent ∧ 31 ≤ daysAfterSending)

/-- Section 365. School tax demanded in a single payment. -/
def schoolTaxPaymentCount : Nat :=
  1

/-- Section 366. Interest at rate fixed upon levy. -/
def taxInterestRateAuthority (applies : Prop) (rateFixedWhenBoardLeviesTax : Prop) : Prop :=
  applies ∧ (rateFixedWhenBoardLeviesTax)

/-- Section 367. School board cannot remit tax or interest. -/
def taxRemissionProhibited (applies : Prop) (schoolBoard remissionOfTaxOrInterest : Prop) : Prop :=
  applies ∧ (schoolBoard ∧ remissionOfTaxOrInterest)

/-- Section 368. Three-year prescription from payability. -/
def schoolTaxRecoveryPrescriptionReached (applies : Prop) (actionAgainstOwnerForSchoolTaxes : Prop) (yearsFromPayability : Nat) : Prop :=
  applies ∧ (actionAgainstOwnerForSchoolTaxes ∧ 3 ≤ yearsFromPayability)

/-- Section 369. Municipality collects upon request. -/
def municipalSchoolTaxCollectionRequired (applies : Prop) (municipalityOverlapsAndHasBillingJurisdiction boardRequests : Prop) : Prop :=
  applies ∧ (municipalityOverlapsAndHasBillingJurisdiction ∧ boardRequests)

/-- Section 370. Collection costs deductible under agreement or default regulation. -/
def municipalCollectionCostsDeductible (applies : Prop) (collectionExpense permittedByAgreement orRegulationAbsentAgreement : Prop) : Prop :=
  applies ∧ (collectionExpense ∧ (permittedByAgreement ∨ orRegulationAbsentAgreement))

/-- Section 371. Remit school tax as collected. -/
def municipalityRemitsAsCollected (applies : Prop) (municipalityCollectedSchoolTax : Prop) : Prop :=
  applies ∧ (municipalityCollectedSchoolTax)

/-- Section 372. Reciprocal extra amount and reimbursement routes. -/
def additionalAmountRemittanceRequired (applies : Prop) (municipalityOwesAdditionalAmountUnderF21 orBoardOwesReimbursedAmountUnderF21 : Prop) : Prop :=
  applies ∧ (municipalityOwesAdditionalAmountUnderF21 ∨ orBoardOwesReimbursedAmountUnderF21)

/-- Section 373. Fifteen-day remittance including proportional partial payment. -/
def paymentInLieuRemittanceTimely (applies : Prop) (qualifyingContributionOrSubsidy remittedApplicableShare : Prop) (daysAfterReceipt : Nat) : Prop :=
  applies ∧ (qualifyingContributionOrSubsidy ∧ remittedApplicableShare ∧ daysAfterReceipt ≤ 15)

/-- Section 374. Written request triggers information duty. -/
def municipalClerkMustProvideSchoolTaxInformation (applies : Prop) (writtenBoardRequest taxOrReplacementPaymentInformation : Prop) : Prop :=
  applies ∧ (writtenBoardRequest ∧ taxOrReplacementPaymentInformation)

/-- Section 375. Former C-25 applies subject to statutory exceptions. -/
def formerCivilProcedureSeizureRulesApply (applies : Prop) (movableSeizure noSubdivisionException : Prop) : Prop :=
  applies ∧ (movableSeizure ∧ noSubdivisionException)

/-- Section 376. Abstract seizure and sale authority and nonexemption and location prerequisites. -/
def schoolTaxMovableExecutionAuthorized (applies : Prop) (directorGeneral ownerTaxesDue nonexemptMovableInBoardTerritory : Prop) : Prop :=
  applies ∧ (directorGeneral ∧ ownerTaxesDue ∧ nonexemptMovableInBoardTerritory)

/-- Section 377. Writ signed by school board chair. -/
def executionWritSignatureCompliant (applies : Prop) (movableExecution writSignedByBoardChair : Prop) : Prop :=
  applies ∧ (movableExecution ∧ writSignedByBoardChair)

/-- Section 378. Writ executed by bailiff under Court of Québec movable execution rules. -/
def bailiffRemitWithinWrit (applies : Prop) (writAddressedToBailiff formerCivilExecutionRulesApply : Prop) : Prop :=
  applies ∧ (writAddressedToBailiff ∧ formerCivilExecutionRulesApply)

/-- Section 379. Bailiff announces sale day and place by required public notice. -/
def movableSaleNoticeCompliant (applies : Prop) (bailiffPublicNotice specifiesDayAndPlace compliesWithFormerCode : Prop) : Prop :=
  applies ∧ (bailiffPublicNotice ∧ specifiesDayAndPlace ∧ compliesWithFormerCode)

/-- Section 380. Notice states name and occupation of affected person. -/
def movableSaleNoticeContainsOwnerDetails (applies : Prop) (statesName statesOccupation : Prop) : Prop :=
  applies ∧ (statesName ∧ statesOccupation)

/-- Section 381. Different historical grounds for debtor versus property or pledge holder. -/
def movableExecutionOppositionGround (applies : Prop) (debtor groundUnder596 propertyOrPledgeHolder groundUnder597Or604 : Prop) : Prop :=
  applies ∧ ((debtor ∧ groundUnder596) ∨ (propertyOrPledgeHolder ∧ groundUnder597Or604))

/-- Section 382. Affidavit, service and eight-day Court of Québec return. -/
def oppositionFilingProcedurallyCompliant (applies : Prop) (qualifyingAffidavit servedOnExecutingBailiff returnedToCourtOffice : Prop) (daysAfterService : Nat) : Prop :=
  applies ∧ (qualifyingAffidavit ∧ servedOnExecutingBailiff ∧ returnedToCourtOffice ∧ daysAfterService ≤ 8)

/-- Section 383. Stay upon service, with eight-day bailiff return to clerk. -/
def oppositionTriggersStayAndReturn (applies : Prop) (oppositionServed stayed returnedProceedingsToClerk : Prop) (daysAfterService : Nat) : Prop :=
  applies ∧ (oppositionServed ∧ stayed ∧ returnedProceedingsToClerk ∧ daysAfterService ≤ 8)

/-- Section 384. Opposition subject to applicable court's procedure. -/
def oppositionProceedingUsesCourtRules (applies : Prop) (oppositionToMovableSeizureAndSale broughtBeforeCourt : Prop) : Prop :=
  applies ∧ (oppositionToMovableSeizureAndSale ∧ broughtBeforeCourt)

/-- Section 385. Resumption after dismissal, order, delivery and notice. -/
def saleResumptionConditionsMet (applies : Prop) (oppositionDismissed courtOrderedProceeding deliveredWritAndJudgment properSaleNotice : Prop) : Prop :=
  applies ∧ (oppositionDismissed ∧ courtOrderedProceeding ∧ deliveredWritAndJudgment ∧ properSaleNotice)

/-- Section 386. Unopposed proceeds after costs apply to specified taxes. -/
def unopposedProceedsAppliedToTax (applies : Prop) (distributionUnopposed netProceedsRemittedToDirector appliedToTaxesInWrit : Prop) : Prop :=
  applies ∧ (distributionUnopposed ∧ netProceedsRemittedToDirector ∧ appliedToTaxesInWrit)

/-- Section 387. Opposed proceeds held as deposit and paid under court order. -/
def opposedProceedsHeldForCourtDistribution (applies : Prop) (distributionOpposed netProceedsDepositedWithDirector courtOrdersDistribution : Prop) : Prop :=
  applies ∧ (distributionOpposed ∧ netProceedsDepositedWithDirector ∧ courtOrdersDistribution)

/-- Section 388. Director general pays remainder to owner. -/
def remainingSurplusPaidToOwner (applies : Prop) (surplusRemains ownerWhosePropertySold : Prop) : Prop :=
  applies ∧ (surplusRemains ∧ ownerWhosePropertySold)

/-- Section 389. Preparation before November with owner and taxable immovable contents. -/
def unpaidImmovableTaxStatementTimely (applies : Prop) (beforeNovember statementPrepared prescribedOwnerAndPropertyDetails : Prop) : Prop :=
  applies ∧ (beforeNovember ∧ statementPrepared ∧ prescribedOwnerAndPropertyDetails)

/-- Section 390. Approval and forwarding for Municipal Code branch. -/
def municipalCodeStatementSubmissionCompliant (applies : Prop) (approvedByCommissionerCouncil sentBeforeNovember toCompetentLocalMunicipalSecretaryTreasurer : Prop) : Prop :=
  applies ∧ (approvedByCommissionerCouncil ∧ sentBeforeNovember ∧ toCompetentLocalMunicipalSecretaryTreasurer)

/-- Section 391. Fallback statement to regional county municipality before December 31. -/
def regionalTaxStatementTransmissionRequired (applies : Prop) (saleStatementReceived notPreviouslyTransmittedUnder390 : Prop) : Prop :=
  applies ∧ (saleStatementReceived ∧ notPreviouslyTransmittedUnder390)

/-- Section 392. Sale bidding authority and maximum amount. -/
def schoolBoardBidWithinCap (applies : Prop) (authorizedParty qualifyingSale : Prop) (bid schoolTaxPrincipalInterestAndCosts higherOrEqualRankClaims : Nat) : Prop :=
  applies ∧ (authorizedParty ∧ qualifyingSale ∧ bid ≤ schoolTaxPrincipalInterestAndCosts + higherOrEqualRankClaims)

/-- Section 393. Roll registration in board name. -/
def boardPurchasedPropertyRollEntryRequired (applies : Prop) (boardPurchasedAtAuction : Prop) : Prop :=
  applies ∧ (boardPurchasedAtAuction)

/-- Section 394. Mandatory resale by auction or private sale at board option. -/
def unredeemedPropertyMustBeSold (applies : Prop) (boardAcquiredAtAuction notRedeemed : Prop) : Prop :=
  applies ∧ (boardAcquiredAtAuction ∧ notRedeemed)

/-- Section 395. Adapted historical referendum procedure. -/
def schoolTaxReferendumProcedureApplies (applies : Prop) (educationalLevyNeedsElectorApproval : Prop) : Prop :=
  applies ∧ (educationalLevyNeedsElectorApproval)

/-- Section 396. Council fixes and publicly announces referendum date. -/
def referendumDateAndPublicNoticeMet (applies : Prop) (councilFixesDate publicNoticeGiven : Prop) : Prop :=
  applies ∧ (councilFixesDate ∧ publicNoticeGiven)

/-- Section 397. Elector list deposited at least 60 days before referendum. -/
def referendumListDepositedTimely (applies : Prop) (deposited : Prop) (daysBeforeReferendum : Nat) : Prop :=
  applies ∧ (deposited ∧ 60 ≤ daysBeforeReferendum)

/-- Section 398. Core referendum question. -/
def taxBallotIncludesCoreQuestion (applies : Prop) (statesRatePerHundred includesBoardAndStandardizedAssessment : Prop) : Prop :=
  applies ∧ (statesRatePerHundred ∧ includesBoardAndStandardizedAssessment)

/-- Section 399. Written request for YES and NO agents at each station. -/
def pollAgentAppointmentRequired (applies : Prop) (requestedInWriting : Prop) : Prop :=
  applies ∧ (requestedInWriting)

/-- Section 400. NO majority disapproves levy and returning officer breaks tie. -/
def taxLevyDisapproved (applies : Prop) (noMajority : Prop) : Prop :=
  applies ∧ (noMajority)

/-- Section 400. NO majority disapproves levy and returning officer breaks tie. -/
def returningOfficerCastingVote (applies : Prop) (tie : Prop) : Prop :=
  applies ∧ (tie)

/-- Section 401. Signed declaration and next-meeting tabling. -/
def referendumResultCertificationCompliant (applies : Prop) (signedCertification containsApprovalOrDisapprovalAndParticulars returnsTabledAtNextCouncilMeeting : Prop) : Prop :=
  applies ∧ (signedCertification ∧ containsApprovalOrDisapprovalAndParticulars ∧ returnsTabledAtNextCouncilMeeting)

/-- Section 402. Higher limit applies current school year and next two. -/
def increasedLevyLimitApplies (applies : Prop) (approved rateExceedsOldLimit : Prop) (schoolYearsSinceVote : Nat) : Prop :=
  applies ∧ (approved ∧ rateExceedsOldLimit ∧ schoolYearsSinceVote ≤ 2)

/-- Section 403. Court may order new vote, date and list if needed. -/
def newReferendumOrderAvailable (applies : Prop) (contestation courtAnnulledReferendum : Prop) : Prop :=
  applies ∧ (contestation ∧ courtAnnulledReferendum)

/-- Section 404. Continues Council and territorial jurisdiction. -/
def montrealCouncilJurisdiction (applies : Prop) (boardEntirelyOrPartlyOnIsland : Prop) : Prop :=
  applies ∧ (boardEntirelyOrPartlyOnIsland)

/-- Section 405. Legal personality with powers necessary for statutory functions. -/
def montrealCouncilPublicLegalPerson (applies : Prop) (councilContinuedUnder404 : Prop) : Prop :=
  applies ∧ (councilContinuedUnder404)

/-- Section 406. Relocation in island and effective on Gazette publication. -/
def councilSeatRelocationEffective (applies : Prop) (relocationWithinMontrealIsland publishedInGazette : Prop) : Prop :=
  applies ∧ (relocationWithinMontrealIsland ∧ publishedInGazette)

/-- Section 407. Five and three representative groups and one for each other board. -/
def councilDesignationsMeetSelectedCounts (applies : Prop) (specifiedFrenchBoardDesignatesFromMembers otherIslandBoardsEachDesignateMember governmentAppointmentsMeetConditions : Prop) (frenchBoardMembers governmentAppointees : Nat) : Prop :=
  applies ∧ (specifiedFrenchBoardDesignatesFromMembers ∧ otherIslandBoardsEachDesignateMember ∧ governmentAppointmentsMeetConditions ∧ frenchBoardMembers = 5 ∧ governmentAppointees = 3)

/-- Section 407.1. Voting limited to specified jurisdiction. -/
def confessionalRepresentativeMayVote (applies : Prop) (designatedByIslandConfessionalBoard councilHasConfessionalJurisdictionOnMatter : Prop) : Prop :=
  applies ∧ (designatedByIslandConfessionalBoard ∧ councilHasConfessionalJurisdictionOnMatter)

/-- Section 408. Holdover pending replacement. -/
def councilRepresentativeHoldsOver (applies : Prop) (councilMember replaced : Prop) : Prop :=
  applies ∧ (councilMember ∧ ¬ replaced)

/-- Section 409. Officer, employee and contractor exclusions. -/
def councilMemberOrSubstituteDisqualified (applies : Prop) (officerOrEmployee prohibitedCouncilOrIslandSchoolBoardContract : Prop) : Prop :=
  applies ∧ (officerOrEmployee ∨ prohibitedCouncilOrIslandSchoolBoardContract)

/-- Section 410. Aggregate remuneration ceiling. -/
def councilRemunerationWithinAggregateCap (applies : Prop) (aggregateDollars members : Nat) : Prop :=
  applies ∧ (aggregateDollars ≤ 5000 * members)

/-- Section 411. Optional executive chaired by council chair and at least two other members. -/
def executiveCompositionMeetsSelectedConditions (applies : Prop) (councilChairChairsCommittee : Prop) (otherMembers : Nat) : Prop :=
  applies ∧ (councilChairChairsCommittee ∧ 2 ≤ otherMembers)

/-- Section 412. Written delegation to executive committee. -/
def executivePerformsDelegatedDuties (applies : Prop) (councilDelegationInWriting : Prop) : Prop :=
  applies ∧ (councilDelegationInWriting)

/-- Section 413. Adapted §§220, 221, 226, 227, 229 and 230 apply. -/
def executiveAdaptedProceduralRulesApply (applies : Prop) (listedSection appliesToExecutiveCommittee : Prop) : Prop :=
  applies ∧ (listedSection ∧ appliesToExecutiveCommittee)

/-- Section 414. Optional advisory management committee structure. -/
def managementCommitteeMayBeEstablished (applies : Prop) (islandBoardDirectorsGeneral underCouncilDirectorGeneral advisoryRole : Prop) : Prop :=
  applies ∧ (islandBoardDirectorsGeneral ∧ underCouncilDirectorGeneral ∧ advisoryRole)

/-- Section 415. Committees establish internal management by-laws. -/
def committeeSetsInternalBylaws (applies : Prop) (councilCommittee : Prop) : Prop :=
  applies ∧ (councilCommittee)

/-- Section 416. Appointments for operations. -/
def councilStaffingDutyMet (applies : Prop) (appointsDirectorGeneral appointsNeededStaff : Prop) : Prop :=
  applies ∧ (appointsDirectorGeneral ∧ appointsNeededStaff)

/-- Section 417. Written delegation to director general or executive personnel. -/
def councilExecutiveDelegationPermitted (applies : Prop) (writtenDelegation specifiedFunctions directorGeneralOrExecutiveStaff : Prop) : Prop :=
  applies ∧ (writtenDelegation ∧ specifiedFunctions ∧ directorGeneralOrExecutiveStaff)

/-- Section 418. Operational management, implementation and assigned functions. -/
def directorDayToDayMandateMet (applies : Prop) (administrationAndResourceManagement implementsCouncilAndExecutiveDecisions performsAssignedDuties : Prop) : Prop :=
  applies ∧ (administrationAndResourceManagement ∧ implementsCouncilAndExecutiveDecisions ∧ performsAssignedDuties)

/-- Section 419. Council designates executive staff member during director general absence. -/
def actingDirectorDesignationRequired (applies : Prop) (directorGeneralAbsent : Prop) : Prop :=
  applies ∧ (directorGeneralAbsent)

end QuebecLaw.HistoricalPublicElementarySecondaryEducation.Provisions361To420
