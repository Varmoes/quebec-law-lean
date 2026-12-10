namespace QuebecLaw.WaterGovernance.Provisions033To064

/-- C-6.2, s. 15.10. -/
def programDelegationAvailable
    (section159Program eligibleDelegate ministerialAgreement : Prop) : Prop :=
  section159Program ∧ eligibleDelegate ∧ ministerialAgreement

/-- C-6.2, s. 15.11. -/
def wetlandsProjectPriorAuthorizationExemption
    (restorationOrCreation financedUnderMinistrySection154411 termsSetByAgreement : Prop) : Prop :=
  restorationOrCreation ∧ financedUnderMinistrySection154411 ∧ termsSetByAgreement

/-- C-6.2, s. 16. -/
def mayDevelopWaterInformationSystemWithPartner
    (eligibleWaterSectorPartner invited requested : Prop) : Prop :=
  eligibleWaterSectorPartner ∧ (invited ∨ requested)

/-- C-6.2, s. 17. -/
def waterReportPublicationTimely (daysSinceSentToMinister : Nat) : Prop :=
  daysSinceSentToMinister ≤ 30

/-- C-6.2, s. 17.1. -/
def wetlandDisclosureCore
    (municipalInterventionsPublished adverseEffectSurfaceReportPublished fundedProjectDetailsPublished : Prop) : Prop :=
  municipalInterventionsPublished ∧
    adverseEffectSurfaceReportPublished ∧ fundedProjectDetailsPublished

/-- C-6.2, s. 17.2. -/
def administrationReportCore
    (regionalImplementation reviewedUseOfFunds websitePublication : Prop) : Prop :=
  regionalImplementation ∧ reviewedUseOfFunds ∧ websitePublication

/-- C-6.2, s. 33. -/
def legacyAuthorizationDeemedUnder3175
    (ministerIssuedBeforeCutoff coveredEnvironmentAuthorization : Prop) : Prop :=
  ministerIssuedBeforeCutoff ∧ coveredEnvironmentAuthorization

/-- C-6.2, s. 34. -/
def legacyMunicipalWithdrawalCanContinue
    (lawfulOnCutoff noPriorAuthorization municipalWaterworksOperatedByMunicipality increased : Prop) : Prop :=
  lawfulOnCutoff ∧ noPriorAuthorization ∧ municipalWaterworksOperatedByMunicipality ∧ ¬ increased

/-- C-6.2, s. 35. -/
def legacyRenewalRegulationTimely (regulationMadeByAugust142019 : Prop) : Prop :=
  regulationMadeByAugust142019

/-- C-6.2, s. 36. -/
def section11532PenaltyCrossReference (section34Contravention : Prop) : Prop :=
  section34Contravention

/-- C-6.2, s. 37. -/
def waterWithdrawalEnforcementCrossReference
    (section34Contravention regulationUnder35Contravened : Prop) : Prop :=
  section34Contravention ∨ regulationUnder35Contravened

/-- C-6.2, s. 38. -/
def noStateCompensationForShortenedWithdrawal
    (applicationOfSection33Or34 reducedWithdrawalDuration : Prop) : Prop :=
  applicationOfSection33Or34 ∧ reducedWithdrawalDuration

/-- C-6.2, s. 39. -/
def coversStateEntity (government department stateMandataryBody : Prop) : Prop :=
  government ∨ department ∨ stateMandataryBody

/-- C-6.2, s. 40. -/
def administratorUnderWaterAct (isStatutorilyResponsibleEnvironmentMinister : Prop) : Prop :=
  isStatutorilyResponsibleEnvironmentMinister

end QuebecLaw.WaterGovernance.Provisions033To064
