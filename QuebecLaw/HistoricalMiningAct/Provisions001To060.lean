namespace QuebecLaw.HistoricalMiningAct.Provisions001To060

/-- Chapter replacement took effect October 24, 1988. A post-replacement case
    must independently establish a saving rule and applicability of the archived version. -/
def historicalApplicability (verifiedApplicableVersion verifiedSaving : Prop)
    (dateYYYYMMDD : Nat) : Prop :=
  verifiedApplicableVersion ∧ (dateYYYYMMDD < 19881024 ∨ verifiedSaving)

/-- Section 1. Default mineral-substance definition, including fossilized organic matter. -/
def mineralSubstanceDefinition (historical naturalMineralSubstance fossilizedOrganicMatter : Prop) :
    Prop :=
  historical ∧ (naturalMineralSubstance ∨ fossilizedOrganicMatter)

/-- Section 2. Mineral rights are separate property from the surface. -/
def mineralRightSeparate (historical mineralRight : Prop) : Prop :=
  historical ∧ (mineralRight)

/-- Section 3. Listed mining titles confer immovable real rights. -/
def titleConfersImmovableRealRight (historical titleInStatutoryList : Prop) : Prop :=
  historical ∧ (titleInStatutoryList)

/-- Section 4. Benefits arise subject to Act compliance irrespective of nationality. -/
def benefitsAvailable (historical compliesWithAct : Prop) : Prop :=
  historical ∧ (compliesWithAct)

/-- Section 5. Non-gold/silver substance exception for pre-1880 township concessions. -/
def historicalTownshipMineralsBelongToSurfaceOwner (historical crownSubstance
    preJuly24_1880TownshipConcession goldOrSilver surfaceOwnerRetainedPreemption : Prop) : Prop :=
  historical ∧ (crownSubstance ∧ preJuly24_1880TownshipConcession ∧ ¬ goldOrSilver ∧
    surfaceOwnerRetainedPreemption)

/-- Section 6. Historic location-ticket exception and proof conditions. -/
def locationTicketGoldSilverOnlyReserved (historical qualifyingAgriculturalLocationTicket
    patentNotIssuedByCutoff proofBefore1921OfFulfilmentAtCutoff : Prop) : Prop :=
  historical ∧ (qualifyingAgriculturalLocationTicket ∧ patentNotIssuedByCutoff ∧
    proofBefore1921OfFulfilmentAtCutoff)

/-- Section 7. Post-cutoff Crown reserve without express title mention. -/
def crownReservationArisesByLaw (historical fromJuly24_1880 qualifyingCrownGrantOrSale
    miningConcession : Prop) : Prop :=
  historical ∧ (fromJuly24_1880 ∧ qualifyingCrownGrantOrSale ∧ ¬ miningConcession)

/-- Section 8. Historic 1921 reservation and proof exception. -/
def unpatentedLandMineralsReserved (historical fromJanuary1_1921 unpatentedAtJuly24_1880
    timelySatisfactoryFulfilmentProof : Prop) : Prop :=
  historical ∧ (fromJanuary1_1921 ∧ unpatentedAtJuly24_1880 ∧ ¬ timelySatisfactoryFulfilmentProof)

/-- Section 9. Surface grantee entitlement to minerals excluded by grant-era mining law. -/
def excludedMineralsBelongToSurfaceGrantee (historical excludedByMiningLawInForceAtGrant : Prop) :
    Prop :=
  historical ∧ (excludedByMiningLawInForceAtGrant)

/-- Section 10. Non-tilth reservation on post-cutoff State dispositions outside mining title routes. -/
def post1966ReservationApplies (historical stateLandGrantedAfterJanuary1_1966
    miningConcessionOrLease tilth : Prop) : Prop :=
  historical ∧ (stateLandGrantedAfterJanuary1_1966 ∧ ¬ miningConcessionOrLease ∧ ¬ tilth)

/-- Section 11. Domestic displacement and use of qualifying building materials. -/
def surfaceOwnerDomesticUseAllowed (historical surfaceOwner principallyBuildingMaterial
    ownDomesticNeeds : Prop) : Prop :=
  historical ∧ (surfaceOwner ∧ principallyBuildingMaterial ∧ ownDomesticNeeds)

/-- Section 12. Issuance by authorised officer for adult applicant. -/
def prospectorLicenceMayIssue (historical ministerOrDesignatedOfficer atLeast18 : Prop) : Prop :=
  historical ∧ (ministerOrDesignatedOfficer ∧ atLeast18)

