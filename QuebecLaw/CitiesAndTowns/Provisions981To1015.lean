namespace QuebecLaw.CitiesAndTowns.Provisions981To1015

/-- C-19, s. 500.11. Personal exclusions and effective Québec prohibition. -/
def chargeMunicipalDuesWithinAuthority (duesUnder500_6 personExcludedUnder500_2 conflictingCollectionProhibited : Prop) : Prop := duesUnder500_6 ∧ ¬ personExcludedUnder500_2 ∧ ¬ conflictingCollectionProhibited

/-- C-19, s. 501. Special roll preparation trigger. -/
def specialCollectionRollRequired (specialTaxImposedAfterGeneralRoll councilOrders : Prop) : Prop := specialTaxImposedAfterGeneralRoll ∨ councilOrders

/-- C-19, s. 503. Earliest completion rule. -/
def collectionRollMayBeCompleted (onOrAfterJanuaryFirst budgetAdopted : Prop) : Prop := onOrAfterJanuaryFirst ∧ budgetAdopted

/-- C-19, s. 504. Tax demand mailed within 60 days after notice. -/
def treasurerDemandMailedTimely (daysFollowingRollDepositNotice : Nat) : Prop := daysFollowingRollDepositNotice ≤ 60

/-- C-19, s. 505. Tax enforcement prerequisites. -/
def movableTaxExecutionGate (taxUnpaidAfterApplicablePeriod seizableMovable belongsToDebtor inMunicipalTerritory : Prop) : Prop := taxUnpaidAfterApplicablePeriod ∧ seizableMovable ∧ belongsToDebtor ∧ inMunicipalTerritory

/-- C-19, s. 506. Institutional roles for tax execution notice. -/
def movableExecutionNoticeGate (preparedByMayor filedByProperCourtClerk directedToBailiff : Prop) : Prop := preparedByMayor ∧ filedByProperCourtClerk ∧ directedToBailiff

/-- C-19, s. 507. Legal authorization and witness requirement for entry in tax execution. -/
def seizingOfficerRequiresOrderForOpening (debtorAbsentOrCannotObtainAccess orderByAuthorizedOfficial witnessesPresent : Prop) : Prop := debtorAbsentOrCannotObtainAccess ∧ orderByAuthorizedOfficial ∧ witnessesPresent

/-- C-19, s. 508. Movable-sale suspension by qualifying opposition and signed order. -/
def movableTaxSaleSuspensionGate (oppositionInCompetentCourt permittedByCivilProcedure signedSuspensionOrder : Prop) : Prop := oppositionInCompetentCourt ∧ permittedByCivilProcedure ∧ signedSuspensionOrder

/-- C-19, s. 509. Municipal tax collection action. -/
def municipalTaxActionAuthorized (inNameOfMunicipality competentQuebecOrMunicipalCourt : Prop) : Prop := inNameOfMunicipality ∧ competentQuebecOrMunicipalCourt

/-- C-19, s. 510. Strict appeal threshold excluding interest. -/
def municipalTaxFinalAppealThreshold (finalSection509Decision : Prop) (principalDollars : Nat) : Prop := finalSection509Decision ∧ 7000 < principalDollars

/-- C-19, s. 510.1. Municipal instalment agreement under modified execution rules. -/
def municipalityMayAgreeToTaxJudgmentInstallments (qualifyingJudgment partiesAgreeToInstallments : Prop) : Prop := qualifyingJudgment ∧ partiesAgreeToInstallments

/-- C-19, s. 511. Treasurer statement after six months. -/
def treasurerMustListTaxDelinquentLand (sixMonthsElapsedAfterDepositNotice taxUnpaidInWholeOrPart : Prop) : Prop := sixMonthsElapsedAfterDepositNotice ∧ taxUnpaidInWholeOrPart

/-- C-19, s. 512. Council authority after examining statement. -/
def councilMayOrderTaxAuction (reviewedTreasurerStatement listedImmovable : Prop) : Prop := reviewedTreasurerStatement ∧ listedImmovable

/-- C-19, s. 512.1. Substitution when highest bidder defaults, subject to prescribed terms. -/
def secondBidderMayBeSubstituted (councilPrescribedSubstitution highestBidderMissedPaymentDeadline prescribedTerms : Prop) : Prop := councilPrescribedSubstitution ∧ highestBidderMissedPaymentDeadline ∧ prescribedTerms

/-- C-19, s. 513. Public notice within 30 days. -/
def taxAuctionNoticeTimely (afterCouncilOrderDays : Nat) : Prop := afterCouncilOrderDays ≤ 30

/-- C-19, s. 514. Newspaper repetition and waiting period. -/
def taxAuctionPublicationGate (publishedTwiceInNewspaperCirculatedInTerritory : Prop) (daysAfterSecondPublication : Nat) : Prop := publishedTwiceInNewspaperCirculatedInTerritory ∧ 15 ≤ daysAfterSecondPublication

/-- C-19, s. 515. Registered-mail duty for listed owner with known Québec domicile. -/
def taxAuctionRegisteredMailNoticeRequired (personListedInCurrentValuationRoll propertyToBeSold knownQuebecDomicile : Prop) : Prop := personListedInCurrentValuationRoll ∧ propertyToBeSold ∧ knownQuebecDomicile

