namespace QuebecLaw.OccupationalHealthAndSafety

inductive OccupationalReprisalMeasure where
  | dismissal | suspension | transfer | discrimination | reprisal | otherPenalty
  deriving DecidableEq, Repr

/-- S-2.1, s. 227. The alleged link to the exercise of a statutory or regulatory
right or function triggers a route. It does not establish a breach on the merits. -/
def occupationalReprisalGrievanceAvailable
    (_measure : OccupationalReprisalMeasure)
    (workerBelievesMeasureForExerciseOfRightOrFunction applicableCollectiveAgreement : Bool) :
    Bool :=
  workerBelievesMeasureForExerciseOfRightOrFunction && applicableCollectiveAgreement

def occupationalReprisalCommissionComplaintEligible
    (_measure : OccupationalReprisalMeasure)
    (workerBelievesMeasureForExerciseOfRightOrFunction electsCommission writtenComplaint : Bool)
    (daysSinceMeasure : Nat) : Bool :=
  workerBelievesMeasureForExerciseOfRightOrFunction && electsCommission && writtenComplaint &&
    (daysSinceMeasure ≤ 30)

/-- S-2.1, s. 228. The imported complaint process treats a s. 227 complaint as if
made under A-3.001, s. 32, with necessary adaptations. -/
def adaptedIndustrialAccidentComplaintProcedureApplies (complaintSubmittedUnder227 : Bool) :
    Bool :=
  complaintSubmittedUnder227

def occupationalReprisalTribunalContestEligible
    (commissionDecision meetsIndustrialAccidentActSection359_1 : Bool) : Bool :=
  commissionDecision && meetsIndustrialAccidentActSection359_1

/-- S-2.1, s. 228.1. -/
def commissionTribunalFundContributionRequired
    (tribunalExpenseRelatesToProceedingUnderAct : Bool) : Bool :=
  tribunalExpenseRelatesToProceedingUnderAct

def commissionTribunalFundContributionTermsCompliant
    (determinedByGovernment ministerConsultedCommission : Bool) : Bool :=
  determinedByGovernment && ministerConsultedCommission

/-- S-2.1, s. 234. The disclosure rule is subject to s. 160, second paragraph. -/
def occupationalSecretDisclosureOffence
    (revealedManufacturingOrOperatingSecretOrProcess learnedInStatutoryOrRegulatoryFunctions
      disclosurePermittedUnderSection160SecondParagraph : Bool) : Bool :=
  revealedManufacturingOrOperatingSecretOrProcess && learnedInStatutoryOrRegulatoryFunctions &&
    !disclosurePermittedUnderSection160SecondParagraph

/-- S-2.1, s. 235. -/
def occupationalInformationOffence
    (falseDeclaration neglectedOrRefusedRequiredStatutoryOrRegulatoryInformation : Bool) : Bool :=
  falseDeclaration || neglectedOrRefusedRequiredStatutoryOrRegulatoryInformation

/-- S-2.1, s. 236. The decision or order must be under the Act or its regulations. -/
def occupationalGeneralContraventionOffence
    (contravenedActOrRegulation refusedToConformToQualifyingDecisionOrOrder
      incitedNonconformityToQualifyingDecisionOrOrder : Bool) : Bool :=
  contravenedActOrRegulation || refusedToConformToQualifyingDecisionOrOrder ||
    incitedNonconformityToQualifyingDecisionOrOrder

/-- S-2.1, s. 237. An act or omission can supply the underlying conduct. -/
def occupationalSeriousEndangermentOffence
    (actOrOmission directlyAndSeriouslyCompromisesWorkerHealthSafetyOrPhysicalOrMentalIntegrity :
      Bool) : Bool :=
  actOrOmission && directlyAndSeriouslyCompromisesWorkerHealthSafetyOrPhysicalOrMentalIntegrity

inductive OccupationalOffenderKind where
  | naturalPerson | legalPerson
  deriving DecidableEq, Repr

structure OccupationalFineRange where
  minimumDollars : Nat
  maximumDollars : Nat
  deriving DecidableEq, Repr