/-- Section 13. Issue date and statutory term constant. -/
def prospectorLicenceContentsComply (historical datedOnIssuance : Prop) : Prop :=
  historical ∧ (datedOnIssuance)

/-- Section 14. Advance nonrefundable fee and statutory amount. -/
def prospectorLicenceFeeComplies (historical paidBeforeIssue noRefund applicableHistoricalAmount :
    Prop) : Prop :=
  historical ∧ (paidBeforeIssue ∧ noRefund ∧ applicableHistoricalAmount)

/-- Section 15. Prescribed form, applicant details, place, date and signature. -/
def prospectorLicenceFormComplies (historical prescribedForm nameAndAddress placeAndDate
    officerSignature : Prop) : Prop :=
  historical ∧ (prescribedForm ∧ nameAndAddress ∧ placeAndDate ∧ officerSignature)

/-- Section 16. Licence cannot be transferred. -/
def prospectorLicenceTransferProhibited (historical coveredProspectorLicenceTransfer : Prop) : Prop
    :=
  historical ∧ (coveredProspectorLicenceTransfer)

/-- Section 17. Present licence on officer request. -/
def prospectorLicenceMustBeShown (historical licenceHolder departmentOfficerRequests : Prop) : Prop
    :=
  historical ∧ (licenceHolder ∧ departmentOfficerRequests)

/-- Section 18. Duplicate after loss/destruction with fee and markings. -/
def duplicateProspectorLicenceMayIssue (historical originalLostOrDestroyed prescribedFeePaid
    sameDateAndNumber markedDuplicate : Prop) : Prop :=
  historical ∧ (originalLostOrDestroyed ∧ prescribedFeePaid ∧ sameDateAndNumber ∧ markedDuplicate)

/-- Section 19. Discretionary refusal for known mining-law violation in Québec or elsewhere. -/
def ministerMayRefuseProspectorLicence (historical knownGuiltyOfMiningLawViolation : Prop) : Prop :=
  historical ∧ (knownGuiltyOfMiningLawViolation)

/-- Section 20. Licence does not authorize staking for another regardless of their permit. -/
def stakingForAnotherNotAuthorized (historical prospectorLicenceUsedForAnother : Prop) : Prop :=
  historical ∧ (prospectorLicenceUsedForAnother)

/-- Section 21. Cancellation routes for holder and staker. -/
def licenceMayBeCancelledForStakingForAnother (historical designatedJudge
    claimStakedByAnotherInHolderName stakerProceedingAfterInquiry : Prop) : Prop :=
  historical ∧ (designatedJudge ∧ (claimStakedByAnotherInHolderName ∨ stakerProceedingAfterInquiry))

/-- Section 22. Cancellation for fraudulent claim registration or attempt. -/
def fraudulentRegistrationLicenceCancellationAvailable (historical designatedJudge
    obtainedOrAttemptedRegistration fraudOrFalseRepresentation : Prop) : Prop :=
  historical ∧ (designatedJudge ∧ obtainedOrAttemptedRegistration ∧ fraudOrFalseRepresentation)

/-- Section 23. Area caps differ by survey status. -/
def stakingAreaWithinCap (historical holdingProspectorLicence areaWithinSurveyedOrUnsurveyedCap :
    Prop) : Prop :=
  historical ∧ (holdingProspectorLicence ∧ areaWithinSurveyedOrUnsurveyedCap)

/-- Section 24. Five free coupons upon request and statutory terms. -/
def assayCouponEntitlement (historical holdsQualifyingLicence requestedOnIssueOrRenewal : Prop) :
    Prop :=
  historical ∧ (holdsQualifyingLicence ∧ requestedOnIssueOrRenewal)

/-- Section 26. Licensed prospecting with title/withdrawal exclusions. -/
def prospectorMayProspect (historical prospectorLicence publicLandOrCrownReservedPrivateMinerals
    existingTitleOrWithdrawal : Prop) : Prop :=
  historical ∧ (prospectorLicence ∧ publicLandOrCrownReservedPrivateMinerals ∧ ¬
    existingTitleOrWithdrawal)

/-- Section 27. Written ministerial permission for listed land. -/
def priorWrittenMinisterPermissionRequired (historical landListedInSection27 : Prop) : Prop :=
  historical ∧ (landListedInSection27)

/-- Section 28. Government authorization for listed reserved land, parks and bird sanctuaries. -/
def governmentAuthorizationRequired (historical landListedInSection28 : Prop) : Prop :=
  historical ∧ (landListedInSection28)

