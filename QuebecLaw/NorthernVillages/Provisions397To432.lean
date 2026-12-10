namespace QuebecLaw.NorthernVillages.Provisions397To432

def approvalSubmission338
    (approvalRequired certifiedComplianceAndAdvisabilityDocuments correctRecipient governmentApproval ministerReceives : Prop) : Prop :=
  approvalRequired ∧ certifiedComplianceAndAdvisabilityDocuments ∧ correctRecipient ∧ (governmentApproval → ministerReceives)

def approvalGate339
    (authoritySatisfiedFormalitiesFulfilled : Prop) : Prop :=
  authoritySatisfiedFormalitiesFulfilled

def approvedMeasureExecutable340
    (approvedOrAuthorized partWithinApproval legallyInForce : Prop) : Prop :=
  approvedOrAuthorized ∧ partWithinApproval ∧ legallyInForce

def ordinanceTransmission341
    (sentWithoutDelay sentToMinister sentToEveryMunicipalityInTerritory : Prop) : Prop :=
  sentWithoutDelay ∧ sentToMinister ∧ sentToEveryMunicipalityInTerritory

def quashingStanding342
    (voterInTerritorialMunicipality territorialMunicipality challengesCoveredMeasure illegality superiorCourt : Prop) : Prop :=
  (voterInTerritorialMunicipality ∨ territorialMunicipality) ∧ challengesCoveredMeasure ∧ illegality ∧ superiorCourt

def quashingApplicationContents343
    (clearPreciseReasons copyObtainable certifiedCopyAttached : Prop) : Prop :=
  clearPreciseReasons ∧ (copyObtainable → certifiedCopyAttached)

def quashingService344
    (servedOnSecretary : Prop) (monthsBeforePresentation : Nat) : Prop :=
  servedOnSecretary ∧ 1 ≤ monthsBeforePresentation

def securityBeforeService345
    (securityForCostsInUsualManner providedBeforeService : Prop) : Prop :=
  securityForCostsInUsualManner ∧ providedBeforeService

def interlocutoryReview346
    (judgmentDuringQuashingProceeding finalJudgmentAppealed reviewedTogether : Prop) : Prop :=
  judgmentDuringQuashingProceeding ∧ finalJudgmentAppealed ∧ reviewedTogether

def quashingTakesEffect347
    (coveredPartQuashed : Prop) (judgmentDay currentDay : Nat) : Prop :=
  coveredPartQuashed ∧ judgmentDay ≤ currentDay

def regionalGovernmentLiability348
    (damageOrSuitFromEnforcement coveredPartLaterQuashed : Prop) : Prop :=
  damageOrSuitFromEnforcement ∧ coveredPartLaterQuashed

def quashingLimit349
    (withinThreeMonthsFromComingIntoForce : Prop) : Prop :=
  withinThreeMonthsFromComingIntoForce

def adaptedReviewScope350
    (listedEnactmentOrOfficerAct : Prop) : Prop :=
  listedEnactmentOrOfficerAct

def regionalCompetence351
    (inTerritory powersProvidedInAct enumeratedSubject : Prop) : Prop :=
  inTerritory ∧ powersProvidedInAct ∧ enumeratedSubject

def regionalAgreementAuthority351_1
    (section351Matter quebecGovernmentOrMinister otherInQuebecParty ministerAuthorized outOfQuebecEligibleParty governmentAuthorized : Prop) : Prop :=
  section351Matter ∧ (quebecGovernmentOrMinister ∨ (otherInQuebecParty ∧ ministerAuthorized) ∨ (outOfQuebecEligibleParty ∧ governmentAuthorized))

def acceptDelegatedPower351_2
    (eligibleDelegator delegationAllowedByLaw : Prop) : Prop :=
  eligibleDelegator ∧ delegationAllowedByLaw

