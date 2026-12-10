import Std

namespace QuebecLaw.CivilServiceAct1978.Provisions077To152

/-- Applicability must be established for the event independently of the archive date. -/
structure Applicability where
  verifiedHistoricalTextForEvent : Prop
  verifiedHistoricalApplicabilityOrSaving : Prop

def Applicability.verified (a : Applicability) : Prop :=
  a.verifiedHistoricalTextForEvent ∧ a.verifiedHistoricalApplicabilityOrSaving

/-- Section 132. Pending matters continue before a verified competent successor, except a begun section 61 inquiry remains before its original delegate. -/
def continuePendingMatter (a : Applicability) (pendingBeforeFormerCommission existingSection61DelegateInquiry continuesBeforeSameDelegate successorWithStatutoryJurisdiction : Prop) : Prop :=
  a.verified ∧ (pendingBeforeFormerCommission ∧ ((existingSection61DelegateInquiry ∧ continuesBeforeSameDelegate) ∨ (¬ existingSection61DelegateInquiry ∧ successorWithStatutoryJurisdiction)))

/-- Section 136. New Commission becomes party without continuance of suit if former Commission was party on March 31, 1979. -/
def commissionSubstitutedAsParty (a : Applicability) (formerCommissionPartyOnMarch31_1979 : Prop) : Prop :=
  a.verified ∧ (formerCommissionPartyOnMarch31_1979)

/-- Section 138. Regulations and decisions under the 1965 Act continue to the extent consistent until repeal, replacement or amendment. -/
def olderRulesPreserved (a : Applicability) (under1965CivilServiceAct consistent repealed replacedOrAmended : Prop) : Prop :=
  a.verified ∧ (under1965CivilServiceAct ∧ consistent ∧ ¬ repealed ∧ ¬ replacedOrAmended)

/-- Section 139. Existing eligible lists remain valid and are used as determined by the Office. -/
def eligibleListContinues (a : Applicability) (eligibleListPreviouslyInForce useDeterminedByOffice : Prop) : Prop :=
  a.verified ∧ (eligibleListPreviouslyInForce ∧ useDeterminedByOffice)

/-- Section 140. References to former section 61 map to section 87 or 97 as independently verified. -/
def oldSection61Reference (a : Applicability) (correspondingSection : Nat) (documentRefersToOld61 matchingProcedureVerified : Prop) : Prop :=
  a.verified ∧ (documentRefersToOld61 ∧ matchingProcedureVerified ∧ (correspondingSection = 87 ∨ correspondingSection = 97))

/-- Section 141. Transfer of former Commission appropriations to destination determined by Government. Models only destinations common to both texts. -/
def transferFormerCommissionAppropriation (a : Applicability) (appropriatedForFormerCommission destinationWithinSharedText governmentDeterminedDestination : Prop) : Prop :=
  a.verified ∧ (appropriatedForFormerCommission ∧ destinationWithinSharedText ∧ governmentDeterminedDestination)

/-- Section 142. Use Consolidated Revenue Fund for 1978/1979 and annual parliamentary grants in subsequent fiscal years. -/
def transitionFunding (a : Applicability) (fiscalYear1978_1979 laterFiscalYear consolidatedRevenueFund parliamentAnnualGrant : Prop) : Prop :=
  a.verified ∧ ((fiscalYear1978_1979 ∧ consolidatedRevenueFund) ∨ (laterFiscalYear ∧ parliamentAnnualGrant))

/-- Section 143. Minister of Civil Service responsible for applying Act. -/
def ministerAdministers (a : Applicability) (ministerOfCivilService : Prop) : Prop :=
  a.verified ∧ (ministerOfCivilService)

end QuebecLaw.CivilServiceAct1978.Provisions077To152
