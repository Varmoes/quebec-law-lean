import Std

namespace QuebecLaw.InuitNaskapiHealthServices.PermitsRegulation

inductive TextReading where
  | frenchExpressWording
  | englishExpressWording
  deriving DecidableEq, Repr

structure ConvictionRelief where
  rehabilitation : Prop
  pardon : Prop

/-- The caller verifies the archived edition and territorial or historical applicability.
The histories supply offences within the legally relevant three- and five-year lookbacks. -/
structure PermitHistory where
  recentActOrRegulationConviction : Prop
  recentActivityRelatedIndictableConvictions : List ConvictionRelief

/-- The French text expressly allows rehabilitation or pardon. The English text
expressly mentions pardon. Each qualifying conviction is assessed separately. -/
def convictionGate (reading : TextReading) (history : PermitHistory) : Prop :=
  ¬ history.recentActOrRegulationConviction ∧
    ∀ relief ∈ history.recentActivityRelatedIndictableConvictions,
      relief.pardon ∨ (reading = .frenchExpressWording ∧ relief.rehabilitation)

structure CentreInsurance where
  dollarsPerClaim : Nat
  coversLiabilityForFaultOrNegligenceInOperatingCentre : Prop
  commitsToMaintainForEntirePermit : Prop

def centreInsuranceComplies (insurance : CentreInsurance) : Prop :=
  1000000 ≤ insurance.dollarsPerClaim ∧
    insurance.coversLiabilityForFaultOrNegligenceInOperatingCentre ∧
    insurance.commitsToMaintainForEntirePermit

/-- Section 1, first paragraph. A recent permit event is a revocation or
non-renewal under section 446 or 446.1 in the three-year lookback. -/
def individualRequirements (verifiedApplicableVersionAndTerritory : Prop)
    (reading : TextReading) (solvent recentPermitEvent : Prop) (history : PermitHistory) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ solvent ∧ ¬ recentPermitEvent ∧
    convictionGate reading history

/-- Section 1, second paragraph. Additional conditions for a physician seeking
a specialized medical centre permit. -/
def individualCentreRequirements (verifiedApplicableVersionAndTerritory : Prop)
    (physician recentRestrictionSuspensionOrTemporaryRemoval : Prop)
    (insurance : CentreInsurance) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ physician ∧
    ¬ recentRestrictionSuspensionOrTemporaryRemoval ∧ centreInsuranceComplies insurance

/-- Section 2. The physician must provide the Collège membership number
and proof of the required insurance. -/
def physicianCentreEvidence (verifiedApplicableVersionAndTerritory : Prop)
    (collegeMembershipNumberProvided requiredInsuranceProven : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ collegeMembershipNumberProvided ∧ requiredInsuranceProven

structure EntityDirectorHistory where
  convictionHistory : PermitHistory
  recentForfeitureUnder498Paragraph2 : Prop

/-- Section 3, first paragraph. Conviction tests cover the applicant
and each of its directors. -/
def entityRequirements (verifiedApplicableVersionAndTerritory : Prop)
    (reading : TextReading) (solvent recentPermitEvent : Prop)
    (entity : PermitHistory) (directors : List EntityDirectorHistory) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ solvent ∧ ¬ recentPermitEvent ∧
    convictionGate reading entity ∧
    ∀ director ∈ directors,
      convictionGate reading director.convictionHistory ∧ ¬ director.recentForfeitureUnder498Paragraph2

/-- Section 3, second paragraph. The three-year physician history test
covers physicians on the relevant directors’ or internal management board. -/
def entityCentreRequirements (verifiedApplicableVersionAndTerritory : Prop)
    (anyBoardPhysicianWithRecentRestrictionSuspensionOrTemporaryRemoval : Prop)
    (insurance : CentreInsurance) : Prop :=
  verifiedApplicableVersionAndTerritory ∧
    ¬ anyBoardPhysicianWithRecentRestrictionSuspensionOrTemporaryRemoval ∧ centreInsuranceComplies insurance

/-- Section 4. The expanded disclosures apply if the entity seeks a
specialized medical centre permit. -/
def entityApplicationEvidence (verifiedApplicableVersionAndTerritory centreApplication : Prop)
    (authorizingResolution constitutingActOrPartnershipContract shareholderOrPartnerDetails
      boardMemberDetails physicianCollegeNumbers requiredInsuranceProven : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ authorizingResolution ∧ constitutingActOrPartnershipContract ∧
    (centreApplication →
      shareholderOrPartnerDetails ∧ boardMemberDetails ∧ physicianCollegeNumbers ∧ requiredInsuranceProven)

/-- Section 5. Each document may be supplied anew or certified still complete
and accurate if previously given to the Minister. -/
structure RenewalEvidence where
  supplied : Prop
  previouslyGivenToMinister : Prop
  certifiedStillCompleteAndAccurate : Prop

def centreRenewalRequirements (verifiedApplicableVersionAndTerritory applicableSubstantiveConditions
    applicableInformationProvided : Prop) (atLeastSixCalendarMonthsBeforeExpiry : Prop)
    (documents : List RenewalEvidence) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ atLeastSixCalendarMonthsBeforeExpiry ∧
    applicableSubstantiveConditions ∧ applicableInformationProvided ∧
    ∀ document ∈ documents, document.supplied ∨
      (document.previouslyGivenToMinister ∧ document.certifiedStillCompleteAndAccurate)

/-- Section 6. The application includes a written commitment to public display. -/
def postingUndertaking (verifiedApplicableVersionAndTerritory
    writtenUndertakingSubmittedWithApplication promisesOngoingPublicDisplay : Prop) : Prop :=
  verifiedApplicableVersionAndTerritory ∧ writtenUndertakingSubmittedWithApplication ∧
    promisesOngoingPublicDisplay

end QuebecLaw.InuitNaskapiHealthServices.PermitsRegulation