/-- C-19, s. 516. Rescheduled newspaper notice under art. 748. -/
def civilProcedureNoticeSufficesForRescheduledTaxSale (proceedingStoppedSale decidedOnlyAfterScheduledDay noticeConformsToCivilProcedure748 : Prop) : Prop := proceedingStoppedSale ∧ decidedOnlyAfterScheduledDay ∧ noticeConformsToCivilProcedure748

/-- C-19, s. 517. Scheduled auction sale to highest bidder after announced amounts. -/
def taxAuctionHighestBidderSaleGate (scheduledTime propertyDescribedInNotice taxesStillDue amountAndProportionalCostsAnnounced : Prop) : Prop := scheduledTime ∧ propertyDescribedInNotice ∧ taxesStillDue ∧ amountAndProportionalCostsAnnounced

/-- C-19, s. 518. Suspension through opposition in competent district court. -/
def immovableTaxSaleSuspensionGate (oppositionFiled competentCourtByValuation : Prop) : Prop := oppositionFiled ∧ competentCourtByValuation

/-- C-19, s. 519. Immediate payment in default of authorized period. -/
def immediateTaxSalePaymentRequired (councilPrescribedPaymentPeriod : Prop) : Prop := ¬ councilPrescribedPaymentPeriod

/-- C-19, s. 520. On payment clerk must sign a duplicate certificate and deliver a duplicate. -/
def taxAuctionCertificateDuty (purchaseMoneyPaid : Prop) : Prop := purchaseMoneyPaid

/-- C-19, s. 521. Possession after adjudication subject to redemption and restrictions on removing timber or buildings. -/
def taxSalePurchaserMayTakePossession (immovableAdjudgedToPurchaser : Prop) : Prop := immovableAdjudgedToPurchaser

/-- C-19, s. 522. Ten-day Land Registrar and owner/occupant notifications. -/
def postAdjudicationNoticesTimely (submittedListToLandRegistrar notifiedOwnersOrOccupants : Prop) (daysFollowingAdjudication : Nat) : Prop := submittedListToLandRegistrar ∧ notifiedOwnersOrOccupants ∧ daysFollowingAdjudication ≤ 10

/-- C-19, s. 523. Deposit of proceeds for legal distribution. -/
def taxAuctionProceedsDepositCompliant (depositedWithDistrictSuperiorCourtClerk : Prop) : Prop := depositedWithDistrictSuperiorCourtClerk

/-- C-19, s. 524. Absolute ownership after one year without redemption. -/
def purchaserBecomesAbsoluteOwner (oneYearFromAdjudicationExpired redeemedWithinYear : Prop) : Prop := oneYearFromAdjudicationExpired ∧ ¬ redeemedWithinYear

/-- C-19, s. 525. Ordinary deed entitlement at end of year. -/
def taxSaleDeedEntitlementAfterYear (yearExpired purchaseCertificateShown interveningMunicipalAndSchoolTaxesPaid : Prop) : Prop := yearExpired ∧ purchaseCertificateShown ∧ interveningMunicipalAndSchoolTaxesPaid

/-- C-19, s. 526. Municipal name, authorized signatory and notarial deed. -/
def taxSaleDeedFormCompliant (inMunicipalityName executedByMayorOrClerk notarized : Prop) : Prop := inMunicipalityName ∧ executedByMayorOrClerk ∧ notarized

/-- C-19, s. 527. Transmission of purchaser rights. -/
def taxPurchaserRightsPassToSuccessor (purchaserAcquiredRight heirOrSuccessor : Prop) : Prop := purchaserAcquiredRight ∧ heirOrSuccessor

/-- C-19, s. 528. Conveyance effect of statutory sale. -/
def taxSaleConveysOwnership (saleUnderApplicableProvisions : Prop) : Prop := saleUnderApplicableProvisions

/-- C-19, s. 529. General purging rule subject to statutory exceptions. -/
def taxSaleGeneralHypothecPurge (qualifyingSale statutoryExceptionApplies : Prop) : Prop := qualifyingSale ∧ ¬ statutoryExceptionApplies

/-- C-19, s. 530. Twelve-month period for cancellation and invoking illegality. -/
def taxSaleIllegalityClaimPrescribed (twelveMonthsElapsedSinceAdjudication : Prop) : Prop := twelveMonthsElapsedSinceAdjudication

/-- C-19, s. 531. Eligibility and one-year window. -/
def taxSaleRedemptionTimely (ownerOrLegalRepresentative withinYearAfterAdjudication : Prop) : Prop := ownerOrLegalRepresentative ∧ withinYearAfterAdjudication

/-- C-19, s. 532. Restoration through registration subject to remaining prior and hypothecary claims. -/
def redeemingOwnerOwnershipRestored (authenticCopyOfNotarialRedemptionDeedRegistered : Prop) : Prop := authenticCopyOfNotarialRedemptionDeedRegistered

end QuebecLaw.CitiesAndTowns.Provisions981To1015
