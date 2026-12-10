namespace QuebecLaw.TimberDrivingCompanies.Provisions001To070

/-- This paired archive does not establish applicability to a particular event. -/
def archivedEditionApplies (verifiedApplicableEdition : Prop) : Prop :=
  verifiedApplicableEdition

/-- Section 1. Formation purpose and minimum five persons. -/
def formationPurposeEligible (applicableEdition statutoryTimberTransitPurpose atLeastFiveFounders :
    Prop) : Prop :=
  applicableEdition ∧ (statutoryTimberTransitPurpose ∧ atLeastFiveFounders)

/-- Section 1.1. Name conformity under C-38 section 9.1. -/
def companyNameComplies (applicableEdition conformsToCompaniesActSection9_1 : Prop) : Prop :=
  applicableEdition ∧ (conformsToCompaniesActSection9_1)

/-- Section 2. Prior permission or a statutory exception. -/
def propertyInterferenceAllowed (applicableEdition priorConsentFromProperParty statutoryException :
    Prop) : Prop :=
  applicableEdition ∧ (priorConsentFromProperParty ∨ statutoryException)

/-- Section 3. Transfer on company books under directors’ bylaw. -/
def shareTransferComplies (applicableEdition recordedInCompanyBooks followsDirectorsBylaw : Prop) :
    Prop :=
  applicableEdition ∧ (recordedInCompanyBooks ∧ followsDirectorsBylaw)

def shareFaceValueDollars : Nat := 20

/-- Section 4. Independent written and registered permissions for prior company and government works. -/
def formationConsentsComply (applicableEdition existingImprovementCompany governmentWorks
    writtenCompanyConsentRegistered writtenGovernmentConsentRegistered : Prop) : Prop :=
  applicableEdition ∧ ((existingImprovementCompany → writtenCompanyConsentRegistered) ∧
    (governmentWorks → writtenGovernmentConsentRegistered))

/-- Section 5. Duplicate memorandum and six-percent payment. -/
def formationDocumentsComply (applicableEdition adequacyInFoundersJudgment signedForm1InDuplicate
    sixPercentPaidToTreasurer : Prop) : Prop :=
  applicableEdition ∧ (adequacyInFoundersJudgment ∧ signedForm1InDuplicate ∧
    sixPercentPaidToTreasurer)

/-- Section 6. Three required documents sent to enterprise registrar. -/
def registrarSubmissionComplies (applicableEdition memorandum receiptForSixPercent
    writtenMinisterApproval transmittedToRegistrar : Prop) : Prop :=
  applicableEdition ∧ (memorandum ∧ receiptForSixPercent ∧ writtenMinisterApproval ∧
    transmittedToRegistrar)

/-- Section 6.1. Mandatory refusal for noncompliant name. -/
def ministerMustRefuseWorksApproval (applicableEdition nameFailsAnyCoveredCompaniesActCriterion :
    Prop) : Prop :=
  applicableEdition ∧ (nameFailsAnyCoveredCompaniesActCriterion)

/-- Section 7. Recovery of six-percent payment for shareholder. -/
def thirdPartyPaymentRecoverable (applicableEdition shareholderSixPercentUnpaid
    paymentMadeForShareholder : Prop) : Prop :=
  applicableEdition ∧ (shareholderSixPercentUnpaid ∧ paymentMadeForShareholder)

/-- Section 8. Advance report to minister and all affected regional county municipalities. -/
def preWorkReportsComply (applicableEdition beforeWork sentToMinister
    sentToAllAffectedRegionalCountyMunicipalities : Prop) : Prop :=
  applicableEdition ∧ (beforeWork ∧ sentToMinister ∧ sentToAllAffectedRegionalCountyMunicipalities)

/-- Section 9. Four required report contents. -/
def workReportContentsComply (applicableEdition memorandumCopy worksDescriptionAndCostEstimate
    annualTimberEstimate proposedTollSchedule : Prop) : Prop :=
  applicableEdition ∧ (memorandumCopy ∧ worksDescriptionAndCostEstimate ∧ annualTimberEstimate ∧
    proposedTollSchedule)

