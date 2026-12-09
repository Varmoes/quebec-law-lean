namespace QuebecLaw.ConstructionLabour

/-- Section 15. Commission regulations cover internal management or execution of its mandate
and are submitted for Government approval. -/
def commissionRegulationRequirements (internalManagement executesMandate submittedForApproval :
    Prop) : Prop :=
  (internalManagement ∨ executesMandate) ∧ submittedForApproval

/-- Section 15.0.1. An approved ministerial directive takes effect on its approval day. -/
def directiveInForce (approvalDay : Option Nat) (currentDay : Nat) : Prop :=
  ∃ day, approvalDay = some day ∧ day ≤ currentDay

def directiveTablingDeadline (approvalDay : Nat) (resumptionIfAssemblyNotSitting : Option Nat) :
    Nat :=
  resumptionIfAssemblyNotSitting.getD approvalDay + 15

/-- Sections 15.0.2–15.0.3. Government sets the requirements and approves the plan before
the Minister tables it. -/
structure CommissionStrategicPlan where
  governmentFormContentAndScheduleMet : Prop
  objectivesAndDirections : Prop
  targetedResults : Prop
  indicators : Prop
  otherMinisterialElements : Prop

def CommissionStrategicPlan.contentComplies (plan : CommissionStrategicPlan) : Prop :=
  plan.governmentFormContentAndScheduleMet ∧ plan.objectivesAndDirections ∧
    plan.targetedResults ∧ plan.indicators ∧ plan.otherMinisterialElements

def strategicPlanApprovalAndTabling
    (submittedToGovernment approved tabledAfterApprovalByMinister : Prop) : Prop :=
  submittedToGovernment ∧ approved ∧ tabledAfterApprovalByMinister

/-- Sections 15.1–15.2. The independent unit is established within the Commission. -/
def independentAuditTeamMandate (withinCommission independent : Prop) : Prop :=
  withinCommission ∧ independent

def constructionAuditWithinMandate (inConstruction coordinatedBySection8AuditCommissioners :
    Prop) : Prop :=
  inConstruction ∧ coordinatedBySection8AuditCommissioners

/-- Section 15.3. Audit personnel work exclusively for the team and may use these powers. -/
inductive IndependentAuditPower where
  | section7
  | section7_1
  | section7_3
  | section81e
  | section81f
  | section81_0_1
  deriving DecidableEq, Repr

def auditTeamAssignmentComplies (commissionPersonnel assigned exclusivelyPerformsTeamFunctions :
    Prop) : Prop :=
  commissionPersonnel ∧ assigned ∧ exclusivelyPerformsTeamFunctions

/-- Section 15.4. Delegation may be partial or complete. The CEO's reporting line is exclusive. -/
def auditTeamDelegationAllowed (byPresidentAndCEO toCommissionStaff : Prop) : Prop :=
  byPresidentAndCEO ∧ toCommissionStaff

def auditTeamAdministrationReportingComplies (reportsToAntiCorruptionCommissioner
    reportsToAnyoneElse : Prop) : Prop :=
  reportsToAntiCorruptionCommissioner ∧ ¬ reportsToAnyoneElse

/-- Sections 15.5–15.6. Four parties and confidentiality and cooperation measures are required. -/
structure IndependentAuditAgreement where
  publicSecurityMinisterParty : Prop
  labourMinisterParty : Prop
  antiCorruptionCommissionerParty : Prop
  commissionParty : Prop
  confidentialWithinCommissionIncludingBoard : Prop
  specifiesNonTeamStaffCooperation : Prop

def IndependentAuditAgreement.complies (agreement : IndependentAuditAgreement) : Prop :=
  agreement.publicSecurityMinisterParty ∧ agreement.labourMinisterParty ∧
    agreement.antiCorruptionCommissionerParty ∧ agreement.commissionParty ∧
    agreement.confidentialWithinCommissionIncludingBoard ∧
    agreement.specifiesNonTeamStaffCooperation

def independentAuditCostCharge (teamActivityExpense chargedToAntiCorruptionAppropriations
    agreementTermsMet : Prop) : Prop :=
  teamActivityExpense ∧ chargedToAntiCorruptionAppropriations ∧ agreementTermsMet

/-- Section 15.7. This presumption is confined to statutory knowledge-triggered prescription.
Notice by a qualifying Associate Commissioner defeats the presumption. -/
def presumedCommissionIgnorance (knowledgeTriggeredPrescription factKnownToTeamMember
    informedBySection8AuditCommissioner : Prop) : Prop :=
  knowledgeTriggeredPrescription ∧ factKnownToTeamMember ∧ ¬ informedBySection8AuditCommissioner

/-- Sections 18.1–18.2. The Minister establishes the committee. -/
def trainingCommitteeEstablished (formedByMinister : Prop) : Prop :=
  formedByMinister