/-- Section 29. Three statutory routes for permission conditions. -/
def permissionConditionsApplicable (historical section27MinisterCondition
    section28GovernmentCondition approvedMinisterApplicantAgreement : Prop) : Prop :=
  historical ∧ (section27MinisterCondition ∨ section28GovernmentCondition ∨
    approvedMinisterApplicantAgreement)

/-- Section 30. General, former-interest and cancellation/refusal waiting routes. -/
def restakingBarred (historical generalWaitNotElapsed additionalWaitAppliesAndNotElapsed
    cancelledOrRefusedAndFinalDecisionOrAppealWaitIncomplete : Prop) : Prop :=
  historical ∧ (generalWaitNotElapsed ∨ additionalWaitAppliesAndNotElapsed ∨
    cancelledOrRefusedAndFinalDecisionOrAppealWaitIncomplete)

/-- Section 31. Unsurveyed territory, licence, claim count and area conditions. -/
def unsurveyedClaimsEligible (historical unsurveyedTerritory licensed claimCountWithinOneToFive
    areaPerClaimComplies : Prop) : Prop :=
  historical ∧ (unsurveyedTerritory ∧ licensed ∧ claimCountWithinOneToFive ∧ areaPerClaimComplies)

/-- Section 32. Alternative route for no conforming wood. -/
def alternativeUnsurveyedMarkingRoute (historical unsurveyedTerritory noConformingWood
    alternativeStatutoryMarkingComplies : Prop) : Prop :=
  historical ∧ (unsurveyedTerritory ∧ noConformingWood ∧ alternativeStatutoryMarkingComplies)

/-- Section 33. Original survey lines subject to ministerial exception and permitted lot divisions. -/
def surveyedTerritoryClaimComplies (historical surveyedTerritory
    followsOriginalLinesOrMinisterOrdersOtherwise permittedLotSubdivision : Prop) : Prop :=
  historical ∧ (surveyedTerritory ∧ followsOriginalLinesOrMinisterOrdersOtherwise ∧
    permittedLotSubdivision)

/-- Section 34. Public-interest order using unsurveyed rules. -/
def ministerMayOrderUnsurveyedProcess (historical surveyedTownshipOrSeigniory
    ministerFindsPublicInterest : Prop) : Prop :=
  historical ∧ (surveyedTownshipOrSeigniory ∧ ministerFindsPublicInterest)

/-- Section 35. Adjacent or authorized third-party route for parcel below 16 ha. -/
def interveningParcelStakingAvailable (historical unsurveyed betweenClaims lessThan16Hectares
    fairAdjacentAllocation ministerAuthorizedThirdParty : Prop) : Prop :=
  historical ∧ (unsurveyed ∧ betweenClaims ∧ lessThan16Hectares ∧ (fairAdjacentAllocation ∨
    ministerAuthorizedThirdParty))

/-- Section 36. Discovery duty for officer/assistant on Crown minerals. -/
def officerMustStakeForCrown (historical departmentOfficerOrAssistant discoversValuableMinerals
    crownMiningRights : Prop) : Prop :=
  historical ∧ (departmentOfficerOrAssistant ∧ discoversValuableMinerals ∧ crownMiningRights)

/-- Section 37. Substantial compliance rule. -/
def stakingSubstantialComplianceSuffices (historical observedActInSubstance
    asNearlyAsCircumstancesPermit : Prop) : Prop :=
  historical ∧ (observedActInSubstance ∧ asNearlyAsCircumstancesPermit)

/-- Section 38. Intentional stake interference offence and statutory fine range. -/
def claimStakeInterferenceIllegal (historical intentional
    coveredRemovalDisturbanceOrInscriptionAlteration : Prop) : Prop :=
  historical ∧ (intentional ∧ coveredRemovalDisturbanceOrInscriptionAlteration)

/-- Section 39. Filing notice with licence at competent office within prescribed time. -/
def claimNoticeFilingComplies (historical licenceHolder submittedNoticeAndLicence properOffice
    timely : Prop) : Prop :=
  historical ∧ (licenceHolder ∧ submittedNoticeAndLicence ∧ properOffice ∧ timely)

/-- Section 40. Distance-based extension of filing time. -/
def distanceExtensionApplies (historical claimMoreThan80KmFromNearestOffice : Prop) : Prop :=
  historical ∧ (claimMoreThan80KmFromNearestOffice)

