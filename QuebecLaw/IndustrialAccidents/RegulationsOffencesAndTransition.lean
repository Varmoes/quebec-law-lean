namespace QuebecLaw.IndustrialAccidents

/-- A-3.001, s. 453. A Commission claim preserves the other plan entitlement
from expiry of its claim period, which starts anew on the final decision. -/
def otherInsuranceClaimPeriodRestartsAt
    (applicationForCommissionBenefits qualifyingPublicOrPrivatePlan : Bool)
    (finalDecisionDate : Option Nat) : Option Nat :=
  if applicationForCommissionBenefits && qualifyingPublicOrPrivatePlan then finalDecisionDate
  else none

def otherInsuranceClaimProtectedFromDeadlineExpiry
    (applicationForCommissionBenefits qualifyingPublicOrPrivatePlan : Bool) : Bool :=
  applicationForCommissionBenefits && qualifyingPublicOrPrivatePlan

/-- A-3.001, ss. 454–455. The labels are the live subparagraphs of s. 454,
first paragraph, grouped by approval and commencement route. -/
private def section454GovernmentApprovalSubparagraphs : List String :=
  ["1", "2", "3", "3.0.1", "3.0.2", "3.0.3", "3.1", "3.2", "3.3", "4", "4.1", "14", "17"]

private def section454GazetteCommencementSubparagraphs : List String :=
  ["4.2", "4.3", "4.4", "4.5", "5", "5.1", "6", "7", "8", "8.1", "8.2", "9",
   "10", "11", "12.1", "12.2", "12.2.1", "12.2.2", "12.3", "12.4", "13", "15", "16"]

def commissionRulemakingPowerUnder454 (subparagraph : String) : Bool :=
  section454GovernmentApprovalSubparagraphs.contains subparagraph ||
    section454GazetteCommencementSubparagraphs.contains subparagraph || subparagraph == "2.1" ||
    subparagraph == "15.1"

def commissionMayPrescribeHealthGrantCasesAndConditions (subparagraph : String) : Bool :=
  ["3.1", "3.2", "3.3", "4.1"].contains subparagraph

def commissionMayDifferentiateStandardsByEmployerCategory (subparagraph : String) : Bool :=
  section454GazetteCommencementSubparagraphs.contains subparagraph

def commissionMaySpecifyActuarialDeterminationOfElements (subparagraph : String) : Bool :=
  ["7", "9", "12.1", "12.4", "13"].contains subparagraph

def commissionMaySetEquitableAssessmentApportionment (subparagraph : String) : Bool :=
  ["7", "9"].contains subparagraph

def commissionMayAdaptOrExcludeProfessionalRules (professionalDesignatedUnder454_17 : Bool) :
    Bool :=
  professionalDesignatedUnder454_17

/-- A-3.001, s. 454.1. All three regulation topics are mandatory. -/
def mandatoryIndustrialAccidentRegulationsInPlace
    (occupationalDiseasePresumptionDiseasesAndConditions applicationInformationAndDocuments
      conditionsToObtainAndMaintainAuthorization : Bool) : Bool :=
  occupationalDiseasePresumptionDiseasesAndConditions && applicationInformationAndDocuments &&
    conditionsToObtainAndMaintainAuthorization

def industrialAccidentDraftRegulationNeedsGovernmentApproval
    (madeUnder454_1 : Bool) (subparagraphOf454 : String) : Bool :=
  madeUnder454_1 || section454GovernmentApprovalSubparagraphs.contains subparagraphOf454

def commissionIndustrialRegulationCommencementUnder455
    (subparagraphOf454 : String) (gazettePublicationDay : Nat) (fixedDay : Option Nat) :
    Option Nat :=
  if section454GazetteCommencementSubparagraphs.contains subparagraphOf454 then
    some (max gazettePublicationDay (fixedDay.getD gazettePublicationDay))
  else none

/-- A-3.001, s. 456. -/
def governmentMayAmendSubmittedIndustrialRegulation (submittedForApprovalUnder455 : Bool) : Bool :=
  submittedForApprovalUnder455

/-- A-3.001, s. 457. The Government's finding of unreasonable delay is an input. -/
def governmentMayAdoptIndustrialRegulationInCommissionsPlace
    (commissionFailedToAdoptWithinTimeGovernmentConsidersReasonable : Bool) : Bool :=
  commissionFailedToAdoptWithinTimeGovernmentConsidersReasonable

def governmentIndustrialDraftPublicationRequired
    (commissionAlreadyPublishedDraft governmentAmendedDraft : Bool) : Bool :=
  !commissionAlreadyPublishedDraft || governmentAmendedDraft

def governmentIndustrialDraftNoticePeriodDays : Nat := 60

def governmentIndustrialRegulationCommencement
    (finalTextAndOrderPublishedOn : Nat) (laterDayFixedInOrder : Option Nat) : Nat :=
  max (finalTextAndOrderPublishedOn + 10) (laterDayFixedInOrder.getD 0)