/-- Section 10. Written approval and expiry of independent municipal report waiting period. -/
def workCommencementComplies (applicableEdition writtenApprovalNotified
    thirtyDayPeriodExpiredAfterAllMunicipalReports : Prop) : Prop :=
  applicableEdition ∧ (writtenApprovalNotified ∧ thirtyDayPeriodExpiredAfterAllMunicipalReports)

/-- Section 11. Legal personality on satisfaction of earlier formalities. -/
def companyBecomesLegalPerson (applicableEdition priorFormalitiesSatisfied : Prop) : Prop :=
  applicableEdition ∧ (priorFormalitiesSatisfied)

/-- Section 11.1. Adapted name remedy to minister. -/
def nameRemedyAvailable (applicableEdition adaptedCompaniesActRemedy concernsCompanyName
    addressedToMinister : Prop) : Prop :=
  applicableEdition ∧ (adaptedCompaniesActRemedy ∧ concernsCompanyName ∧ addressedToMinister)

/-- Section 12. Permitted company bylaw subject. -/
def companyBylawSubjectWithinPower (applicableEdition safeOrderlyTimberTransitOrRelatedNavigation :
    Prop) : Prop :=
  applicableEdition ∧ (safeOrderlyTimberTransitOrRelatedNavigation)

/-- Section 13. Bylaw copies attached to initial and annual reports as applicable. -/
def bylawAnnexationComplies (applicableEdition requiredInitialBylawsAttached
    newOrAmendedBylawsAttachedToAnnualReport : Prop) : Prop :=
  applicableEdition ∧ (requiredInitialBylawsAttached ∧ newOrAmendedBylawsAttachedToAnnualReport)

/-- Section 14. One-month delay and no ministerial disallowance. -/
def bylawInForce (applicableEdition annexedToReport monthElapsed disallowedByMinister : Prop) : Prop
    :=
  applicableEdition ∧ (annexedToReport ∧ monthElapsed ∧ ¬ disallowedByMinister)

/-- Section 15. No penalties or contrary content. -/
def bylawContentsAuthorized (applicableEdition imposesPenalty contraryToAct : Prop) : Prop :=
  applicableEdition ∧ (¬ imposesPenalty ∧ ¬ contraryToAct)

/-- Section 16. Five directors and initial versus ordinary annual selection. -/
def directorSelectionComplies (applicableEdition fiveDirectors firstYear
    firstDirectorsNamedInMemorandum annualElectionSecondDecemberMonday : Prop) : Prop :=
  applicableEdition ∧ (fiveDirectors ∧ (firstYear → firstDirectorsNamedInMemorandum) ∧ (¬ firstYear
    → annualElectionSecondDecemberMonday))

/-- Section 17. Voting, meeting place and hour with fixed election day. -/
def electionBylawContentsComply (applicableEdition votingMethod placeAndHour changesElectionDay :
    Prop) : Prop :=
  applicableEdition ∧ (votingMethod ∧ placeAndHour ∧ ¬ changesElectionDay)

/-- Section 18. Publication in nearest newspaper for three weeks. -/
def electionBylawPublicationComplies (applicableEdition nearestQualifyingNewspaper
    threeSuccessiveWeeks : Prop) : Prop :=
  applicableEdition ∧ (nearestQualifyingNewspaper ∧ threeSuccessiveWeeks)

/-- Section 19. Same publication duties for amendments. -/
def amendedElectionBylawPublicationRequired (applicableEdition directorsAmendedBylaw : Prop) : Prop
    :=
  applicableEdition ∧ (directorsAmendedBylaw)

/-- Section 20. Directors continue and missed election does not dissolve company. -/
def directorsContinueDespiteMissedElection (applicableEdition scheduledElectionMissed
    replacementElectionOccurred : Prop) : Prop :=
  applicableEdition ∧ (scheduledElectionMissed ∧ ¬ replacementElectionOccurred)

/-- Section 21. Replacement election within one month at time set by directors’ bylaw. -/
def replacementElectionComplies (applicableEdition necessary withinOneMonth directorBylawSetsTime :
    Prop) : Prop :=
  applicableEdition ∧ (necessary ∧ withinOneMonth ∧ directorBylawSetsTime)