def agreementImplementationPowers351_3
    (requiredForAgreementObligation quebecEligibleParty canadianGovernmentMinisterOrBody exemptFromM30 priorM30Authorization : Prop) : Prop :=
  requiredForAgreementObligation ∧ (quebecEligibleParty ∨ (canadianGovernmentMinisterOrBody ∧ (exemptFromM30 ∨ priorM30Authorization)))

def permitIssuanceAuthority352
    (ordinanceUnder363Or367 permitNeeded tariffEstablished : Prop) : Prop :=
  ordinanceUnder363Or367 ∧ permitNeeded ∧ tariffEstablished

def delegateAct353
    (authorizedOrRequiredAct agreement passingBylawOrOrdinance delegateMunicipality ministerAuthorization : Prop) : Prop :=
  authorizedOrRequiredAct ∧ agreement ∧ ¬ passingBylawOrOrdinance ∧ (delegateMunicipality ∨ ministerAuthorization)

def delegatedAgreementPowers353_1
    (agreementUnder168Or1682 delegatesJurisdiction powerNecessaryToImplement : Prop) : Prop :=
  agreementUnder168Or1682 ∧ delegatesJurisdiction ∧ powerNecessaryToImplement

def censusOrdinance354
    (territorialResidents permittedCensusPurpose : Prop) : Prop :=
  territorialResidents ∧ permittedCensusPurpose

def expropriationAuthority355
    (propertyOrRightInTerritory regionalOrIntermunicipalUtilityOrFacility required publicUseOrNormallyNotExpropriable priorGovernmentApproval : Prop) : Prop :=
  propertyOrRightInTerritory ∧ regionalOrIntermunicipalUtilityOrFacility ∧ required ∧ (publicUseOrNormallyNotExpropriable → priorGovernmentApproval)

def leaseAcquisitionBar355_1
    (acquiresOrBuildsPrincipallyToLease lesseeIsPublicBody : Prop) : Prop :=
  acquiresOrBuildsPrincipallyToLease ∧ ¬ lesseeIsPublicBody

def executiveCommitteeMaySell356
    (valuableConsideration directorGeneralReportedValue : Prop) (propertyValueCents ministerialLimitCents : Nat) : Prop :=
  valuableConsideration ∧ directorGeneralReportedValue ∧ propertyValueCents ≤ ministerialLimitCents

def publicWorksArrangement357
    (regionalGovernmentExpense executedByOfficers properlyAwardedContract : Prop) : Prop :=
  regionalGovernmentExpense ∧ (executedByOfficers ∨ properlyAwardedContract)

def publicTenderRequired358
    (coveredContract statutoryExemption : Prop) (expenditureCents : Nat) : Prop :=
  coveredContract ∧ ¬ statutoryExemption ∧ 10000000 ≤ expenditureCents

def invitationTenderRequired358_1
    (coveredContract statutoryExemption : Prop) (expenditureCents : Nat) : Prop :=
  coveredContract ∧ ¬ statutoryExemption ∧ 2000000 < expenditureCents ∧ expenditureCents < 10000000

def weightedAward358_1_1
    (allRequirementsCriteriaAndWeightingsDisclosed timelyHighestScore : Prop) : Prop :=
  allRequirementsCriteriaAndWeightingsDisclosed ∧ timelyHighestScore

def qualificationProcess358_1_2
    (originDiscrimination statutoryOriginException prescribedNoticePublished : Prop) : Prop :=
  prescribedNoticePublished ∧ (originDiscrimination → statutoryOriginException)

def certificationStipulation358_1_3
    (recognizedAccreditationOrStatutoryQualification councilQualificationProcessOnlyOneQualified : Prop) : Prop :=
  recognizedAccreditationOrStatutoryQualification ∧ ¬ councilQualificationProcessOnlyOneQualified

def publicTenderOriginRule358_1_4
    (discriminatesByOrigin applicableStatutoryException : Prop) : Prop :=
  discriminatesByOrigin → applicableStatutoryException

def insuranceRenewalWithoutTender358_1_5
    (originalAwardByTender atTermination : Prop) (initialTermMonths renewalMonths : Nat) : Prop :=
  originalAwardByTender ∧ atTermination ∧ initialTermMonths < 60 ∧ initialTermMonths + renewalMonths ≤ 60

