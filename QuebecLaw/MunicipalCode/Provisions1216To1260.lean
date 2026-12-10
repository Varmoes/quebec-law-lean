namespace QuebecLaw.MunicipalCode.Provisions1216To1260

/-- Article 938.4, first paragraph. The two kinds of knowing conduct are alternatives. -/
def councilMemberContractingRemediesAvailable
    (councilMember knowinglyBreachedSection48 knowinglyAwardedOrAuthorizedNoncompliantContract :
      Prop) : Prop :=
  councilMember ∧ (knowinglyBreachedSection48 ∨ knowinglyAwardedOrAuthorizedNoncompliantContract)

def councilMemberMayBePersonallyLiable
    (contractingRemedyAvailable municipalitySufferedResultingLossOrDamage : Prop) : Prop :=
  contractingRemedyAvailable ∧ municipalitySufferedResultingLossOrDamage

def disqualificationYears : Nat := 2

/-- Article 938.4, liability extends to municipal officers or employees and knowing parties. -/
def otherPersonWithinSolidaryLiabilityScope
    (municipalOfficerOrEmployee knowinglyPartyToIllegalAct : Prop) : Prop :=
  municipalOfficerOrEmployee ∨ knowinglyPartyToIllegalAct

def ratepayerMayBringProceeding (municipalRatepayer : Prop) : Prop :=
  municipalRatepayer

end QuebecLaw.MunicipalCode.Provisions1216To1260
