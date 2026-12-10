namespace QuebecLaw.BuildingAct.Provisions327To407

/-- Verify the statutory edition, commencement and case-specific applicability. -/
structure Context where
  sectionApplies : String → Prop

inductive ConvictionHistory
  | first
  | second
  | subsequent

def fineInBounds (fine : Nat) (bounds : Nat × Nat) : Prop :=
  bounds.1 ≤ fine ∧ fine ≤ bounds.2

private def multiplyBounds (history : ConvictionHistory) (bounds : Nat × Nat) : Nat × Nat :=
  let factor := match history with
    | .first => 1
    | .second => 2
    | .subsequent => 3
  (factor * bounds.1, factor * bounds.2)

private def standardFineBounds (individual : Bool) : Nat × Nat :=
  if individual then (7051, 35244) else (21148, 105734)

private def seriousFineBounds (individual : Bool) : Nat × Nat :=
  if individual then (14098, 105734) else (42292, 211465)

def ordinaryFineBounds (individual : Bool) : ConvictionHistory → Nat × Nat
  | .first => if individual then (1411, 7051) else (4227, 21149)
  | .second => if individual then (2820, 8459) else (8459, 42292)
  | .subsequent => if individual then (8459, 25375) else (25375, 126880)

inductive Predecessor
  | pressureVessels
  | gasDistribution
  | buildingEnergyConservation
  | pipingInstallations
  | electricalInstallations
  | stationaryEnginemen
  | buildingContractorQualifications
  | municipalPublicBuildings

/-- Section 214. Dates are represented as YYYYMMDD.
    The archive does not assign a date for the last two matching alternatives. -/
def predecessorReplacementDateMet (predecessor : Predecessor) (eventDate : Nat)
    (earlyEnergyCodeScope independentlyVerifiedCommencement : Prop) : Prop :=
  match predecessor with
  | .pressureVessels => 20180308 ≤ eventDate
  | .gasDistribution => 20031202 ≤ eventDate
  | .buildingEnergyConservation =>
      20200627 ≤ eventDate ∨ (20120830 ≤ eventDate ∧ earlyEnergyCodeScope)
  | .pipingInstallations | .electricalInstallations => 20021001 ≤ eventDate
  | .buildingContractorQualifications => 19920201 ≤ eventDate
  | .stationaryEnginemen | .municipalPublicBuildings => independentlyVerifiedCommencement


/-- Section 163. Original decision-maker excluded except qualifying boards or councils. -/
def reviewerEligible (c : Context) (madeOriginalRuling exceptionalCollectiveBody : Prop) : Prop :=
  c.sectionApplies "163" ∧ (¬ madeOriginalRuling ∨ exceptionalCollectiveBody)

/-- Section 164. Competent body may affirm, reverse or vary. -/
def reviewOutcomeAuthorized (c : Context) (competentReviewBody affirmReverseOrVary : Prop) : Prop
    :=
  c.sectionApplies "164" ∧ competentReviewBody ∧ affirmReverseOrVary

/-- Section 164.1. Administrative Labour Tribunal jurisdiction over covered rulings. -/
def tribunalContestationAvailable (c : Context) (interestedParty
    coveredLicenceRulingOrListedRuling : Prop) : Prop :=
  c.sectionApplies "164.1" ∧ interestedParty ∧ coveredLicenceRulingOrListedRuling

/-- Section 164.2. Service on the proper authority and filing within 30 days. -/
def tribunalMotionTimely (c : Context) (motionServedOnAppropriateBody filedWithTribunal : Prop)
    (daysFromReceipt : Nat) : Prop :=
  c.sectionApplies "164.2" ∧ motionServedOnAppropriateBody ∧ filedWithTribunal ∧ daysFromReceipt ≤
    30

/-- Section 164.3. Decision authority sends case file on service. -/
def contestedFileMustBeSent (c : Context) (motionServed : Prop) : Prop :=
  c.sectionApplies "164.3" ∧ motionServed

/-- Section 164.4. Right to be heard and priority proceedings under section 124.1. -/
def tribunalRulingRequirementsMet (c : Context) (decidesOnFile partiesHadOpportunityToBeHeard
    coveredSection1241Ruling heardByPreference : Prop) : Prop :=
  c.sectionApplies "164.4" ∧ decidesOnFile ∧ partiesHadOpportunityToBeHeard ∧
    (coveredSection1241Ruling → heardByPreference)