structure IndustrialAccidentOffenceFine where
  minimumDollars : Nat
  maximumDollars : Nat
  deriving DecidableEq, Repr

inductive IndustrialAccidentFineTier where
  | lower | intermediate | higher
  deriving DecidableEq, Repr

def industrialAccidentBaseFine (naturalPerson : Bool) :
    IndustrialAccidentFineTier → IndustrialAccidentOffenceFine
  | .lower => if naturalPerson then ⟨500, 1000⟩ else ⟨1000, 2000⟩
  | .intermediate => if naturalPerson then ⟨1000, 5000⟩ else ⟨2000, 10000⟩
  | .higher => if naturalPerson then ⟨1000, 10000⟩ else ⟨2000, 20000⟩

/-- A-3.001, s. 458. The first-paragraph and other provision limits are material. -/
def industrialEmployerOffenceUnder458 (employerContravened : Bool) (provision : String) : Bool :=
  employerContravened &&
    ["32(1)", "33(1)", "59", "60(1)", "60(2)", "61(1)", "190(1)", "191", "215(1)",
      "235(1)(2)", "266(2)", "268", "269", "270(2)", "334(1)"].contains provision

/-- A-3.001, s. 458.1. The inputs preserve the different restrictions for each actor. -/
def industrialMedicalRecordOffence
    (employerObtainedOrAttemptedAccessWithoutSection38Right
      employerOrAuthorizedPersonContravened38_1Or39SecondParagraph
      healthProfessionalContravened38_1Or39FirstParagraph : Bool) : Bool :=
  employerObtainedOrAttemptedAccessWithoutSection38Right ||
    employerOrAuthorizedPersonContravened38_1Or39SecondParagraph ||
    healthProfessionalContravened38_1Or39FirstParagraph

def industrialMedicalRecordOffenceBaseFine
    (naturalPerson recordConcernsInjuryResultingFromPhysicalOrPsychologicalViolence : Bool) :
    IndustrialAccidentOffenceFine :=
  industrialAccidentBaseFine naturalPerson
    (if recordConcernsInjuryResultingFromPhysicalOrPsychologicalViolence then .intermediate else .lower)

/-- A-3.001, ss. 459–460. Both have the intermediate fine. -/
def industrialPrincipalContractorOffence
    (principalContractorUnderS2_1 contravened190FirstParagraphOr191 : Bool) : Bool :=
  principalContractorUnderS2_1 && contravened190FirstParagraphOr191

def industrialReturnToWorkInterferenceOffence
    (employerActedOrOmittedToDelayOrPreventStatutoryReturn employerProvedReasonableCause : Bool) :
    Bool :=
  employerActedOrOmittedToDelayOrPreventStatutoryReturn && !employerProvedReasonableCause

inductive IndustrialComplianceActor where
  | person | association | employer
  deriving DecidableEq, Repr

/-- A-3.001, s. 461. A general person offence applies under s. 14 regardless of role. -/
def industrialComplianceProvisionApplies (actor : IndustrialComplianceActor)
    (provision : String) : Bool :=
  provision == "14" ||
    match actor with
    | .association => ["22(1)", "22(2)", "24(1)", "24(2)"].contains provision
    | .employer =>
      ["275", "280(1)", "280(3)", "290", "291", "292", "293", "294", "295", "296", "333",
        "334(2)", "335"].contains provision
    | .person => false

/-- A-3.001, s. 462. The first list governs prescribed documents, the second
governs contraventions by any person. -/
def industrialPrescribedReportingProvisionUnder462 (provision : String) : Bool :=
  ["199", "200", "201", "202", "203", "208", "230(2)", "231(3)"].contains provision

def industrialGeneralContraventionProvisionUnder462 (provision : String) : Bool :=
  ["211", "265", "270(3)", "274", "276", "277", "278"].contains provision

/-- A-3.001, ss. 461–462. Each input includes the provision and actor classification. -/
def industrialComplianceOrAssessmentPaymentOffence
    (personContravened14 associationContravenedListedParagraphOf22Or24
      employerContravenedListedProvision employerStillOwesAssessmentOneMonthAfterDue : Bool) :
    Bool :=
  personContravened14 || associationContravenedListedParagraphOf22Or24 ||
    employerContravenedListedProvision || employerStillOwesAssessmentOneMonthAfterDue

def industrialReportingOrOtherListedOffence
    (listedHealthActorNeglectedOrRefusedRequiredDocument personContravenedListedProvision : Bool) :
    Bool :=
  listedHealthActorNeglectedOrRefusedRequiredDocument || personContravenedListedProvision

/-- A-3.001, s. 463. The advantage route requires knowledge of lack of entitlement. -/
def industrialImproperAdvantageOrAvoidanceOffence
    (actedOrOmittedToObtainKnownUnentitledAdvantage actedOrOmittedToAvoidStatutoryObligation : Bool) :
    Bool :=
  actedOrOmittedToObtainKnownUnentitledAdvantage || actedOrOmittedToAvoidStatutoryObligation

