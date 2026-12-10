namespace QuebecLaw.InuitNaskapiHealthServices.ConstructionRegulation

/-- S-4.2, r. 18, s. 1. The regulation covers qualifying projects, including
an owner's project paid for in whole or part by a future lessee or occupant. -/
def coversProject
    (verifiedApplicableEdition coveredAgencyOrInstitution ownsAndAwardsWork
      futureLesseeOrOccupantPaysCosts assetMaintenance : Prop) : Prop :=
  verifiedApplicableEdition ∧ coveredAgencyOrInstitution ∧
    (ownsAndAwardsWork ∨ futureLesseeOrOccupantPaysCosts) ∧ ¬ assetMaintenance

/-- Section 2. A branch of the definition covers the furnishing and installation
of fixtures when specialized construction workers are required. -/
def fixturesBranchIsConstruction
    (furnishesAndInstallsFixtures requiresSpecializedConstructionWorkers : Prop) : Prop :=
  furnishesAndInstallsFixtures ∧ requiresSpecializedConstructionWorkers

/-- Section 3. Institution projects under Act s. 260 require prior consultation
with the agency followed by submission to the Minister. -/
def section260SubmissionSatisfied (agencyConsultedBeforeSubmission submittedToMinister : Prop) :
    Prop :=
  agencyConsultedBeforeSubmission ∧ submittedToMinister

/-- Section 4. Written approvals and confirmation are required before the
associated steps. Each fact encodes the order of the relevant events. -/
def ministerialProcedureSatisfied
    (approvalBeforeServiceExpenditure approvalBeforeFinalPlans
      confirmationOfSection3AuthorizationBeforeTender : Prop) : Prop :=
  approvalBeforeServiceExpenditure ∧ approvalBeforeFinalPlans ∧
    confirmationOfSection3AuthorizationBeforeTender

/-- Section 5. For a project referred to in s. 3(2), the corresponding agency
procedure applies and specified contracts additionally require ministerial approval. -/
def agencyProcedureSatisfied
    (agencyApprovalsAndConfirmation mixedConstructionAndProfessionalServices
      publicPrivatePartnership ministerApprovedInWriting : Prop) : Prop :=
  agencyApprovalsAndConfirmation ∧
    ((mixedConstructionAndProfessionalServices ∨ publicPrivatePartnership) →
      ministerApprovedInWriting)

end QuebecLaw.InuitNaskapiHealthServices.ConstructionRegulation