/-- Section 164.5. Contestation does not itself stay enforcement. Tribunal may order otherwise. -/
def tribunalMayOrderStay (c : Context) (motionMade urgencyOrRiskOfSeriousIrreparableHarm : Prop) :
    Prop :=
  c.sectionApplies "164.5" ∧ motionMade ∧ urgencyOrRiskOfSeriousIrreparableHarm

/-- Section 173. Duty to adopt a building code with statutory building standards. -/
def buildingCodeRulemakingDuty (c : Context) (buildingCodeAdoptedByRegulation
    statutoryBuildingStandardsCovered : Prop) : Prop :=
  c.sectionApplies "173" ∧ buildingCodeAdoptedByRegulation ∧ statutoryBuildingStandardsCovered

/-- Section 174. Code may allow departure on a natural person’s written request in a qualifying case. -/
def energyEfficiencyDepartureEligible (c : Context) (codeAllowsCase contractorArchitectOrEngineer
    requestedInWritingByNaturalPersonBuildingSingleFamilyDwelling : Prop) : Prop :=
  c.sectionApplies "174" ∧ codeAllowsCase ∧ contractorArchitectOrEngineer ∧
    requestedInWritingByNaturalPersonBuildingSingleFamilyDwelling

/-- Section 175. Duty to adopt a safety code with statutory safety standards. -/
def safetyCodeRulemakingDuty (c : Context) (safetyCodeAdoptedByRegulation
    statutorySafetyStandardsCovered : Prop) : Prop :=
  c.sectionApplies "175" ∧ safetyCodeAdoptedByRegulation ∧ statutorySafetyStandardsCovered

/-- Section 176. Code may require manufacturer instructions on enumerated matters. -/
def codeMayRequireManufacturerInstructions (c : Context) (coveredManufacturerInstructionSubject :
    Prop) : Prop :=
  c.sectionApplies "176" ∧ coveredManufacturerInstructionSubject

/-- Section 176.1. Provisions from section 185 within applicable Code scope. -/
def codeMayIncludeSection185Subject (c : Context) (section185Subject withinCodeScope : Prop) :
    Prop :=
  c.sectionApplies "176.1" ∧ section185Subject ∧ withinCodeScope

/-- Section 177. Certification or approval for covered work, people or equipment. -/
def codeMayProvideCertification (c : Context) (qualifiedCertifier
    authorizedScopeOfCertificationOrApproval : Prop) : Prop :=
  c.sectionApplies "177" ∧ qualifiedCertifier ∧ authorizedScopeOfCertificationOrApproval

/-- Section 178. Incorporated external standards and possibility of including future changes. -/
def codeMayIncorporateOtherTechnicalStandard (c : Context)
    (standardByOtherGovernmentOrEmpoweredAgency : Prop) : Prop :=
  c.sectionApplies "178" ∧ standardByOtherGovernmentOrEmpoweredAgency

/-- Section 179. Board identifies Code infringements for penal enforcement. -/
def boardMayDesignateCodeOffence (c : Context) (codeProvisionDeterminedByBoard : Prop) : Prop :=
  c.sectionApplies "179" ∧ codeProvisionDeterminedByBoard

/-- Section 182. Territorial exemption authority with southern municipal exception. -/
def governmentMayGrantTerritorialExemption (c : Context) (territoryInSection4Agreement
    municipalTerritorySouthOf50thParallel : Prop) : Prop :=
  c.sectionApplies "182" ∧ territoryInSection4Agreement ∧ ¬ municipalTerritorySouthOf50thParallel

/-- Section 185. Board authority under verified statutory regulatory heads. -/
def boardRegulationWithinPower (c : Context) (verifiedOperativeStatutoryHeadOfPower : Prop) : Prop
    :=
  c.sectionApplies "185" ∧ verifiedOperativeStatutoryHeadOfPower

/-- Section 189. Government approval with or without amendment. -/
def boardCodeOrRegulationApprovalRequired (c : Context) (codeOrRegulationMadeByBoard : Prop) :
    Prop :=
  c.sectionApplies "189" ∧ codeOrRegulationMadeByBoard