/-- Section 22. One vote per held share without arrears. -/
def shareCarriesElectionVote (applicableEdition stockholderHoldsShare noArrearsOnShare : Prop) :
    Prop :=
  applicableEdition ∧ (stockholderHoldsShare ∧ noArrearsOnShare)

/-- Section 23. Stockholder not in arrears. -/
def stockholderEligibleAsDirector (applicableEdition stockholder inArrears : Prop) : Prop :=
  applicableEdition ∧ (stockholder ∧ ¬ inArrears)

/-- Section 24. Majority quorum. -/
def quorumPresent (applicableEdition majorityOfDirectorsPresent : Prop) : Prop :=
  applicableEdition ∧ (majorityOfDirectorsPresent)

/-- Section 25. President chosen from directors. -/
def presidentSelectionAuthorized (applicableEdition directorsElect oneOfTheirMembers : Prop) : Prop
    :=
  applicableEdition ∧ (directorsElect ∧ oneOfTheirMembers)

/-- Section 26. Majority nomination for remainder unless contrary rule. -/
def boardVacancyDefaultFillingComplies (applicableEdition vacancyDuringYearAfterAppointment
    nominatedByMajorityOfRemaining fillsRemainderOfYear contraryCompanyRule : Prop) : Prop :=
  applicableEdition ∧ (vacancyDuringYearAfterAppointment ∧ nominatedByMajorityOfRemaining ∧
    fillsRemainderOfYear ∧ ¬ contraryCompanyRule)

/-- Section 27. Sworn January annual report and statutory content. -/
def annualReportComplies (applicableEdition sentToMinisterInJanuary underTreasurerOath
    requiredAccountingDetails : Prop) : Prop :=
  applicableEdition ∧ (sentToMinisterInJanuary ∧ underTreasurerOath ∧ requiredAccountingDetails)

/-- Section 28. Who may inspect accounts. -/
def accountBooksInspectionRight (applicableEdition stockholder ministerAppointedInspector : Prop) :
    Prop :=
  applicableEdition ∧ (stockholder ∨ ministerAppointedInspector)

/-- Section 29. Financing purpose, resolution, signatures and denomination/cap limits. -/
def debentureIssueComplies (applicableEdition qualifyingFinancingPurpose boardResolution
    signedByPresidentAndTreasurer eachAtLeast100 totalAtMostQuarterPaidCapital : Prop) : Prop :=
  applicableEdition ∧ (qualifyingFinancingPurpose ∧ boardResolution ∧ signedByPresidentAndTreasurer
    ∧ eachAtLeast100 ∧ totalAtMostQuarterPaidCapital)

/-- Section 30. Transmission, registry deposit and original-instrument effect. -/
def newSubscriptionListJoinsOriginalInstrument (applicableEdition desiredSubscriptionThreshold
    reachedRegistrarByPresident depositedInRegister : Prop) : Prop :=
  applicableEdition ∧ (desiredSubscriptionThreshold ∧ reachedRegistrarByPresident ∧
    depositedInRegister)

/-- Section 31. Original-subscriber status for listed and approved later subscribers. -/
def newSubscriberHasOriginalRightsAndLiabilities (applicableEdition subscriberOnList
    laterSubscriberWithFormalBoardConsent : Prop) : Prop :=
  applicableEdition ∧ (subscriberOnList ∨ laterSubscriberWithFormalBoardConsent)

/-- Section 32. Original rules and penalties govern additional shares. -/
def originalCallRulesApplyToAdditionalShares (applicableEdition additionalCompanyShares : Prop) :
    Prop :=
  applicableEdition ∧ (additionalCompanyShares)

/-- Section 33. Notice publication and installment cap. -/
def callNoticeComplies (applicableEdition eachInstallmentAtMostTenPercent nearestQualifyingNewspaper
    fourSuccessiveWeeks : Prop) : Prop :=
  applicableEdition ∧ (eachInstallmentAtMostTenPercent ∧ nearestQualifyingNewspaper ∧
    fourSuccessiveWeeks)

