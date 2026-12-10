import Std

namespace QuebecLaw.PharmacyAct.LaboratoryAuthorization

/-- Applies to the verified historical regulation before its ordinary replacement
on 25 January 2021. Dates are represented as YYYYMMDD. -/
def historicalRegulationApplies (verifiedHistoricalVersion : Prop) (date : Nat) : Prop :=
  verifiedHistoricalVersion ∧ date < 20210125

/-- Section 1. Institutional and patient context for the historical authorization. -/
def authorizationScope (verifiedHistoricalVersion : Prop) (date : Nat)
    (pharmacistAtCentre drugTherapyMonitoringPurpose admitted registered residing : Prop)
    (institutionChapter : String) : Prop :=
  historicalRegulationApplies verifiedHistoricalVersion date ∧ pharmacistAtCentre ∧
    institutionChapter ∈ ["S-4.2", "S-5"] ∧ drugTherapyMonitoringPurpose ∧
    (admitted ∨ registered ∨ residing)

/-- Section 2. The pharmacist must belong to the relevant institution’s council. -/
def councilMembershipRequirement (verifiedHistoricalVersion : Prop) (date : Nat)
    (memberOfCouncilOfOperatingInstitution : Prop) : Prop :=
  historicalRegulationApplies verifiedHistoricalVersion date ∧
    memberOfCouncilOfOperatingInstitution

/-- Section 3. The absence of an available equivalent analysis must be
verified beforehand. -/
def advanceAvailabilityRequirement (verifiedHistoricalVersion : Prop) (date : Nat)
    (checkedInAdvance equivalentAnalysisAvailable : Prop) : Prop :=
  historicalRegulationApplies verifiedHistoricalVersion date ∧ checkedInAdvance ∧
    ¬ equivalentAnalysisAvailable

/-- Sections 1–3 provide a combined legal authorization gate. -/
def historicalAuthorizationGate (verifiedHistoricalVersion : Prop) (date : Nat)
    (pharmacistAtCentre drugTherapyMonitoringPurpose admitted registered residing
      councilMember checkedInAdvance equivalentAnalysisAvailable : Prop)
    (institutionChapter : String) : Prop :=
  authorizationScope verifiedHistoricalVersion date pharmacistAtCentre
    drugTherapyMonitoringPurpose admitted registered residing institutionChapter ∧
  councilMembershipRequirement verifiedHistoricalVersion date councilMember ∧
  advanceAvailabilityRequirement verifiedHistoricalVersion date checkedInAdvance equivalentAnalysisAvailable

/-- Section 4. The pharmacist must provide the required follow-up. -/
def followUpRequirement (verifiedHistoricalVersion : Prop) (date : Nat)
    (requiredFollowUpProvided : Prop) : Prop :=
  historicalRegulationApplies verifiedHistoricalVersion date ∧ requiredFollowUpProvided

/-- Section 5. Record reasons for the prescription and the follow-up given. -/
def documentationRequirement (verifiedHistoricalVersion : Prop) (date : Nat)
    (reasonsInPatientRecord followUpGivenInPatientRecord : Prop) : Prop :=
  historicalRegulationApplies verifiedHistoricalVersion date ∧
    reasonsInPatientRecord ∧ followUpGivenInPatientRecord

end QuebecLaw.PharmacyAct.LaboratoryAuthorization