/-- Section 41. Late applications must be refused. -/
def recorderMustRefuseLateApplication (historical filedOutsidePrescribedTime : Prop) : Prop :=
  historical ∧ (filedOutsidePrescribedTime)

/-- Section 42. Required notice contents and conditional sketch. -/
def claimNoticeContentsComply (historical claimDescription licenceNumberAndDate
    statutoryDatesAndTime stakeCountAndDistances sketchIfUnsurveyed signed : Prop) : Prop :=
  historical ∧ (claimDescription ∧ licenceNumberAndDate ∧ statutoryDatesAndTime ∧
    stakeCountAndDistances ∧ sketchIfUnsurveyed ∧ signed)

/-- Section 43. Recorder obligations after admission and end of filing delay. -/
def recorderMustRegisterAdmittedClaim (historical filingDelayExpired claimAdmitted : Prop) : Prop :=
  historical ∧ (filingDelayExpired ∧ claimAdmitted)

/-- Section 44. Ordinary twelve-month term from staking. -/
def ordinaryClaimTermApplies (historical claimStaked noSpecialSection45Term : Prop) : Prop :=
  historical ∧ (claimStaked ∧ noSpecialSection45Term)

/-- Section 45. Twenty-four-month territorial exception. -/
def specialClaimTermApplies (historical above52ndLatitudeOrListedDistrict : Prop) : Prop :=
  historical ∧ (above52ndLatitudeOrListedDistrict)

/-- Section 46. Written notice of abandonment. -/
def claimAbandonmentComplies (historical claimHolder writtenNoticeToMinister : Prop) : Prop :=
  historical ∧ (claimHolder ∧ writtenNoticeToMinister)

/-- Section 47. Mistake, fraud subject to exception, or absence of staking. -/
def ministerMayCancelClaim (historical recordedInErrorWithin90Days fraudOrMisrepresentation
    goodFaithThirdPartyRecordedForYear notStaked : Prop) : Prop :=
  historical ∧ (recordedInErrorWithin90Days ∨ (fraudOrMisrepresentation ∧ ¬
    goodFaithThirdPartyRecordedForYear) ∨ notStaked)

/-- Section 48. Application grounds, conditional sketch and per-claim deposit. -/
def claimCancellationApplicationComplies (historical clearlyBrieflyAndInGoodFaithStatesFacts
    stakingIrregularitiesAlleged accurateSketch depositedTenDollarsPerClaim : Prop) : Prop :=
  historical ∧ (clearlyBrieflyAndInGoodFaithStatesFacts ∧ (stakingIrregularitiesAlleged →
    accurateSketch) ∧ depositedTenDollarsPerClaim)

/-- Section 49. Thirty days from mailing to appeal. -/
def refusalOrCancellationAppealAvailable (historical ministerRefusedRegistrationOrCancelled
    interestedParty properAppealProcedure within30DaysOfMailing : Prop) : Prop :=
  historical ∧ (ministerRefusedRegistrationOrCancelled ∧ interestedParty ∧ properAppealProcedure ∧
    within30DaysOfMailing)

/-- Section 50. Written communicated suspension of covered delays. -/
def ministerMaySuspendClaimRelatedDelays (historical claimValidityContested
    decisionWrittenAndCommunicated : Prop) : Prop :=
  historical ∧ (claimValidityContested ∧ decisionWrittenAndCommunicated)

/-- Section 51. Removal right for holder’s construction after termination. -/
def constructionRemovalAllowed (historical claimOrLicenceAbandonedCancelledOrExpired
    ownsConstruction withinThirtyDays : Prop) : Prop :=
  historical ∧ (claimOrLicenceAbandonedCancelledOrExpired ∧ ownsConstruction ∧ withinThirtyDays)

/-- Section 52. Claim risks cancellation for non-mining construction. -/
def unauthorizedConstructionCancellationAvailable (historical publicDomainClaim
    holderErectedConstruction notRequiredForMiningWork : Prop) : Prop :=
  historical ∧ (publicDomainClaim ∧ holderErectedConstruction ∧ notRequiredForMiningWork)

/-- Section 53. Petition gateway and ten clear days notice. -/
def possessionPetitionAvailable (historical coveredLand illegalPossession refusesToRelinquish
    ministerOrAuthorizedClaimHolder servedTenClearDaysBeforePresentation : Prop) : Prop :=
  historical ∧ (coveredLand ∧ illegalPossession ∧ refusesToRelinquish ∧
    ministerOrAuthorizedClaimHolder ∧ servedTenClearDaysBeforePresentation)