/-- S-2.1, s. 236. The count is the number of prior offences that qualify.
These base figures are subject to s. 237.1 revalorization. -/
def occupationalGeneralOffenceBaseFine : OccupationalOffenderKind → Nat → OccupationalFineRange
  | .naturalPerson, 0 => ⟨600, 1500⟩
  | .naturalPerson, 1 => ⟨1500, 3000⟩
  | .naturalPerson, _ => ⟨3000, 6000⟩
  | .legalPerson, 0 => ⟨1500, 3000⟩
  | .legalPerson, 1 => ⟨3000, 6000⟩
  | .legalPerson, _ => ⟨6000, 12000⟩

/-- S-2.1, s. 237. These base figures are subject to s. 237.1 revalorization. -/
def occupationalEndangermentBaseFine : OccupationalOffenderKind → Nat → OccupationalFineRange
  | .naturalPerson, 0 => ⟨1500, 3000⟩
  | .naturalPerson, 1 => ⟨3000, 6000⟩
  | .naturalPerson, _ => ⟨6000, 12000⟩
  | .legalPerson, 0 => ⟨15000, 60000⟩
  | .legalPerson, 1 => ⟨30000, 150000⟩
  | .legalPerson, _ => ⟨60000, 300000⟩

/-- S-2.1, s. 237.1. Month and day of the annual adjustment under A-3.001, ss. 119–123. -/
def occupationalFineAnnualRevalorizationDate : Nat × Nat := (1, 1)

inductive OccupationalCorrectiveOrderContent where
  | complianceWithinCourtDeadline | measureCourtConsidersPreventive | other
  deriving DecidableEq, Repr

/-- S-2.1, s. 238. Authority is discretionary on a prosecutor's qualifying application. -/
def courtMayOrderOccupationalCorrection
    (prosecutorApplied convictedUnder236Or237 priorNoticeToDefendant partiesBeforeJudge : Bool)
    (content : OccupationalCorrectiveOrderContent) : Bool :=
  prosecutorApplied && convictedUnder236Or237 && (priorNoticeToDefendant || partiesBeforeJudge) &&
    content != .other

/-- S-2.1, s. 239. Proof about the employer's agent, mandatary or worker is sufficient
unless the employer proves all three rebuttal elements. -/
def occupationalEmployerOffenceEstablishedByAttribution
    (proceedingUnderOffencesChapter employeeAgentOrMandataryOffenceProven
      employerProvedNoKnowledge employerProvedNoConsent employerProvedPreventionMeasures : Bool) :
    Bool :=
  proceedingUnderOffencesChapter && employeeAgentOrMandataryOffenceProven &&
    !(employerProvedNoKnowledge && employerProvedNoConsent && employerProvedPreventionMeasures)

/-- S-2.1, s. 240. -/
def occupationalWorkerReleasedFromResponsibility
    (workerProsecutedUnderActOrRegulation employerFormalInstructionsCausedOffenceProven
      workerObjectedProven : Bool) : Bool :=
  workerProsecutedUnderActOrRegulation && employerFormalInstructionsCausedOffenceProven &&
    workerObjectedProven

/-- S-2.1, s. 241. The participation finding does not depend on prosecution
or conviction of the legal person. -/
def occupationalOrganizationParticipantLiableAsNaturalPerson
    (legalPersonCommittedOffence directorOfficerEmployeeOrAgentOfLegalPerson
      prescribedAuthorizedOrConsentedToUnderlyingActOrOmission : Bool) : Bool :=
  legalPersonCommittedOffence && directorOfficerEmployeeOrAgentOfLegalPerson &&
    prescribedAuthorizedOrConsentedToUnderlyingActOrOmission

/-- S-2.1, s. 242. The association route follows C-25.1, art. 10. -/
def commissionMayInstituteOccupationalPenalProceeding (offenceUnderActProvision : Bool) : Bool :=
  offenceUnderActProvision

def associationMayInstituteOccupationalPenalProceeding
    (offenceUnderActProvision certifiedAssociation meetsPenalProcedureArticle10 : Bool) : Bool :=
  offenceUnderActProvision && certifiedAssociation && meetsPenalProcedureArticle10

end QuebecLaw.OccupationalHealthAndSafety