/-- Section 191. Code or regulation may include rules specific to section 4 territory. -/
def territorySpecificStandardPermitted (c : Context) (standardSpecificToSection4Territory : Prop)
    : Prop :=
  c.sectionApplies "191" ∧ standardSpecificToSection4Territory

/-- Section 192. Code or regulation contents may vary by statutory class. -/
def classVariationPermitted (c : Context) (enumeratedClass differentCodeOrRegulationContent :
    Prop) : Prop :=
  c.sectionApplies "192" ∧ enumeratedClass ∧ differentCodeOrRegulationContent

/-- Section 193. Pre-emption of duplicate, equivalent or restrictive local construction standards and separate Safety Code rule. -/
def localConstructionStandardProhibited (c : Context) (localOrRegionalMunicipality
    matterAlreadyCoveredByConstructionCodeOrSpecifiedRegulation
    identicalEquivalentOrRestrictsScopeOrApplication : Prop) : Prop :=
  c.sectionApplies "193" ∧ localOrRegionalMunicipality ∧
    matterAlreadyCoveredByConstructionCodeOrSpecifiedRegulation ∧
    identicalEquivalentOrRestrictsScopeOrApplication

/-- Section 194. Offence only under an operative listed category. Excludes the archive’s deferred section 16 cross-references. -/
def operativeBuildingOffenceEstablished (c : Context) (provedEnumeratedOffence
    dependsOnDeferredSection16Paragraph2Or3 : Prop) : Prop :=
  c.sectionApplies "194" ∧ provedEnumeratedOffence ∧ ¬ dependsOnDeferredSection16Paragraph2Or3

/-- Section 196. Indexed 2026 fine bands for general section 194 offences. -/
def ordinary194FineValid (c : Context) (operativeOffence specialSection1961Or19611Applies : Prop)
    (individual : Bool) (history : ConvictionHistory) (fine : Nat) : Prop :=
  c.sectionApplies "196" ∧ operativeOffence ∧ ¬ specialSection1961Or19611Applies ∧ fineInBounds
    fine (ordinaryFineBounds individual history)

/-- Section 196.1. Indexed 2026 ranges and doubling or tripling for specified offence. -/
def falseStatementFineValid (c : Context) (section194Paragraph1Or2Offence : Prop) (individual :
    Bool) (history : ConvictionHistory) (fine : Nat) : Prop :=
  c.sectionApplies "196.1" ∧ section194Paragraph1Or2Offence ∧ fineInBounds fine (multiplyBounds
    history (if individual then (3523, 17623) else (10572, 52868)))

/-- Section 196.1.1. Indexed 2026 ranges and recidivism for specified offences. -/
def misusedLicenceOrSection56FineValid (c : Context) (section56Paragraph2Or194Paragraph5Offence :
    Prop) (individual : Bool) (history : ConvictionHistory) (fine : Nat) : Prop :=
  c.sectionApplies "196.1.1" ∧ section56Paragraph2Or194Paragraph5Offence ∧ fineInBounds fine
    (multiplyBounds history (seriousFineBounds individual))

/-- Section 196.2. Loan-related offence and indexed 2026 fine ranges. -/
def loanOffenceFineValid (c : Context) (ownerBuilderOrContractorPartyToLoan missingLenderStatement
    knownQualifyingUnpardonedConvictionWithinFiveYears : Prop) (individual : Bool) (fine : Nat) :
    Prop :=
  c.sectionApplies "196.2" ∧ ownerBuilderOrContractorPartyToLoan ∧ (missingLenderStatement ∨
    knownQualifyingUnpardonedConvictionWithinFiveYears) ∧ fineInBounds fine (standardFineBounds
    individual)

/-- Section 196.3. CPI-based indexation with statutory half-dollar rounding. -/
def cpiIndexedFineWithRounding (c : Context) (verifiedAnnualCPIIncrease : Prop) (priorFine
    previousAverageCPI latestAverageCPI indexedFine : Nat) : Prop :=
  c.sectionApplies "196.3" ∧ verifiedAnnualCPIIncrease ∧ 0 < previousAverageCPI ∧
    previousAverageCPI ≤ latestAverageCPI ∧ indexedFine = (2 * priorFine * latestAverageCPI +
    previousAverageCPI) / (2 * previousAverageCPI)