/-- Section 54. Access for qualifying work subject to private-land consent or expropriation. -/
def claimAccessAllowed (historical claimHolder prospectingOrDevelopmentPurpose privateLand
    priorConsent orExpropriation : Prop) : Prop :=
  historical ∧ (claimHolder ∧ prospectingOrDevelopmentPurpose ∧ (privateLand → priorConsent ∨
    orExpropriation))

/-- Section 55. Ministerial route limited to annual 300 tonnes and Québec mill. -/
def ministerialShipmentRoute (historical claimHolder permissionAndConditions QuebecTreatmentMill
    withinAnnual300TonneCap : Prop) : Prop :=
  historical ∧ (claimHolder ∧ permissionAndConditions ∧ QuebecTreatmentMill ∧
    withinAnnual300TonneCap)

/-- Section 56. Excluded resources and reservoir use rights. -/
def claimConfersNoCoveredResourceRight (historical listedResourceOrRestrictedReservoirUse : Prop) :
    Prop :=
  historical ∧ (listedResourceOrRestrictedReservoirUse)

/-- Section 57. Surface perimeter and vertical projection. -/
def withinClaimBounds (historical pointWithinSurfacePerimeterOrItsVerticalProjection : Prop) : Prop
    :=
  historical ∧ (pointWithinSurfacePerimeterOrItsVerticalProjection)

/-- Section 58. 110 kW watercourse reservation and 20 m side strips. -/
def watercourseReservationApplies (historical streamSegmentMeetsNaturalPowerThreshold
    withinReservedWatercourseStripOrAdditionalArea : Prop) : Prop :=
  historical ∧ (streamSegmentMeetsNaturalPowerThreshold ∧
    withinReservedWatercourseStripOrAdditionalArea)

/-- Section 59. Discretionary survey-based claim reduction. -/
def ministerMayOrderClaimReduction (historical surveyShowsAreaExceedsLegalLimit : Prop) : Prop :=
  historical ∧ (surveyShowsAreaExceedsLegalLimit)

/-- Section 60. Development licence application within ten days after expiry. -/
def developmentLicenceApplicationTimely (historical claimHolder applicationAtMiningRecorder
    withinTenDaysAfterExpiry : Prop) : Prop :=
  historical ∧ (claimHolder ∧ applicationAtMiningRecorder ∧ withinTenDaysAfterExpiry)


/-- Sections 13–14 and 18. Historical licence term and dollar fees. -/
def licenceTermMonths : Nat := 12

def licenceFeeDollars : Nat := 25

def duplicateFeeDollars : Nat := 1

/-- Section 23. Maximum per licence, by survey status. -/
def stakingAreaCapHectares (surveyedTerritory : Bool) : Nat :=
  if surveyedTerritory then 90 else 80

/-- Section 30. On expiry or abandonment, opening is 07:00 on the first permitted day.
    Use the separate statutory route for cancellations and refused recordings. -/
def restakingOpeningReached (priorHolderOrInterest : Bool)
    (daysAfterEvent minuteOfDay : Nat) : Prop :=
  let openingDay := if priorHolderOrInterest then 61 else 31
  openingDay < daysAfterEvent ∨ (daysAfterEvent = openingDay ∧ 7 * 60 ≤ minuteOfDay)

/-- Section 38. Fine in whole dollars, conditional on the offence being established. -/
def claimStakeInterferenceFineWithinRange (amountDollars : Nat) : Prop :=
  50 ≤ amountDollars ∧ amountDollars ≤ 500

/-- Sections 39–40. Straight-line distance in metres from the nearest recorder's office.
    Each 25-kilometre increment or fraction beyond 80 kilometres adds one day. -/
def claimNoticeFilingLimitDays (distanceMetres : Nat) : Nat :=
  min 30 (15 + (distanceMetres - 80000 + 24999) / 25000)

/-- Sections 44–45. Baseline and special-territory term from staking. -/
def claimTermMonths (specialTerritory : Bool) : Nat := if specialTerritory then 24 else 12

/-- Section 58. The natural-state power capability threshold is inclusive. -/
def naturalPowerThresholdReached (naturalStatePowerKilowatts : Nat) : Prop :=
  110 ≤ naturalStatePowerKilowatts

def reservationSideStripWidthMetres : Nat := 20

end QuebecLaw.HistoricalMiningAct.Provisions001To060
