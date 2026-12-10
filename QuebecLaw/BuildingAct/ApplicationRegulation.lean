namespace QuebecLaw.BuildingAct.ApplicationRegulation

inductive FirmForm where
  | legalPerson
  | soleProprietorshipOrCoveredPartnership
  | other

/-- B-1.1, r. 1, s. 3.1. Registration inputs count completed years of qualifying registration
that continues at the assessment date. -/
def ontarioContractorSkillsExemption
    (verifiedEditionApplicability ontarioDomicile proofSatisfactory licenceFieldMatches : Prop)
    (form : FirmForm) (tarionYears qualifyingOntarioRegistryYears : Nat) : Prop :=
  verifiedEditionApplicability ∧ ontarioDomicile ∧ proofSatisfactory ∧ licenceFieldMatches ∧
    (3 ≤ tarionYears ∨
      ((form = .legalPerson ∨ form = .soleProprietorshipOrCoveredPartnership) ∧
        5 ≤ qualifyingOntarioRegistryYears))

inductive NewBrunswickSubclassKind where
  | plumbingOrElectrical
  | specifiedHeating
  | other

/-- B-1.1, r. 1, s. 3.1.0.1. Licence and work categories are classified facts.
The input durations represent periods that qualify at the assessment date. -/
def newBrunswickContractorSkillsExemption
    (verifiedEditionApplicability newBrunswickDomicile writtenCommissionConfirmation
      licenceFieldMatches : Prop)
    (subclassKind : NewBrunswickSubclassKind)
    (commissionRegistrationYears matchingLicenceYears matchingWorkYears : Nat) : Prop :=
  verifiedEditionApplicability ∧ newBrunswickDomicile ∧ writtenCommissionConfirmation ∧
    licenceFieldMatches ∧ 5 ≤ commissionRegistrationYears ∧
    match subclassKind with
    | .plumbingOrElectrical => 5 ≤ matchingLicenceYears
    | .specifiedHeating => 5 ≤ matchingWorkYears
    | .other => True

/-- B-1.1, r. 1, s. 3.1.1. The agreement gate incorporates the applicable provincial condition. -/
def unsuccessfulTenderReimbursementRequired
    (verifiedEditionApplicability eligibleProvinceAndAgreement tenderRejected
      conformingTerminationRequestReceived : Prop) (daysFromRejectionNotice : Nat) : Prop :=
  verifiedEditionApplicability ∧ eligibleProvinceAndAgreement ∧ tenderRejected ∧
    conformingTerminationRequestReceived ∧ daysFromRejectionNotice ≤ 15

/-- B-1.1, r. 1, s. 3.1.1. The reimbursement clock starts upon receipt of the qualifying document. -/
def tenderReimbursementTimely
    (verifiedEditionApplicability reimbursementMade : Prop)
    (daysFromReceiptOfConformingRequest : Nat) : Prop :=
  verifiedEditionApplicability ∧ reimbursementMade ∧
    daysFromReceiptOfConformingRequest ≤ 15

/-- B-1.1, r. 1, s. 3.2. Registration must continue and be classified under the route for the
applicable firm form. -/
def newfoundlandOrLabradorContractorSkillsExemption
    (verifiedEditionApplicability coveredDomicile proofSatisfactory licenceFieldMatches : Prop)
    (form : FirmForm) (qualifyingRegistryYears : Nat) : Prop :=
  verifiedEditionApplicability ∧ coveredDomicile ∧ proofSatisfactory ∧ licenceFieldMatches ∧
    (form = .legalPerson ∨ form = .soleProprietorshipOrCoveredPartnership) ∧
    5 ≤ qualifyingRegistryYears

/-- B-1.1, r. 1, s. 3.3.0.2. Classification of equipment and approval remains a legal input. -/
def petroleumInstallationCertificateExemption
    (verifiedEditionApplicability ownsCoveredInstallation includesHighRiskEquipment
      holdsQualifyingTransitionalApproval : Prop) : Prop :=
  verifiedEditionApplicability ∧ ownsCoveredInstallation ∧ includesHighRiskEquipment ∧
    holdsQualifyingTransitionalApproval

/-- B-1.1, r. 1, s. 3.4(7). The Construction Code and CSA reference classify the facility. -/
def coveredRopewayOrConveyorIsForPublicUse
    (verifiedEditionApplicability withinReferencedRopewayOrConveyorCategory : Prop) : Prop :=
  verifiedEditionApplicability ∧ withinReferencedRopewayOrConveyorCategory

/-- B-1.1, r. 1, s. 3.5. The Chapters II and III regulations also bind the listed State actors. -/
def stateActorBoundByBuildingActChapters
    (verifiedEditionApplicability governmentDepartmentOrStateMandatary
      requirementUnderChapterTwoOrThree : Prop) : Prop :=
  verifiedEditionApplicability ∧ governmentDepartmentOrStateMandatary ∧
    requirementUnderChapterTwoOrThree

end QuebecLaw.BuildingAct.ApplicationRegulation