def emergencyProcurement358_2
    (irresistibleForce dangerToLifeOrHealthOrSeriousEquipmentDamage necessaryCostOrContract : Prop) : Prop :=
  irresistibleForce ∧ dangerToLifeOrHealthOrSeriousEquipmentDamage ∧ necessaryCostOrContract

def publicTenderExemption358_3
    (eligibleRateFixedSupplyOrService qualifyingContractAndCounterparty documentedSoleSupplierOfQualifyingContract combinedEnergySavingContract : Prop) : Prop :=
  eligibleRateFixedSupplyOrService ∨ qualifyingContractAndCounterparty ∨ documentedSoleSupplierOfQualifyingContract ∨ combinedEnergySavingContract

def soleSupplierNotice358_3_1
    (wouldOtherwiseRequireSection358 soleSupplierUnder3583 electronicNotice includesRequiredDetails : Prop) (daysNotice interestDeadlineDaysBeforeContract : Nat) : Prop :=
  wouldOtherwiseRequireSection358 ∧ soleSupplierUnder3583 ∧ electronicNotice ∧ includesRequiredDetails ∧ 15 ≤ daysNotice ∧ interestDeadlineDaysBeforeContract = 5

def interestedSupplierDecision358_3_2
    (eligibleInterestExpressed electronicDecisionSent noticeOfComplaintRight : Prop) (daysFromDecisionToContract : Nat) : Prop :=
  eligibleInterestExpressed ∧ electronicDecisionSent ∧ noticeOfComplaintRight ∧ 7 ≤ daysFromDecisionToContract


def certifiedCopyProduction343 (copyUnavailable productionOrderRequested : Prop) : Prop :=
  copyUnavailable ∧ productionOrderRequested

inductive RegionalMatter351
  | localAdministration | transportAndCommunications | police | workforceTrainingAndUtilization
  deriving DecidableEq

def municipalSubdelegation351_2 (byAgreement priorOriginalDelegatorApproval : Prop) : Prop :=
  byAgreement ∧ priorOriginalDelegatorApproval

def defaultExecutiveSaleLimitCents356 : Nat := 1000000

def monthlyAlienationNoticeRequired356 (auctionOrPublicTenders : Prop) (propertyValueCents : Nat) :
    Prop :=
  ¬ auctionOrPublicTenders ∧ 1000000 < propertyValueCents

def tenderReceiptMinimumDays358 : Nat := 15

def validPublicTenderAward358 (lowestTimely ministerPreviouslyAuthorized weightedAwardPermitted
    lowestTimelyMeetingSubsidyTerms : Prop) : Prop :=
  lowestTimely ∨ ministerPreviouslyAuthorized ∨ weightedAwardPermitted ∨ lowestTimelyMeetingSubsidyTerms

def invitationMinimum358_1 (writtenInvitations : Nat) : Prop := 2 ≤ writtenInvitations

def emergencyReport358_2 (executiveMeetsBeforeCouncil reasonsReportedAtNextCouncil
    reportedToExecutiveAndTabledAtNextCouncil : Prop) : Prop :=
  (executiveMeetsBeforeCouncil → reportedToExecutiveAndTabledAtNextCouncil) ∧
    (¬ executiveMeetsBeforeCouncil → reasonsReportedAtNextCouncil)

def earliestContractDay358_3_2 (projectedDay electronicDecisionDay : Nat) : Nat :=
  max projectedDay (electronicDecisionDay + 7)

def complaintTimely358_3_2 (daysAfterReceipt : Nat) : Prop := daysAfterReceipt ≤ 3

def earlySigningMayProceed358_3_2 (interestDeadlinePassed noPersonExpressedInterest : Prop) :
    Prop := interestDeadlinePassed ∧ noPersonExpressedInterest

end QuebecLaw.NorthernVillages.Provisions397To432