def trainingCommitteeFunctions (advisesOnTrainingWithIndustryNeeds
    proposesWorkforceSkillsDevelopmentWithMandatoryParticipation determinesTrainingFundRules :
    Prop) : Prop :=
  advisesOnTrainingWithIndustryNeeds ∧
    proposesWorkforceSkillsDevelopmentWithMandatoryParticipation ∧ determinesTrainingFundRules

/-- Sections 18.3–18.4. Designation facts record the statutory allocations, including the
joint appointment by both section 1(c.1) corporations. -/
def trainingCommitteeSize : Nat := 12

structure TrainingCommitteeDesignations where
  chairDesignatedByPresidentAndCEOFromPersonnel : Prop
  employerAndContractorAssociationSeatsFilled : Prop
  corporationsShareSingleAppointment : Prop
  educationMinisterDesignatedOne : Prop
  representativeAssociationSeatCount : Nat
  representativeAssociationsEachDesignatedOne : Prop
  anyRemainingSeatsFilledInTurnByRepresentativeness : Prop

def TrainingCommitteeDesignations.complies (d : TrainingCommitteeDesignations) : Prop :=
  d.chairDesignatedByPresidentAndCEOFromPersonnel ∧ d.employerAndContractorAssociationSeatsFilled ∧
    d.corporationsShareSingleAppointment ∧ d.educationMinisterDesignatedOne ∧
    d.representativeAssociationSeatCount = 5 ∧ d.representativeAssociationsEachDesignatedOne ∧
    d.anyRemainingSeatsFilledInTurnByRepresentativeness

/-- Sections 18.5–18.8. Initial notice and replacement notice have distinct predicates. -/
def substituteAttendanceAllowed (designated memberAbsent : Prop) : Prop :=
  designated ∧ memberAbsent

def initialTrainingCommitteeNoticeTimely (certificate issuedNotice : Nat) : Prop :=
  certificate ≤ issuedNotice ∧ issuedNotice ≤ certificate + 30

def trainingCommitteeAppointeeRemainsInOffice (replaced reappointed : Prop) : Prop :=
  ¬ replaced ∧ ¬ reappointed

def replacementTrainingCommitteeNoticeComplies (sentByOriginalDesignator sentToMinister
    namesReplacement : Prop) : Prop :=
  sentByOriginalDesignator ∧ sentToMinister ∧ namesReplacement

/-- Sections 18.9–18.10. The chair counts toward quorum and has no vote. The eligible
denominator is supplied separately to make the majority computation explicit. -/
def trainingCommitteeQuorum (chairPresent : Prop) (employerAndContractor representative : Nat) :
    Prop :=
  chairPresent ∧ 3 ≤ employerAndContractor ∧ 3 ≤ representative

def trainingCommitteeVoteValid (eligibleMembers approvals : Nat) (chairVoted : Prop) : Prop :=
  ¬ chairVoted ∧ approvals ≤ eligibleMembers ∧ eligibleMembers < 2 * approvals

/-- Sections 18.10.1–18.11. Fund-rule decisions bind the Commission. -/
def trainingFundDecisionBindsCommission (committeeDecision concernsGeneralRules
    fundAdministeredByCommission : Prop) : Prop :=
  committeeDecision ∧ concernsGeneralRules ∧ fundAdministeredByCommission

def trainingMinutesComply (preparedByCommissionStaff : Prop) : Prop :=
  preparedByCommissionStaff

/-- Section 18.12. Provincial or regional subcommittees can include nonmembers. -/
def trainingInternalRuleApproval (approvedByCommission : Prop) : Prop :=
  approvedByCommission

def trainingSubcommitteeAllowed (provincialOrRegional tradeOccupationOrIndustrySector :
    Prop) : Prop :=
  provincialOrRegional ∧ tradeOccupationOrIndustrySector

/-- Section 18.13. The chair is excepted from the member employment prohibition. -/
def prohibitedTrainingMemberEmployment (member chair remuneratedByCommission : Prop) : Prop :=
  member ∧ ¬ chair ∧ remuneratedByCommission

/-- Section 18.14, including subcommittee members by section 18.12. -/
def trainingCommitteeRemunerationAllowed (governmentExceptionAndTermsApply : Prop) : Prop :=
  governmentExceptionAndTermsApply

def trainingCommitteeReimbursementDue (expensesIncurredPerformingDuties governmentTermsMet :
    Prop) : Prop :=
  expensesIncurredPerformingDuties ∧ governmentTermsMet

def trainingCommitteeCostsAreCommissionCharge (sumsRequiredUnderSection18_14 : Prop) : Prop :=
  sumsRequiredUnderSection18_14

end QuebecLaw.ConstructionLabour
