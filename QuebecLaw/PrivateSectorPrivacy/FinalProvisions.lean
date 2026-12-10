namespace QuebecLaw.PrivateSectorPrivacy.FinalProvisions

def privacyActTakesPrecedence (laterAct conflict expressOverride : Prop) : Prop :=
  laterAct ∧ conflict ∧ ¬ expressOverride

inductive ProtectedSource where
  | act | regulation | orderInCouncil | collectiveAgreement | order
  | practice (establishedBefore1994 : Bool)

def sourceProtectedAgainstLimitation : ProtectedSource → Prop
  | .practice before1994 => before1994 = true
  | _ => True

def protectionOrAccessPreserved (source : ProtectedSource) (grantsProtectionOrAccess : Prop) :
    Prop :=
  sourceProtectedAgainstLimitation source ∧ grantsProtectionOrAccess

def commissionMayCoordinate (authorizedByLawToInvestigatePrivacy coordinatesActions : Prop) :
    Prop :=
  authorizedByLawToInvestigatePrivacy ∧ coordinatesActions

def enterpriseDutiesApplyToAssociationOrPartnership
    (associationOrPartnership carriesOnEnterprise holdsMemberOrThirdPartyData : Prop) : Prop :=
  associationOrPartnership ∧ carriesOnEnterprise ∧ holdsMemberOrThirdPartyData

inductive CooperativePurpose where
  | statutorySupplyOfPropertyOrService
  | riskManagement

def treatedAsInternalUnderSection97 (purpose : CooperativePurpose)
    (partiesWithinSupplyGroup partiesWithinRiskGroup informationRelevant : Prop) : Prop :=
  informationRelevant ∧ match purpose with
  | .statutorySupplyOfPropertyOrService => partiesWithinSupplyGroup
  | .riskManagement => partiesWithinRiskGroup

def ministerResponsible (designatedByGovernment : Prop) : Prop :=
  designatedByGovernment

def statementOfObjectRequired (enterpriseHeldFileOnAnotherOnJanuary1_1994 : Prop) : Prop :=
  enterpriseHeldFileOnAnotherOnJanuary1_1994

def statementOfObjectTimely (entryDateYYYYMMDD : Nat) : Prop :=
  entryDateYYYYMMDD < 19950101

def originalEnactmentRepealedAtConsolidation (sectionNumber : Nat)
    (provisionInForceOnSeptember1_1994 consolidationCommenced : Prop) : Prop :=
  provisionInForceOnSeptember1_1994 ∧ consolidationCommenced ∧ sectionNumber ≠ 115

end QuebecLaw.PrivateSectorPrivacy.FinalProvisions