/-- Section 197. Indexed 2026 fines for specified contraventions and recidivism. -/
def specifiedConstructionOffenceFineValid (c : Context) (specifiedOperativeOffence : Prop)
    (individual : Bool) (history : ConvictionHistory) (fine : Nat) : Prop :=
  c.sectionApplies "197" ∧ specifiedOperativeOffence ∧ fineInBounds fine (multiplyBounds history
    (standardFineBounds individual))

/-- Section 197.1. Distinct 2026 ranges for improper class versus absence of licence, with recidivism. -/
def licensingOffenceFineValid (c : Context) (section46Or48Offence : Prop) (individual
    noLicenceInRelevantCase : Bool) (history : ConvictionHistory) (fine : Nat) : Prop :=
  c.sectionApplies "197.1" ∧ section46Or48Offence ∧ fineInBounds fine (multiplyBounds history (if
    noLicenceInRelevantCase then seriousFineBounds individual else standardFineBounds individual))

/-- Section 197.2. Indexed 2026 licence nominee fines, doubled or tripled for recidivism. -/
def licenceNomineeOffenceFineValid (c : Context) (statutoryNomineeConnectionToLicence : Prop)
    (individual : Bool) (history : ConvictionHistory) (fine : Nat) : Prop :=
  c.sectionApplies "197.2" ∧ statutoryNomineeConnectionToLicence ∧ fineInBounds fine
    (multiplyBounds history (seriousFineBounds individual))

/-- Section 197.3. Indexed 2026 permit nominee fines, doubled or tripled for recidivism. -/
def permitNomineeOffenceFineValid (c : Context) (statutoryNomineeConnectionToPermit : Prop)
    (individual : Bool) (history : ConvictionHistory) (fine : Nat) : Prop :=
  c.sectionApplies "197.3" ∧ statutoryNomineeConnectionToPermit ∧ fineInBounds fine
    (multiplyBounds history (standardFineBounds individual))

/-- Section 198. Indexed 2026 fines for breach of listed orders. -/
def orderNoncomplianceFineValid (c : Context) (noncomplianceWithSection123124Or1241Order : Prop)
    (individual : Bool) (fine : Nat) : Prop :=
  c.sectionApplies "198" ∧ noncomplianceWithSection123124Or1241Order ∧ fineInBounds fine
    (standardFineBounds individual)

/-- Section 199. Public safety offence with separate 2026 repeat-offence ranges. -/
def publicSafetyEndangermentFineValid (c : Context) (directSeriousPublicSafetyEndangerment : Prop)
    (individual repeatConviction : Bool) (fine : Nat) : Prop :=
  c.sectionApplies "199" ∧ directSeriousPublicSafetyEndangerment ∧ fineInBounds fine (if
    repeatConviction then seriousFineBounds individual else standardFineBounds individual)

/-- Section 199.1. 2026 information offence fines and subsequent-conviction doubling. -/
def informationOffenceFineValid (c : Context) (section1292Offence : Prop) (individual
    repeatConviction : Bool) (fine : Nat) : Prop :=
  let base : Nat × Nat := if individual then (2514, 25149) else (12573, 314360)
  c.sectionApplies "199.1" ∧ section1292Offence ∧ fineInBounds fine
    (if repeatConviction then
    (2 * base.1, 2 * base.2) else base)

/-- Section 200. Participation by aiding with actual or constructive knowledge of probable assistance. -/
def aidingOffenceApplies (c : Context) (actsOrOmitsAndAssists knewOrShouldKnowWouldProbablyAssist
    : Prop) : Prop :=
  c.sectionApplies "200" ∧ actsOrOmitsAndAssists ∧ knewOrShouldKnowWouldProbablyAssist

/-- Section 201. Liability for abetment, counsel or command and resulting offences. -/
def abetmentOffenceApplies (c : Context) (abetsCounselsOrCommands resultingOffence
    knewOrShouldKnowWouldProbablyResult : Prop) : Prop :=
  c.sectionApplies "201" ∧ abetsCounselsOrCommands ∧ resultingOffence ∧
    knewOrShouldKnowWouldProbablyResult

/-- Section 201.0.1. Attribution of representative offence and statutory defence. -/
def agentOffenceAttributed (c : Context) (agentMandataryOrEmployeeOffence dueDiligence
    allNecessaryPrecautions : Prop) : Prop :=
  c.sectionApplies "201.0.1" ∧ agentMandataryOrEmployeeOffence ∧ ¬ (dueDiligence ∧
    allNecessaryPrecautions)

