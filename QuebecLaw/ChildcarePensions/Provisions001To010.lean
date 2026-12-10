namespace QuebecLaw.ChildcarePensions.Provisions001To010

/-- Verify that the archived legislative rule applies to the legal date and facts. -/
structure Context where
  sectionApplies : Nat → Prop

/-- Section 1. Classes of employer whose employees may be covered. -/
inductive EmployerClass
  | childcareCentrePermitHolder
  | subsidizedDayCarePermitHolder
  | associationRepresentingCoveredPermitHolders
  | accreditedCoordinatingOffice

/-- Permit issuance, subsidy and accreditation facts are classified before applying this rule. -/
def ministerMayParticipate (c : Context) (_employer : EmployerClass)
    (qualifyingSupplementalPensionPlan : Prop) : Prop :=
  c.sectionApplies 1 ∧ qualifyingSupplementalPensionPlan

/-- Section 2. Mandatory adhesion applies to the specified permit holders and accredited offices. -/
def mandatoryAdhesion (c : Context) (employer : EmployerClass) (excludedByPlan : Prop)
    (planEstablishmentDay permitOrAccreditationDay adhesionStartDay : Nat) : Prop :=
  c.sectionApplies 2 ∧ employer ≠ .associationRepresentingCoveredPermitHolders ∧
    ¬ excludedByPlan ∧ adhesionStartDay = max planEstablishmentDay permitOrAccreditationDay

/-- Section 2. Representing associations can join voluntarily. -/
def voluntaryAssociationAdhesion (c : Context) (representsCoveredPermitHolders : Prop) : Prop :=
  c.sectionApplies 2 ∧ representsCoveredPermitHolders

/-- Section 2. The named provider, assistant and employee classes cannot join as parties. -/
def excludedProviderParty (c : Context) (recognizedProvider assistsRecognizedProvider
    employedByRecognizedProvider : Prop) : Prop :=
  c.sectionApplies 2 ∧
    (recognizedProvider ∨ assistsRecognizedProvider ∨ employedByRecognizedProvider)

/-- Section 3. The first paragraph authorizes a subsidy to each verified section 1 employer
class from a dedicated annual appropriation for establishment or maintenance. -/
def establishmentOrMaintenanceSubsidy (c : Context) (_recipient : EmployerClass)
    (annualAppropriation establishmentOrMaintenancePurpose : Prop) : Prop :=
  c.sectionApplies 3 ∧ annualAppropriation ∧ establishmentOrMaintenancePurpose

/-- Section 4. The three authorized institutional roles for limited-purpose disclosures. -/
inductive InstitutionalRole
  | minister
  | planParty
  | administrator
  deriving DecidableEq

/-- Personal information may be sent between different authorized roles for plan or subsidy
administration without the affected person's consent. -/
def authorizedPersonalInformationDisclosure (c : Context) (sender recipient : InstitutionalRole)
    (necessaryForPlanOrSubsidyAdministration : Prop) : Prop :=
  c.sectionApplies 4 ∧ sender ≠ recipient ∧ necessaryForPlanOrSubsidyAdministration

/-- Section 5. Each statutory reporting step has its own 30-day window. -/
def reportAndPublicationWithinWindows (c : Context) (qualifyingSection119Report : Prop)
    (transmissionToRetraiteQuebecDay committeeTransmissionDay ministerReceiptDay
      publicationDay : Nat) : Prop :=
  c.sectionApplies 5 ∧ qualifyingSection119Report ∧
    transmissionToRetraiteQuebecDay ≤ committeeTransmissionDay ∧
    committeeTransmissionDay ≤ transmissionToRetraiteQuebecDay + 30 ∧
    committeeTransmissionDay ≤ ministerReceiptDay ∧
    ministerReceiptDay ≤ publicationDay ∧ publicationDay ≤ ministerReceiptDay + 30

/-- Section 6. The plan must be submitted for approval before entry into force. -/
def initialApprovalSubmission (c : Context) (submittedForMinisterApproval : Prop)
    (submissionDay effectiveDay : Nat) : Prop :=
  c.sectionApplies 6 ∧ submittedForMinisterApproval ∧ submissionDay < effectiveDay

/-- Section 6. Amendment and termination notices need ministerial authorization. -/
def authorizationOfPlanChange (c : Context) (amendmentOrTerminationNotice authorized : Prop) :
    Prop :=
  c.sectionApplies 6 ∧ amendmentOrTerminationNotice ∧ authorized

/-- Section 7. Authority to enter agreements conducive to the statute's objects. -/
def agreementAuthority (c : Context) (personPartnershipOrAssociation advancesStatutoryObjects :
    Prop) : Prop :=
  c.sectionApplies 7 ∧ personPartnershipOrAssociation ∧ advancesStatutoryObjects

/-- Section 8. The qualifying regulation must expressly provide for its earlier effect. -/
def retroactiveRegulation (c : Context)
    (qualifyingR151Section2SecondParagraphRegulation expresslyRetroactive : Prop)
    (earlierEffectDay commencementDay : Nat) : Prop :=
  c.sectionApplies 8 ∧ qualifyingR151Section2SecondParagraphRegulation ∧
    expresslyRetroactive ∧ earlierEffectDay < commencementDay

/-- Section 9. Allocation of administrative responsibility in the archived text. -/
def ministerResponsible (c : Context) (ministerOfFamiliesSeniorsAndStatusOfWomen : Prop) : Prop :=
  c.sectionApplies 9 ∧ ministerOfFamiliesSeniorsAndStatusOfWomen

end QuebecLaw.ChildcarePensions.Provisions001To010
