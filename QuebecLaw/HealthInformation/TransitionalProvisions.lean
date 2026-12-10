namespace QuebecLaw.HealthInformation.TransitionalProvisions

inductive LegacyArrangement where
  | disclosureAgreementUnderAccessAct
  | mandateOrContractUnderAccessOrHealthAct
  deriving DecidableEq

def continuationTriggerSection : LegacyArrangement → Nat
  | .disclosureAgreementUnderAccessAct => 82
  | .mandateOrContractUnderAccessOrHealthAct => 77

def continuationEnd (ordinaryExpiry twoYearAnniversary : Nat) : Nat :=
  min ordinaryExpiry twoYearAnniversary

def arrangementContinues (inForceAtTrigger : Prop)
    (triggerDate ordinaryExpiry twoYearAnniversary date : Nat) : Prop :=
  inForceAtTrigger ∧ triggerDate ≤ date ∧ date ≤ continuationEnd ordinaryExpiry twoYearAnniversary

def informationTransferMayBeRequired (continuingMandateOrContract
    producedOrCollectedInPerformance bodyRequestsTransfer : Prop) : Prop :=
  continuingMandateOrContract ∧ producedOrCollectedInPerformance ∧ bodyRequestsTransfer

def legacyProductDeemedCertified (ministerCertifiedOrHomologatedUnderSpecialRulesAtSection93 : Prop) :
    Prop :=
  ministerCertifiedOrHomologatedUnderSpecialRulesAtSection93

def legacySpecialRulesDeemedDefined (madeUnderCitedAuthorities replacedOrRepealed : Prop) :
    Prop :=
  madeUnderCitedAuthorities ∧ ¬ replacedOrRepealed

def governancePolicyAdoptedOnTime (adoptionDate sixMonthAnniversaryOfSection105 : Nat) : Prop :=
  adoptionDate ≤ sixMonthAnniversaryOfSection105

structure CommunicationRegisterEntry where
  recordsNatureOrType : Prop
  identifiesRecipient : Prop
  recordsPurpose : Prop
  recordsJustification : Prop

def transitionalRegisterRequired (section18Commenced section103Commenced
    bodyCommunicatedHeldInformation recipientIsPersonOrQualifyingRelatedPerson : Prop) : Prop :=
  section18Commenced ∧ ¬ section103Commenced ∧ bodyCommunicatedHeldInformation ∧
    ¬ recipientIsPersonOrQualifyingRelatedPerson

def transitionalEntryConforms (entry : CommunicationRegisterEntry) : Prop :=
  entry.recordsNatureOrType ∧ entry.identifiesRecipient ∧ entry.recordsPurpose ∧
    entry.recordsJustification

def transitionalSection18AccessByRegister (section18Commenced section103Commenced : Prop) : Prop :=
  section18Commenced ∧ ¬ section103Commenced

inductive LegacyRegulation where
  | assistedProcreationSection30
  | assistedProcreationSection44
  | healthServicesSection505

def legacyRegulationTriggerSection : LegacyRegulation → Nat
  | .assistedProcreationSection30 => 190
  | .assistedProcreationSection44 => 192
  | .healthServicesSection505 => 249

def legacyRegulationStillApplies (madeUnderCitedAuthority triggerCommenced twoYearsElapsed : Prop) :
    Prop :=
  madeUnderCitedAuthority ∧ (¬ triggerCommenced ∨ ¬ twoYearsElapsed)

def familyPhysicianNameDisclosureRequired (section203Commenced qualifyingInstitutionRequests
    toGuideUserToAppropriateServices : Prop) : Prop :=
  ¬ section203Commenced ∧ qualifyingInstitutionRequests ∧ toGuideUserToAppropriateServices

def formerHealthInformationRulesApply (section220Commenced listedBankOrPrescriptionSystem : Prop) :
    Prop :=
  ¬ section220Commenced ∧ listedBankOrPrescriptionSystem

inductive LegacyForum where
  | superiorCourt | courtOfQuebec | administrativeTribunal

def formerProcedurePreserved (_forum : LegacyForum)
    (broughtUnderFormerSection27 beforeSection238Commencement : Prop) : Prop :=
  broughtUnderFormerSection27 ∧ beforeSection238Commencement

def legacyDecisionMayBeAppealed (formerProcedureApplies
    appealRightUnderFormerProvisionsOrCodeOfCivilProcedure : Prop) : Prop :=
  formerProcedureApplies ∧ appealRightUnderFormerProvisionsOrCodeOfCivilProcedure

def transitionalRegulationAuthorized (consistentWithAct ensuresImplementation
    madeByOneYearAfterSection220Commencement : Prop) : Prop :=
  consistentWithAct ∧ ensuresImplementation ∧ madeByOneYearAfterSection220Commencement

inductive ResponsibleMinister where
  | healthAndSocialServices
  deriving DecidableEq

def administeringMinister : ResponsibleMinister := .healthAndSocialServices

def publicInformationDutySatisfied (informedOfRestrictionRights informedOfRefusalRights
    informedBeforeSections7To9Commence : Prop) : Prop :=
  informedOfRestrictionRights ∧ informedOfRefusalRights ∧ informedBeforeSections7To9Commence

end QuebecLaw.HealthInformation.TransitionalProvisions
