namespace QuebecLaw.MunicipalOfficerProtection.Provisions001To009

/-- Section 1 combines unhindered exercise of office with participation in public debate. -/
def respectsStatutoryPurposes (promotesMunicipalOffice encouragesCandidates
    supportsRetention protectsUnhinderedOffice preservesPublicDebate : Prop) : Prop :=
  promotesMunicipalOffice ∧ encouragesCandidates ∧ supportsRetention ∧
    protectsUnhinderedOffice ∧ preservesPublicDebate

/-- Section 2 distinguishes local councillors from wardens elected under O-9. -/
def isElectedOfficer (localCouncilMember wardenElectedUnderTerritorialAct : Prop) : Prop :=
  localCouncilMember ∨ wardenElectedUnderTerritorialAct

inductive MunicipalBody
  | localMunicipality | regionalCountyMunicipality | metropolitanCommunity
  | publicTransitAuthority | intermunicipalBoard | kativikRegionalGovernment
  | eeyouIstcheeJamesBayRegionalGovernment

/-- Sections 3 and 8. Democratic expression defeats the hindrance branch. -/
def mayApplyForInjunction (officer targetedDueToOffice abusiveHindrance
    protectedDemocraticExpression unlawfulPrivacyInfringement
    respondentIsOfficerTargetingSameCouncilMember : Prop) : Prop :=
  officer ∧ targetedDueToOffice ∧
    ((abusiveHindrance ∧ ¬ protectedDemocraticExpression) ∨ unlawfulPrivacyInfringement) ∧
    ¬ respondentIsOfficerTargetingSameCouncilMember

/-- Section 4. The fine bounds are inclusive dollar amounts. -/
def sittingDisorderFine (atMunicipalCouncilSitting causesAbusivelyDisruptiveDisorder : Prop)
    (dollars : Nat) : Prop :=
  atMunicipalCouncilSitting ∧ causesAbusivelyDisruptiveDisorder ∧ 50 ≤ dollars ∧ dollars ≤ 500

/-- Section 5. Actual hindrance and reasonable fear are both required. -/
def intimidationFine (hindersOfficerFunctions threatensIntimidatesOrHarasses
    causesReasonableFearForIntegrityOrSafety : Prop) (dollars : Nat) : Prop :=
  hindersOfficerFunctions ∧ threatensIntimidatesOrHarasses ∧
    causesReasonableFearForIntegrityOrSafety ∧ 500 ≤ dollars ∧ dollars ≤ 1500

/-- Section 6. The exemption requires both a refusal and the municipal opinion. -/
def municipalityMustCoverCosts (eligibleOfficerBroughtAction costsReasonable
    noInjunctionGranted municipalityConsidersActionWithoutReasonableCause : Prop) : Prop :=
  eligibleOfficerBroughtAction ∧ costsReasonable ∧
    ¬ (noInjunctionGranted ∧ municipalityConsidersActionWithoutReasonableCause)

/-- Section 7. Apply section 8 separately before instituting proceedings. -/
def territorialProsecutionRequirements (prosecutorIsLocalMunicipality isSection4Or5Offence
    offenceInMunicipality courtHasTerritorialJurisdiction : Prop) : Prop :=
  prosecutorIsLocalMunicipality ∧ isSection4Or5Offence ∧
    offenceInMunicipality ∧ courtHasTerritorialJurisdiction

/-- Section 8. Each proceeding has its own test for a same-council act. -/
def section4ProsecutionBarred (defendantIsElectedOfficer actAtOwnCouncilSitting : Prop) : Prop :=
  defendantIsElectedOfficer ∧ actAtOwnCouncilSitting

def section5ProsecutionBarred (defendantIsElectedOfficer actTargetsSameCouncilMember : Prop) :
    Prop :=
  defendantIsElectedOfficer ∧ actTargetsSameCouncilMember

inductive AdministeringMinister
  | municipalAffairsRegionsAndLandOccupancy

/-- Section 9 records the title used in the archived statute. -/
def administeringMinister : AdministeringMinister :=
  .municipalAffairsRegionsAndLandOccupancy

end QuebecLaw.MunicipalOfficerProtection.Provisions001To009