/-- A-3.001, s. 464. The reasonable-cause defense is modeled for obstruction. -/
def industrialFalseDeclarationOrInterferenceOffence
    (falseDeclaration obstructedOrAttemptedToObstructCommissionProcess provedReasonableCause
      refusedOrFailedToComplyWithCommissionOrderOrDecision : Bool) : Bool :=
  falseDeclaration || (obstructedOrAttemptedToObstructCommissionProcess && !provedReasonableCause) ||
    refusedOrFailedToComplyWithCommissionOrderOrDecision

/-- A-3.001, s. 465. -/
def industrialResidualContraventionOffence
    (contravenedActOrRegulation penaltyOtherwiseProvided : Bool) : Bool :=
  contravenedActOrRegulation && !penaltyOtherwiseProvided

/-- A-3.001, s. 466. The principal's prosecution or conviction is not a condition. -/
def industrialAccidentOffencePartyLiableToSamePenalty
    (knowinglyAttemptedAidOrAdvisedEncouragedOrIncitedOffence : Bool) : Bool :=
  knowinglyAttemptedAidOrAdvisedEncouragedOrIncitedOffence

/-- A-3.001, s. 467. Prior offences must qualify for recidivism. -/
def industrialAccidentRecidivismFine
    (base : IndustrialAccidentOffenceFine) (qualifyingPriorOffences : Nat) :
    IndustrialAccidentOffenceFine :=
  let multiplier := min (qualifyingPriorOffences + 1) 3
  ⟨base.minimumDollars * multiplier, base.maximumDollars * multiplier⟩

/-- A-3.001, s. 468. -/
def industrialAccidentWorkerRelievedOfOffenceResponsibility
    (workerProsecutedUnderAct provedFormalEmployerInstructionsCausedOffence
      provedDisagreement : Bool) : Bool :=
  workerProsecutedUnderAct && provedFormalEmployerInstructionsCausedOffence && provedDisagreement

/-- A-3.001, s. 469. The legal person's prosecution or conviction is not required. -/
def industrialAccidentLegalPersonParticipantLiable
    (legalPersonCommittedOffence directorOfficerEmployeeOrRepresentative
      prescribedAuthorizedOrConsentedToActOrOmission : Bool) : Bool :=
  legalPersonCommittedOffence && directorOfficerEmployeeOrRepresentative &&
    prescribedAuthorizedOrConsentedToActOrOmission

/-- A-3.001, s. 473. Both prescription from awareness and the outer time limit apply. -/
def commissionIndustrialPenalProceedingAuthorized
    (offenceUnderChapter oneYearPrescriptionFromProsecutorAwarenessElapsed
      moreThanFiveYearsSinceOffence : Bool) : Bool :=
  offenceUnderChapter && !oneYearPrescriptionFromProsecutorAwarenessElapsed &&
    !moreThanFiveYearsSinceOffence

/-- A-3.001, s. 474. Costs follow the same ownership rule when transmitted with the plea. -/
def industrialProceedingFineBelongsToFund (attorneyGeneralOrDcppInstitutedProceeding : Bool) :
    Bool :=
  !attorneyGeneralOrDcppInstitutedProceeding

def industrialProceedingCostsBelongToFund
    (attorneyGeneralOrDcppInstitutedProceeding transmittedWithDefendantsPlea : Bool) : Bool :=
  transmittedWithDefendantsPlea && industrialProceedingFineBelongsToFund
    attorneyGeneralOrDcppInstitutedProceeding

/-- A-3.001, s. 477. -/
def industrialAccidentReferenceDeemedToNewAct
    (referenceToLegacyWorkersCompensationActOrProvision subjectToExceptionUnder478Or506 : Bool) :
    Bool :=
  referenceToLegacyWorkersCompensationActOrProvision && !subjectToExceptionUnder478Or506

/-- A-3.001, s. 478. The first route uses event date; the second uses claim date. -/
def legacyWorkersCompensationClaimRulesApply
    (industrialAccidentOrDeathBefore1985August19 occupationalDiseaseClaimBefore1985August19
      recurrenceRelapseOrAggravationUnder555FirstParagraph : Bool) : Bool :=
  (industrialAccidentOrDeathBefore1985August19 || occupationalDiseaseClaimBefore1985August19) &&
    !recurrenceRelapseOrAggravationUnder555FirstParagraph

def legacyClassificationOrAssessmentRulesApply
    (classificationOfIndustriesOrEmployerAssessment exceptionUnder580Or581 : Bool)
    (year : Nat) : Bool :=
  classificationOfIndustriesOrEmployerAssessment && (year < 1986) && !exceptionUnder580Or581

end QuebecLaw.IndustrialAccidents