/-- Section 201.0.2. Officer presumption and defence. Special partner alone is not presumed to hold office. -/
def officerOffencePresumed (c : Context) (coveredEntityOrRepresentativeOffence
    officerStatusEstablished dueDiligence allNecessaryPrecautions : Prop) : Prop :=
  c.sectionApplies "201.0.2" ∧ coveredEntityOrRepresentativeOffence ∧ officerStatusEstablished ∧ ¬
    (dueDiligence ∧ allNecessaryPrecautions)

/-- Section 201.1. Count each day separately when offence continues more than one day. -/
def continuingOffenceCount (c : Context) (continuingOffence : Prop) (days count : Nat) : Prop :=
  c.sectionApplies "201.1" ∧ continuingOffence ∧ 1 < days ∧ count = days

/-- Section 203. Municipal Court venue for local prosecution. -/
def municipalProsecutionVenueAvailable (c : Context) (localMunicipalityProsecuting
    municipalCourtJurisdictionOverOffenceArea : Prop) : Prop :=
  c.sectionApplies "203" ∧ localMunicipalityProsecuting ∧
    municipalCourtJurisdictionOverOffenceArea

/-- Section 209. Local prosecution under a section 132 agreement. -/
def localMunicipalityMayProsecute (c : Context) (section132Agreement offenceUnderAct : Prop) :
    Prop :=
  c.sectionApplies "209" ∧ section132Agreement ∧ offenceUnderAct

/-- Section 210. Building or public-use facility deemed owner's establishment for procedural purposes. -/
def publicFacilityDeemedBusinessEstablishment (c : Context) (buildingOrPublicUseFacility
    forCodeOfPenalProcedureArts20Or21 : Prop) : Prop :=
  c.sectionApplies "210" ∧ buildingOrPublicUseFacility ∧ forCodeOfPenalProcedureArts20Or21

/-- Section 212. Three-year prosecutor knowledge clock and seven-year outer limit. -/
def prosecutionWithinTime (c : Context) (withinThreeYearsOfKnowledge atMostSevenYearsFromOffence :
    Prop) : Prop :=
  c.sectionApplies "212" ∧ withinThreeYearsOfKnowledge ∧ atMostSevenYearsFromOffence

/-- Section 213. Bar on proof of informant-related origin or identity. -/
def informantEvidenceBarApplies (c : Context)
    (evidenceWouldRevealSourceOfInquiryOrProceedingOrInformantIdentity : Prop) : Prop :=
  c.sectionApplies "213" ∧ evidenceWouldRevealSourceOfInquiryOrProceedingOrInformantIdentity

/-- Section 214. Staged commencement of statutory replacements by predecessor and verified scope. -/
def predecessorStatuteReplacementApplies (c : Context) (predecessor : Predecessor) (eventDate :
    Nat) (earlyEnergyCodeScope independentlyVerifiedCommencement : Prop) : Prop :=
  c.sectionApplies "214" ∧ predecessorReplacementDateMet predecessor eventDate
    earlyEnergyCodeScope independentlyVerifiedCommencement

/-- Section 215. Former regulation provision remains in force insofar as consistent. -/
def predecessorRegulationProvisionSaved (c : Context) (underStatuteListedIn214Or282
    consistentWithBuildingAct : Prop) : Prop :=
  c.sectionApplies "215" ∧ underStatuteListedIn214Or282 ∧ consistentWithBuildingAct

/-- Section 216. Listed vocational requirements saved, deemed under F-5, and certificate consequence. -/
def vocationalProvisionSaved (c : Context) (coveredListedVocationalProvision
    consistentWithChapterF5 : Prop) : Prop :=
  c.sectionApplies "216" ∧ coveredListedVocationalProvision ∧ consistentWithChapterF5

/-- Section 193. A local or regional by-law may match or exceed the Safety Code. -/
def localSafetyStandardPermitted (c : Context)
    (localOrRegionalMunicipality identicalToOrStricterThanSafetyCode : Prop) : Prop :=
  c.sectionApplies "193" ∧ localOrRegionalMunicipality ∧ identicalToOrStricterThanSafetyCode

end QuebecLaw.BuildingAct.Provisions327To407
