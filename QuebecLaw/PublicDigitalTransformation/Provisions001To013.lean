import Std

namespace QuebecLaw.PublicDigitalTransformation.Provisions001To013

/-- T-11.003, s. 1. -/
def digitalTransformationPowers (verifiedApplicableVersion : Prop)
    (exerciseOfStatutoryPower respectsPrivacy respectsTransparency promotesPublicConfidence : Prop) : Prop :=
  verifiedApplicableVersion ∧ (exerciseOfStatutoryPower → respectsPrivacy ∧ respectsTransparency ∧ promotesPublicConfidence)

/-- T-11.003, s. 2. -/
def digitalTransformationDefinitions (verifiedApplicableVersion : Prop)
    (bodyUnderG103Section2 projectDesignatedUnderG103Section163FirstParagraph : Prop) : Prop :=
  verifiedApplicableVersion ∧ (bodyUnderG103Section2 ∧ projectDesignatedUnderG103Section163FirstParagraph)

/-- T-11.003, s. 3. -/
def designatedPublicBodyUseOrRelease (verifiedApplicableVersion : Prop)
    (bodyDesignated holdsPersonalInformation necessaryForGovernmentWideProject orderInEffect : Prop) : Prop :=
  verifiedApplicableVersion ∧ (bodyDesignated ∧ holdsPersonalInformation ∧ necessaryForGovernmentWideProject ∧ orderInEffect)

/-- T-11.003, s. 4. -/
def recipientPurposeAndProtection (verifiedApplicableVersion : Prop)
    (recipientUnderSection3 usesOrReleases solelyForProjectForWhichObtained necessarySecurityMeasuresTaken : Prop) : Prop :=
  verifiedApplicableVersion ∧ (recipientUnderSection3 → (usesOrReleases → solelyForProjectForWhichObtained) ∧ necessarySecurityMeasuresTaken)

/-- T-11.003, s. 5. -/
def externalPrivacyAudit (verifiedApplicableVersion : Prop)
    (seeksCoveredMandateOrContract ministerialExceptionApplies submittedToExternalAudit : Prop) : Prop :=
  verifiedApplicableVersion ∧ (seeksCoveredMandateOrContract → ¬ ministerialExceptionApplies → submittedToExternalAudit)

/-- T-11.003, s. 6. -/
def specialPrivacyRulesForDesignatedUse (verifiedApplicableVersion : Prop)
    (useUnderSection3 highReasonablePrivacyExpectation alreadyProtectedByActOrRegulation prescribedRules publishedInGazette : Prop) (daysFromPrescription : Nat) : Prop :=
  verifiedApplicableVersion ∧ (useUnderSection3 → highReasonablePrivacyExpectation → ¬ alreadyProtectedByActOrRegulation → prescribedRules ∧ publishedInGazette ∧ daysFromPrescription ≤ 15)

/-- T-11.003, s. 7. -/
def designationOrderDuration (verifiedApplicableVersion : Prop)
    (initialYears extensionYears : Nat) : Prop :=
  verifiedApplicableVersion ∧ (initialYears ≤ 5 ∧ extensionYears ≤ 2)

/-- T-11.003, s. 8. -/
def commissionPrivacyOpinionScope (verifiedApplicableVersion : Prop)
    (governmentWideProject draftRegulationOrOrderInvolvingSection3 natureOfRequiredInformationForSection6 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (governmentWideProject ∨ draftRegulationOrOrderInvolvingSection3 ∨ natureOfRequiredInformationForSection6)

/-- T-11.003, s. 9. -/
def projectPrivacyAssessment (verifiedApplicableVersion : Prop)
    (coveredProject appropriateProtectionAtAllStages assessmentAtOutsetAndThroughCompletion assessmentAtEachChange currentStandardsUsedAndArchived copySentToCommission postedOnWebsite : Prop) (daysFromPreparation : Nat) : Prop :=
  verifiedApplicableVersion ∧ (coveredProject → appropriateProtectionAtAllStages ∧ assessmentAtOutsetAndThroughCompletion ∧ assessmentAtEachChange ∧ currentStandardsUsedAndArchived ∧ copySentToCommission ∧ daysFromPreparation ≤ 30 ∧ postedOnWebsite)

/-- T-11.003, s. 10. -/
def projectReports (verifiedApplicableVersion : Prop)
    (responsiblePublicBody annualReportToMinister simultaneousCopyToCommission promptFinalReportToMinister finalReportTabled : Prop) (daysAfterApplicableTablingTrigger : Nat) : Prop :=
  verifiedApplicableVersion ∧ (responsiblePublicBody → annualReportToMinister ∧ simultaneousCopyToCommission ∧ promptFinalReportToMinister ∧ finalReportTabled ∧ daysAfterApplicableTablingTrigger ≤ 30)

/-- T-11.003, s. 11. -/
def governmentDesignationPowerDateLimit (verifiedApplicableVersion : Prop)
    (exerciseDate : Nat) : Prop :=
  verifiedApplicableVersion ∧ (exerciseDate ≤ 20291010)

/-- T-11.003, s. 12. -/
def ministerialAdministration (verifiedApplicableVersion : Prop)
    (ministerOfCybersecurityAndDigitalTechnologyResponsible : Prop) : Prop :=
  verifiedApplicableVersion ∧ (ministerOfCybersecurityAndDigitalTechnologyResponsible)

/-- Section 3. A later date specified in an order displaces the default publication date. -/
def designationOrderCommencement (verifiedApplicableVersion : Prop)
    (gazettePublication : Nat) (laterSpecifiedDate : Option Nat) (commencement : Nat) : Prop :=
  verifiedApplicableVersion ∧ commencement = laterSpecifiedDate.getD gazettePublication ∧
    (∀ specified ∈ laterSpecifiedDate, gazettePublication < specified)

/-- Section 3. An incompatible statutory provision is displaced only if specified in the order. -/
def incompatibleProvisionDisplaced (verifiedApplicableVersion incompatible specificallyMentioned : Prop) :
    Prop :=
  verifiedApplicableVersion ∧ incompatible ∧ specificallyMentioned

/-- Section 7. Dates use consecutive day numbers. Completion shortens the term only when earlier. -/
def designationOrderEnd (verifiedApplicableVersion : Prop)
    (termExpiry : Nat) (allProjectStepsCompleted : Option Nat) (ceasesOn : Nat) : Prop :=
  verifiedApplicableVersion ∧
    ceasesOn = allProjectStepsCompleted.elim termExpiry (fun day => min termExpiry (day + 1))

end QuebecLaw.PublicDigitalTransformation.Provisions001To013
