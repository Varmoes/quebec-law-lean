namespace QuebecLaw.LabourStandards

inductive ImportedLeaveRule where
  | section79_2ThirdParagraph
  | section79_3FirstParagraph
  | section79_4
  | section79_5
  | section79_6
  deriving DecidableEq, Repr

def section81_17ImportedRules : List ImportedLeaveRule := [.section79_5, .section79_6]

inductive ReservistLeaveGround where
  | overseasOperation
  | domesticDisaster
  | domesticCivilPowerAidOnQuebecAttorneyGeneralRequest
  | domesticGovernmentDesignatedEmergency
  | militarySkillsTraining
  | otherOperation (regulatoryConditionsMet : Bool)
  | serviceRelatedTreatmentRehabilitationOrRecovery (arisesFromCoveredMilitaryService : Bool)
  deriving DecidableEq, Repr

def section81_17_1LeaveGroundQualifies (monthsOfUninterruptedService : Nat) :
    ReservistLeaveGround → Bool
  | .overseasOperation => decide (3 ≤ monthsOfUninterruptedService)
  | .otherOperation qualifies | .serviceRelatedTreatmentRehabilitationOrRecovery qualifies =>
    qualifies
  | _ => true

def section81_17_1UnpaidLeaveAvailable
    (employeeIsReservist : Bool) (monthsOfUninterruptedService : Nat)
    (ground : ReservistLeaveGround) : Bool :=
  employeeIsReservist && section81_17_1LeaveGroundQualifies monthsOfUninterruptedService ground

def section81_17_2ExclusionApplies
    (dangerToWorkersOrPopulation propertyDestructionOrSeriousDeteriorationRisk
      superiorForce contraryToProfessionalEthics : Bool) : Bool :=
  dangerToWorkersOrPopulation || propertyDestructionOrSeriousDeteriorationRisk ||
    superiorForce || contraryToProfessionalEthics

def section81_17_3StartNoticeCompliant
    (written specifiesStartReasonAndDuration seriousCauseForShorterNotice notifiedAsSoonAsAble :
      Bool) (advanceWeeks : Nat) : Bool :=
  written && specifiesStartReasonAndDuration &&
    (decide (4 ≤ advanceWeeks) || (seriousCauseForShorterNotice && notifiedAsSoonAsAble))

def section81_17_3EarlyReturnNoticeCompliant (written statesNewDate : Bool)
    (advanceWeeks : Nat) : Bool :=
  written && statesNewDate && decide (4 ≤ advanceWeeks)

def section81_17_4DocumentRequired (employerRequestedJustification : Bool) : Bool :=
  employerRequestedJustification

/-- The longer regulatory period is supplied only for qualifying grounds under paragraphs 4 and 5. -/
def section81_17_5DurationPermitted (nationalEmergency : Bool)
    (applicableLongerLimit : Option Nat) (leaveMonthsWithinSixtyMonths : Nat) : Bool :=
  nationalEmergency || decide (leaveMonthsWithinSixtyMonths ≤ applicableLongerLimit.getD 24)

def section81_17_6ReservistImportedRules : List ImportedLeaveRule :=
  [.section79_4, .section79_5, .section79_6]

def section81_17_7UnpaidLeaveAvailable
    (unableToPerformWork dueToCoveredMeasureOrCivilProtectionDisaster : Bool) : Bool :=
  unableToPerformWork && dueToCoveredMeasureOrCivilProtectionDisaster

def section81_17_7EmployeeDutiesMet (notifiedAsSoonAsPossible reasonableDurationLimits : Bool) :
    Bool :=
  notifiedAsSoonAsPossible && reasonableDurationLimits

def section81_17_7DocumentationRequestPermitted
    (circumstancesWarrant requestingMedicalCertificate : Bool) : Bool :=
  circumstancesWarrant && !requestingMedicalCertificate

def section81_17_8EmergencyImportedRules : List ImportedLeaveRule :=
  [.section79_2ThirdParagraph, .section79_3FirstParagraph, .section79_4, .section79_5, .section79_6]

def section81_18RepeatedHarassment
    (vexatious repeated hostileOrUnwanted impairsDignityOrIntegrity harmfulWorkEnvironment :
      Bool) : Bool :=
  vexatious && repeated && hostileOrUnwanted && impairsDignityOrIntegrity && harmfulWorkEnvironment

def section81_18SingleOccurrenceHarassment
    (vexatious serious impairsDignityOrIntegrity continuingHarmfulEffect : Bool) : Bool :=
  vexatious && serious && impairsDignityOrIntegrity && continuingHarmfulEffect

structure HarassmentPreventionPolicy where
  riskMethodsIncludeSexualConduct : Bool
  employeeAndDesignatedPersonTraining : Bool
  socialActivityRecommendations : Bool
  reportingDesignationAndFollowUp : Bool
  protectionOfAffectedAndCooperatingPersons : Bool
  managementAndInquiryProcess : Bool
  confidentiality : Bool
  retentionYears : Nat

def section81_19PolicyContentsMet (policy : HarassmentPreventionPolicy) : Bool :=
  policy.riskMethodsIncludeSexualConduct && policy.employeeAndDesignatedPersonTraining &&
    policy.socialActivityRecommendations && policy.reportingDesignationAndFollowUp &&
    policy.protectionOfAffectedAndCooperatingPersons && policy.managementAndInquiryProcess &&
    policy.confidentiality && decide (2 ≤ policy.retentionYears)

def section81_19EmployerDutiesMet
    (reasonablePrevention employerAware reasonableActionToStop policyAdoptedAndAvailable
      policyContentsMet integratedIntoApplicableProgramOrPlan : Bool) : Bool :=
  reasonablePrevention && (!employerAware || reasonableActionToStop) &&
    policyAdoptedAndAvailable && policyContentsMet && integratedIntoApplicableProgramOrPlan

def section81_20AgreementRecourseRequired
    (employeeCovered qualifyingAgreementRecourseAvailable : Bool) : Bool :=
  employeeCovered && qualifyingAgreementRecourseAvailable

def section81_20JointMediationRequestPermitted
    (partiesToCollectiveAgreement jointRequest beforeDeliberation : Bool) : Bool :=
  partiesToCollectiveAgreement && jointRequest && beforeDeliberation

inductive PublicSectorHarassmentRecourseCategory where
  | employeeAppointedUnderPublicServiceAct (coveredByCollectiveAgreement : Bool)
  | memberOrOfficerOfBody
  | chiefOrAssistantChiefProsecutor
  | other
  deriving DecidableEq, Repr

def section81_20_1TribunalRecourseApplies : PublicSectorHarassmentRecourseCategory → Bool
  | .employeeAppointedUnderPublicServiceAct covered => !covered
  | .memberOrOfficerOfBody | .chiefOrAssistantChiefProsecutor => true
  | .other => false

end QuebecLaw.LabourStandards