/-- Section 34. Two-month nonpayment trigger. -/
def sharesSubjectToForfeiture (applicableEdition properCallUnpaid twoMonthsAfterDueDate : Prop) :
    Prop :=
  applicableEdition ∧ (properCallUnpaid ∧ twoMonthsAfterDueDate)

/-- Section 35. General meeting declaration required. -/
def companyMayRelyOnForfeiture (applicableEdition forfeitureIncurred
    stockDeclaredForfeitedAtLaterGeneralMeeting : Prop) : Prop :=
  applicableEdition ∧ (forfeitureIncurred ∧ stockDeclaredForfeitedAtLaterGeneralMeeting)

/-- Section 36. Release for qualifying inter-shareholder contractual claims. -/
def forfeitureReleasesClaim (applicableEdition sharesForfeited claimForCoveredInterShareholderBreach
    : Prop) : Prop :=
  applicableEdition ∧ (sharesForfeited ∧ claimForCoveredInterShareholderBreach)

/-- Section 37. Recovery after two weeks of notice in qualified forum. -/
def companyMaySueForCalls (applicableEdition unpaidCalls courtHasAmountJurisdiction
    twoWeeksNoticeInQualifyingNewspaper : Prop) : Prop :=
  applicableEdition ∧ (unpaidCalls ∧ courtHasAmountJurisdiction ∧
    twoWeeksNoticeInQualifyingNewspaper)

/-- Section 38. Sufficient statutory allegations. -/
def callPleadingSufficient (applicableEdition allegesShareholdingAndNumber
    allegesArrearsAndCallDetails allegesAccruedStatutoryAction : Prop) : Prop :=
  applicableEdition ∧ (allegesShareholdingAndNumber ∧ allegesArrearsAndCallDetails ∧
    allegesAccruedStatutoryAction)

/-- Section 39. Shareholding, call and notice support recovery and interest. -/
def callRecoveryProofSufficient (applicableEdition heldShareWhenCallMade callActuallyMade
    noticeGivenAsRequired : Prop) : Prop :=
  applicableEdition ∧ (heldShareWhenCallMade ∧ callActuallyMade ∧ noticeGivenAsRequired)

/-- Section 40. Treasurer affidavit and copy filed. -/
def noticeAffidavitComplies (applicableEdition treasurerAffidavit copyFiledWithTrialCourtClerk :
    Prop) : Prop :=
  applicableEdition ∧ (treasurerAffidavit ∧ copyFiledWithTrialCourtClerk)

/-- Section 41. Expropriation gateway after failed agreement. -/
def landExpropriationRoute (applicableEdition coveredLandInterference demandByDirectors
    ownerOrOccupantDidNotAgreePriceOrDamages : Prop) : Prop :=
  applicableEdition ∧ (coveredLandInterference ∧ demandByDirectors ∧
    ownerOrOccupantDidNotAgreePriceOrDamages)

/-- Section 42. Existing third-party work expropriation eligibility. -/
def existingWorksExpropriationRoute (applicableEdition qualifyingExistingWorks
    establishedByNoncompany coveredWaterForCompanyImprovement : Prop) : Prop :=
  applicableEdition ∧ (qualifyingExistingWorks ∧ establishedByNoncompany ∧
    coveredWaterForCompanyImprovement)

/-- Section 43. Report exception for acquired works with retained ministerial delivery. -/
def acquiredWorkReportingException (applicableEdition purchasedOrTookPossessionOfQualifyingWorks
    buildsNoOtherWork furnishesRequiredMinisterReportAndCopy : Prop) : Prop :=
  applicableEdition ∧ (purchasedOrTookPossessionOfQualifyingWorks ∧ buildsNoOtherWork ∧
    furnishesRequiredMinisterReportAndCopy)

/-- Section 44. Owner assent or ministerial decision with land register entry. -/
def occupiedMillsiteWorkConditionMet (applicableEdition interferenceOrEndangerment
    priorWrittenOwnerAssent ministerNoInjuryDecision assentOrDecisionRegistered : Prop) : Prop :=
  applicableEdition ∧ (interferenceOrEndangerment → (priorWrittenOwnerAssent ∨
    ministerNoInjuryDecision) ∧ assentOrDecisionRegistered)

