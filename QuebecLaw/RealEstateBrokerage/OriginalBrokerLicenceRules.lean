namespace QuebecLaw.RealEstateBrokerage.OriginalBrokerLicenceRules

/-- Verification of the applicable version is a factual premise. The date is YYYYMMDD. -/
def OriginalVersionApplies (verifiedApplicableVersion : Prop) (date : Nat) : Prop :=
  verifiedApplicableVersion ∧ 20100501 ≤ date

/-- Section 1. Core screening gates, with separate statutory and additional criteria. -/
def BasicBrokerApplicationGate (originalVersionApplies naturalPerson appliesToOrganization
    actRequirementsSatisfied citizenOrPermanentResidentOrWorkPermit : Prop) (age : Nat) : Prop :=
  originalVersionApplies ∧ naturalPerson ∧ appliesToOrganization ∧ actRequirementsSatisfied ∧
    citizenOrPermanentResidentOrWorkPermit ∧ 18 ≤ age

/-- Section 2. A restricted licence requires the section 1 application and a specific exam. -/
def RestrictedLicenceGate (originalVersionApplies sectionOneApplicationCompliant
    relevantRestrictionExamPassed : Prop) : Prop :=
  originalVersionApplies ∧ sectionOneApplicationCompliant ∧ relevantRestrictionExamPassed

/-- Section 3. Property categories covered by the restricted residential licence. -/
def RestrictedResidentialProperty (chieflyResidential vacantResidentialLot
    qualifyingResidentialFraction : Prop) (dwellingCount : Nat) : Prop :=
  (chieflyResidential ∧ dwellingCount < 5) ∨ vacantResidentialLot ∨
    qualifyingResidentialFraction

def ResidentialIntermediationAuthorized (originalVersionApplies residentialRestrictedLicence
    purchaseSaleLeaseOrExchange chieflyResidential vacantResidentialLot
    qualifyingResidentialFraction : Prop) (dwellingCount : Nat) : Prop :=
  originalVersionApplies ∧ residentialRestrictedLicence ∧ purchaseSaleLeaseOrExchange ∧
    RestrictedResidentialProperty chieflyResidential vacantResidentialLot
      qualifyingResidentialFraction dwellingCount

/-- Section 4. The original regulation provides three independent commercial-licence routes. -/
def CommercialLicenceActivityAuthorized (originalVersionApplies commercialRestrictedLicence
    activityUnderOriginalActSection1Paragraphs1To3 activityInvolvesResidentialExclusion
    activityUnderOriginalActSection1Paragraph5 introducesImmovableHypothecLender : Prop) : Prop :=
  originalVersionApplies ∧ commercialRestrictedLicence ∧
    ((activityUnderOriginalActSection1Paragraphs1To3 ∧ ¬ activityInvolvesResidentialExclusion) ∨
      activityUnderOriginalActSection1Paragraph5 ∨ introducesImmovableHypothecLender)

end QuebecLaw.RealEstateBrokerage.OriginalBrokerLicenceRules
