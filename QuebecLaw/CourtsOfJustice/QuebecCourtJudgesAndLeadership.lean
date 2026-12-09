namespace QuebecLaw.CourtsOfJustice.QuebecCourtJudgesAndLeadership

/-- Section 85. Statutory composition of the Court of Québec. -/
def courtCompositionComplies (includesChiefAndSeniorAssociate : Prop) (totalJudges associateChiefJudges : Nat) : Prop :=
  includesChiefAndSeniorAssociate ∧ totalJudges = 333 ∧ associateChiefJudges = 3

/-- Section 86. Judicial commission and appointed residence. -/
def appointmentFormalitiesComply (governmentCommissionUnderGreatSeal appointmentDuringGoodBehaviour residenceSpecified : Prop) : Prop :=
  governmentCommissionUnderGreatSeal ∧ appointmentDuringGoodBehaviour ∧ residenceSpecified

/-- Section 87. Judicial appointment experience threshold. -/
def practiceRequirementMet (advocateOrNotary : Prop) (countableYears : Nat) : Prop :=
  advocateOrNotary ∧ 10 ≤ countableYears

/-- Section 87.1. Candidate’s commitment to complete the prescribed training. -/
def candidateTrainingUndertakingComplies (undertookToCompleteCouncilProgramIfAppointed : Prop) : Prop :=
  undertookToCompleteCouncilProgramIfAppointed

/-- Section 87.2. Domicile and residence of judges. -/
def quebecResidenceRequired (domiciledInQuebec residesInQuebec : Prop) : Prop :=
  domiciledInQuebec ∧ residesInQuebec

/-- Section 88. Prior selection prerequisite. -/
def priorSelectionRequired (selectedUnderGovernmentProcedure : Prop) : Prop :=
  selectedUnderGovernmentProcedure

/-- Section 88.1. Conditions for an additional language criterion. -/
def additionalLanguageCriterionAllowed (requiredForOffice consultedMinisterOfFrenchLanguage reasonableAlternativesExhausted charterSection12Conditions : Prop) : Prop :=
  requiredForOffice ∧ consultedMinisterOfFrenchLanguage ∧ reasonableAlternativesExhausted ∧ charterSection12Conditions

/-- Section 89. Judicial oath before entry into office. -/
def oathBeforeDutiesComplies (scheduleIIOath beforeAuthorizedChiefJudge beforeEnteringDuties : Prop) : Prop :=
  scheduleIIOath ∧ beforeAuthorizedChiefJudge ∧ beforeEnteringDuties

/-- Section 90. Appointment of leadership judges. -/
def leadershipAppointmentComplies (governmentCommissionUnderGreatSeal sittingJudge seniorAssociateOrDivisionAssociate chiefJudgeConsulted : Prop) : Prop :=
  governmentCommissionUnderGreatSeal ∧ sittingJudge ∧ (seniorAssociateOrDivisionAssociate → chiefJudgeConsulted)

/-- Section 91. Seven-year term and nonrenewal. -/
def leadershipTermComplies (renewed : Prop) (termYears : Nat) : Prop :=
  termYears = 7 ∧ ¬ renewed

/-- Section 92. Holdover pending replacement. -/
def leadershipHoldoverApplies (termExpired replacementInOffice : Prop) : Prop :=
  termExpired ∧ ¬ replacementInOffice

/-- Section 92.1. Age limit and government-authorized continuation. -/
def judgeMayContinueAtRetirementAge (governmentAuthorizedPeriod interestsOfJustice : Prop) (age : Nat) : Prop :=
  age < 70 ∨ (governmentAuthorizedPeriod ∧ interestsOfJustice)

/-- Section 93. Authorization for assigned retired-judge functions. -/
def retiredJudgeAuthorizationAllowed (chiefJudgeRequested governmentConsidersJusticeBestServed specifiedAuthorizationPeriod councilTrainingCompleted : Prop) : Prop :=
  chiefJudgeRequested ∧ governmentConsidersJusticeBestServed ∧ specifiedAuthorizationPeriod ∧ councilTrainingCompleted

/-- Section 93.1. Relief from judicial duties for established permanent disability. -/
def disabilityReliefRequired (permanentDisabilityEstablishedByCouncil governmentConsidersEffectivePerformancePrevented : Prop) : Prop :=
  permanentDisabilityEstablishedByCouncil ∧ governmentConsidersEffectivePerformancePrevented

/-- Section 94. Additional judicial appointments during qualifying disability. -/
def additionalJudicialAppointmentsWithinLimit (activeLimitCompliesOrStatutoryReturnException : Prop) (newAppointments eligibleDisabilityAbsences : Nat) : Prop :=
  activeLimitCompliesOrStatutoryReturnException ∧ newAppointments ≤ eligibleDisabilityAbsences

/-- Section 95. Prerequisites for judicial removal by government. -/
def removalAuthorized (courtOfAppealReport followingInquiry ministerRequestedInquiry : Prop) : Prop :=
  courtOfAppealReport ∧ followingInquiry ∧ ministerRequestedInquiry

/-- Section 96. Chief judge’s principal direction duties. -/
def chiefJudgeDirectionComplies (judicialPolicyImplemented judicialWorkAndTrainingSupervised ethicsObserved : Prop) : Prop :=
  judicialPolicyImplemented ∧ judicialWorkAndTrainingSupervised ∧ ethicsObserved

/-- Section 97. Senior associate chief judge’s delegated role. -/
def seniorAssociateExercisesChiefFunctions (underChiefJudgeAuthority : Prop) : Prop :=
  underChiefJudgeAuthority

/-- Section 98. Associate chief judges’ divisional and assigned duties. -/
def divisionAssociateRoleComplies (assistsChiefJudge advisesOnDivisionMatters performsAssignedFunctions : Prop) : Prop :=
  assistsChiefJudge ∧ advisesOnDivisionMatters ∧ performsAssignedFunctions

/-- Section 99. Senior associate substitution for chief judge. -/
def seniorAssociateSubstitutes (chiefJudgeAbsentOrUnable chiefJudgeResumedOrReplaced : Prop) : Prop :=
  chiefJudgeAbsentOrUnable ∧ ¬ chiefJudgeResumedOrReplaced

/-- Section 100. Appointment and duration of senior associate substitute. -/
def seniorAssociateSubstitutionComplies (seniorAssociateAbsentOrUnable chiefJudgeDesignatedAssociate seniorAssociateResumedOrReplaced : Prop) : Prop :=
  seniorAssociateAbsentOrUnable ∧ chiefJudgeDesignatedAssociate ∧ ¬ seniorAssociateResumedOrReplaced

/-- Section 101. Appointment and duration of division associate substitute. -/
def divisionAssociateSubstitutionComplies (associateAbsentOrUnable chiefDesignatedJudgeOfDivision associateResumedOrReplaced : Prop) : Prop :=
  associateAbsentOrUnable ∧ chiefDesignatedJudgeOfDivision ∧ ¬ associateResumedOrReplaced

/-- Section 103. Coordinating judges and terms. -/
def coordinatingDesignationComplies (chiefDesignatedFromCourt governmentApprovedDesignation termFixedWithGovernmentApproval : Prop) (coordinatingJudges : Nat) : Prop :=
  chiefDesignatedFromCourt ∧ governmentApprovedDesignation ∧ termFixedWithGovernmentApproval ∧ coordinatingJudges = 10

end QuebecLaw.CourtsOfJustice.QuebecCourtJudgesAndLeadership