/-- Section 45. No statutory authority for these two purposes. -/
def actGrantsNoAuthority (applicableEdition obstructsAlreadyNavigableWater chargesNontimberToll :
    Prop) : Prop :=
  applicableEdition ∧ (obstructsAlreadyNavigableWater ∨ chargesNontimberToll)

/-- Section 46. No company claim to use resulting water power. -/
def createdWaterPowerNotCompanyOwned (applicableEdition createdByCompanyDam : Prop) : Prop :=
  applicableEdition ∧ (createdByCompanyDam)

/-- Section 47. Ten-percent ceilings and carryforward. -/
def tollFinancialLimitsComply (applicableEdition netReceiptsAtMostTenPercent
    dividendsAtMostTenPercent excessProfitCarriedForwardIfAny : Prop) : Prop :=
  applicableEdition ∧ (netReceiptsAtMostTenPercent ∧ dividendsAtMostTenPercent ∧
    excessProfitCarriedForwardIfAny)

/-- Section 48. Sixteen table rows with rates and billing units. -/
def listedRateApplies (applicableEdition classificationVerifiedForApplicableEdition : Prop) : Prop
    :=
  applicableEdition ∧ (classificationVerifiedForApplicableEdition)

/-- Section 49. Default schedule no March 15 disallowance and published for one month. -/
def ordinaryTollScheduleEffective (applicableEdition inAnnualAccount timelyDisallowanceReceived
    publishedForMonthInNearestPaper : Prop) : Prop :=
  applicableEdition ∧ (inAnnualAccount ∧ ¬ timelyDisallowanceReceived ∧
    publishedForMonthInNearestPaper)

/-- Section 50. Double toll on affected timber for absence or false omission. -/
def doubleTollApplies (applicableEdition writtenStatementRequired absentOrMaterialPartOmitted :
    Prop) : Prop :=
  applicableEdition ∧ (writtenStatementRequired ∧ absentOrMaterialPartOmitted)

/-- Section 51. Lawful toll on timber passing through or over works. -/
def lawfulTransitTollDemandAvailable (applicableEdition timberUsedCompanyWorks lawfulToll : Prop) :
    Prop :=
  applicableEdition ∧ (timberUsedCompanyWorks ∧ lawfulToll)

/-- Section 52. Recovery action against owner for just unpaid toll. -/
def unpaidTollRecoveryAvailable (applicableEdition justTollDemanded unpaid competentCourt : Prop) :
    Prop :=
  applicableEdition ∧ (justTollDemanded ∧ unpaid ∧ competentCourt)

/-- Section 53. Tender shifts costs unless judgment exceeds tender. -/
def companyMustPayTollSuitCosts (applicableEdition ownerObjectsAndTenders judgmentExceedsTender :
    Prop) : Prop :=
  applicableEdition ∧ (ownerObjectsAndTenders ∧ ¬ judgmentExceedsTender)

/-- Section 54. Sections used or proportional distance governs partial use. -/
def wholeWorksTollUnavailableForPartialUse (applicableEdition onlyPartOfWorksUsed : Prop) : Prop :=
  applicableEdition ∧ (onlyPartOfWorksUsed)

/-- Section 55. Gate for statutory toll warrant. -/
def tollWarrantGate (applicableEdition passedCoveredWorks
    ownerUnascertainableOrReasonablySuspectedUnpaid authorityHasTerritorialJurisdiction
    requisiteOath : Prop) : Prop :=
  applicableEdition ∧ (passedCoveredWorks ∧ ownerUnascertainableOrReasonablySuspectedUnpaid ∧
    authorityHasTerritorialJurisdiction ∧ requisiteOath)

/-- Section 56. Completion default and abandonment routes. -/
def companyPowersCease (applicableEdition notCompletedWithinTwoYears
    unanimousAffectedMunicipalExtension abandonedForOneYear unusableAndInsufficientRepair : Prop) :
    Prop :=
  applicableEdition ∧ ((notCompletedWithinTwoYears ∧ ¬ unanimousAffectedMunicipalExtension) ∨
    (abandonedForOneYear ∧ unusableAndInsufficientRepair))

