namespace QuebecLaw.MunicipalAidProhibition.Provisions001To003

/-- Section 1. Direct or indirect municipal aid to a non-excluded industrial or commercial
    establishment falls within the prohibition unless provided in the manner authorized
    under the Act respecting municipal industrial immovables. -/
def aidProhibited (municipalAid industrialOrCommercial nonprofitBody
    compliantIndustrialImmovablesRoute : Prop) : Prop :=
  municipalAid ∧ industrialOrCommercial ∧ ¬ nonprofitBody ∧
    ¬ compliantIndustrialImmovablesRoute

/-- Section 1. The listed means illustrate the prohibition. The list is non-exhaustive. -/
inductive ListedAid where
  | sharesInPurposeCreatedBusinessCorporation
  | moneyOrSecurityGivenOrLent
  | useOrOwnershipOfImmovable
  | borrowingGuarantee
  | taxExemption

/-- Section 2. The statute confers standing on a ratepayer, an interested person
    or the statutory Minister. -/
def hasStatutoryStanding (ratepayer interestedPerson statutoryMinister : Prop) : Prop :=
  ratepayer ∨ interestedPerson ∨ statutoryMinister

/-- Section 2. The municipal council measure must violate section 1, and the
    municipality is the defendant in the action to quash. -/
def quashingActionGate (councilBylawOrResolution violatesSection1
    actionAgainstMunicipality claimantHasStanding : Prop) : Prop :=
  councilBylawOrResolution ∧ violatesSection1 ∧ actionAgainstMunicipality ∧ claimantHasStanding

end QuebecLaw.MunicipalAidProhibition.Provisions001To003