/-- Section 57. Liability gate after notice and willful neglect. -/
def repairNeglectLiabilityApplies (applicableEdition qualifyingNoticeToEmployee
    wilfulNeglectAfterReasonableTime causalInjury withinStatutoryExclusions : Prop) : Prop :=
  applicableEdition ∧ (qualifyingNoticeToEmployee ∧ wilfulNeglectAfterReasonableTime ∧ causalInjury
    ∧ ¬ withinStatutoryExclusions)

/-- Section 58. Covered interference or resistance, fine range $1–$10. -/
def section58FineApplies (applicableEdition qualifyingInterferenceOrResistance
    fineWithinOneToTenDollars : Prop) : Prop :=
  applicableEdition ∧ (qualifyingInterferenceOrResistance ∧ fineWithinOneToTenDollars)

/-- Section 64. Adjacent stream company amalgamation. -/
def amalgamationAvailable (applicableEdition twoCoveredCompanies streamsContiguous termsAgreed :
    Prop) : Prop :=
  applicableEdition ∧ (twoCoveredCompanies ∧ streamsContiguous ∧ termsAgreed)

/-- Section 65. Public service dissolution and transfer of works for actual value. -/
def governmentDissolutionRoute (applicableEdition governmentFindsPublicServiceExpedient
    actualValueCompensationForWorks : Prop) : Prop :=
  applicableEdition ∧ (governmentFindsPublicServiceExpedient ∧ actualValueCompensationForWorks)

/-- Section 66. Default Minister of Natural Resources and Wildlife responsibility. -/
def ministerResponsibleForAct (applicableEdition specialProvisionToContrary : Prop) : Prop :=
  applicableEdition ∧ (¬ specialProvisionToContrary)


/-- Section 48 rows are named by product and table order when wording differs by edition.
    The user supplies a verified row classification under the applicable source text. -/
inductive TollTableRow where
  | squaredSoftwood | squaredHardwood | sawLogs | shorterRoundSoftwood | longerRoundSoftwood
  | sawedLumber | staves | cordwoodAndSimilar | spars | masts | nonCedarRailTies
  | cedarRow1 | cedarRow2 | cedarRow3 | cedarRow4 | cedarRow5
  deriving DecidableEq

inductive TollBillingUnit where
  | per6_75CubicMetres | perPiece | per2_40MetreLength
  deriving DecidableEq

/-- Section 48 values are expressed in thousandths of one cent, as printed in both editions. -/
def tableToll : TollTableRow → Nat × TollBillingUnit
  | .squaredSoftwood => (50, .per6_75CubicMetres)
  | .squaredHardwood => (80, .per6_75CubicMetres)
  | .sawLogs => (8, .per6_75CubicMetres)
  | .shorterRoundSoftwood => (100, .per6_75CubicMetres)
  | .longerRoundSoftwood => (120, .per6_75CubicMetres)
  | .sawedLumber => (23, .per6_75CubicMetres)
  | .staves => (120, .per6_75CubicMetres)
  | .cordwoodAndSimilar => (28, .per6_75CubicMetres)
  | .spars => (30, .perPiece)
  | .masts => (50, .perPiece)
  | .nonCedarRailTies => (4, .per2_40MetreLength)
  | .cedarRow1 => (3, .perPiece)
  | .cedarRow2 => (6, .perPiece)
  | .cedarRow3 => (9, .perPiece)
  | .cedarRow4 => (2, .perPiece)
  | .cedarRow5 => (3, .perPiece)

/-- Each eligible share contributes one vote at a director election. -/
def electionVoteCount (sharesHeld sharesInArrears : Nat) : Nat :=
  sharesHeld - sharesInArrears

def incumbentDirectorsHaveQuorum (totalDirectors presentDirectors : Nat) : Prop :=
  presentDirectors ≤ totalDirectors ∧ totalDirectors < 2 * presentDirectors

def section58FineWithinRange (fineDollars : Nat) : Prop :=
  1 ≤ fineDollars ∧ fineDollars ≤ 10

end QuebecLaw.TimberDrivingCompanies.Provisions001To070
