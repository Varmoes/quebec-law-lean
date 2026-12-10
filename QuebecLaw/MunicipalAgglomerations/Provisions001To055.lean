namespace QuebecLaw.MunicipalAgglomerations.Provisions001To055

def montrealMunicipalities : List String :=
  ["Montréal", "Baie-D’Urfé", "Beaconsfield", "Côte-Saint-Luc", "Dollard-Des Ormeaux",
   "Dorval", "Hampstead", "Kirkland", "L’Île-Dorval", "Montréal-Est", "Montréal-Ouest",
   "Mont-Royal", "Pointe-Claire", "Sainte-Anne-de-Bellevue", "Senneville", "Westmount"]

def quebecMunicipalities : List String :=
  ["Québec", "L’Ancienne-Lorette", "Saint-Augustin-de-Desmaures"]

def longueuilMunicipalities : List String :=
  ["Longueuil", "Boucherville", "Brossard", "Saint-Bruno-de-Montarville", "Saint-Lambert"]

def montLaurierMunicipalities : List String := ["Mont-Laurier", "Saint-Aimé-du-Lac-des-Îles"]

def laTuqueMunicipalities : List String := ["La Tuque", "La Bostonnais", "Lac-Édouard"]

def madeleineMunicipalities : List String := ["Îles-de-la-Madeleine", "Grosse-Île"]

def sainteAgatheMunicipalities : List String := ["Sainte-Agathe-des-Monts", "Ivry-sur-le-Lac"]

def montTremblantMunicipalities : List String := ["Mont-Tremblant", "Lac-Tremblant-Nord"]

def cookshireEatonMunicipalities : List String := ["Cookshire-Eaton", "Newport"]

def riviereRougeMunicipalities : List String := ["Rivière-Rouge", "La Macaza"]

def sainteMargueriteMunicipalities : List String := ["Sainte-Marguerite-du-Lac-Masson", "Estérel"]

/-- Section 1. States collective exercise of certain municipal powers and regulation of their exercise. -/
def agglomerationPurpose
    (exercisedForWhole rulesForExercise : Prop) : Prop :=
  exercisedForWhole ∧ rulesForExercise

/-- Section 2. Sets the territorial reference date of the named city for each agglomeration. -/
def definedTerritorialReference
    (cityNamed : Prop) (territorySnapshot : Nat) : Prop :=
  cityNamed ∧ territorySnapshot = 20041217

/-- Section 3. Former municipality is a local municipality that ceased to exist upon city constitution. -/
def formerMunicipalityGate
    (localMunicipality ceasedAtCityConstitution : Prop) : Prop :=
  localMunicipality ∧ ceasedAtCityConstitution

/-- Section 4. Statutory Montréal membership list. -/
def montrealMunicipality
    (name : String) : Prop :=
  name ∈ montrealMunicipalities

/-- Section 5. Statutory Québec membership list. -/
def quebecMunicipality
    (name : String) : Prop :=
  name ∈ quebecMunicipalities

/-- Section 6. Statutory Longueuil membership list. -/
def longueuilMunicipality
    (name : String) : Prop :=
  name ∈ longueuilMunicipalities

/-- Section 7. Statutory Mont-Laurier membership list. -/
def montLaurierMunicipality
    (name : String) : Prop :=
  name ∈ montLaurierMunicipalities

/-- Section 8. Statutory La Tuque membership list. -/
def laTuqueMunicipality
    (name : String) : Prop :=
  name ∈ laTuqueMunicipalities

/-- Section 9. Statutory Îles-de-la-Madeleine membership and separate maritime-community designation. -/
def madeleineMunicipality
    (name : String) : Prop :=
  name ∈ madeleineMunicipalities

/-- Section 10. Statutory Sainte-Agathe-des-Monts membership list. -/
def sainteAgatheMunicipality
    (name : String) : Prop :=
  name ∈ sainteAgatheMunicipalities

/-- Section 11. Statutory Mont-Tremblant membership list. -/
def montTremblantMunicipality
    (name : String) : Prop :=
  name ∈ montTremblantMunicipalities

/-- Section 12. Statutory Cookshire-Eaton membership list. -/
def cookshireEatonMunicipality
    (name : String) : Prop :=
  name ∈ cookshireEatonMunicipalities

/-- Section 13. Statutory Rivière-Rouge membership list. -/
def riviereRougeMunicipality
    (name : String) : Prop :=
  name ∈ riviereRougeMunicipalities

/-- Section 14. Statutory Sainte-Marguerite-Estérel membership list. -/
def sainteMargueriteMunicipality
    (name : String) : Prop :=
  name ∈ sainteMargueriteMunicipalities

/-- Section 15. First listed related municipality is central. -/
def isCentralMunicipality
    (members : List String) (name : String) : Prop :=
  members.head? = some name

/-- Section 16. Classifies powers over Chapter II matters or Chapter III subjects. -/
def agglomerationPower
    (chapterIIMatter chapterIIISubject : Prop) : Prop :=
  chapterIIMatter ∨ chapterIIISubject

/-- Section 17. Exclusive jurisdiction of central municipality for own and other related territories. -/
def ordinaryCentralJurisdictionGate
    (centralMunicipality subjectWithinPower ownOrRelatedTerritory : Prop) : Prop :=
  centralMunicipality ∧ subjectWithinPower ∧ ownOrRelatedTerritory

/-- Section 18. Council-assigned functions go to the agglomeration council in ordinary cases. -/
def agglomerationCouncilActsForCouncil
    (authorityAssignedToMunicipalCouncil : Prop) : Prop :=
  authorityAssignedToMunicipalCouncil

/-- Section 19. Models principal whole-agglomeration numbered matters, excluding repealed paragraph 4. Subparagraph 11(c) is also repealed. -/
def listedCoreMatter
    (number : Nat) : Prop :=
  number ∈ ([1, 2, 3, 5, 6, 7, 8, 9, 10, 11] : List Nat)

/-- Section 20. Applies division boundaries, Chapter IV and relevant special title limits. -/
def centralJurisdictionScope
    (coveredMatter divisionRequirementsMet chapterIVCompatible specialTitleConditionsMet : Prop) : Prop :=
  coveredMatter ∧ divisionRequirementsMet ∧ chapterIVCompatible ∧ specialTitleConditionsMet

/-- Section 21. Central assessment jurisdiction outside applicable RCM jurisdiction. -/
def centralAssessmentJurisdiction
    (relatedMunicipality rcmHasJurisdictionUnderF2_1 : Prop) : Prop :=
  relatedMunicipality ∧ ¬ rcmHasJurisdictionUnderF2_1

/-- Section 22. Original by-law identification using names/numbers or an illustration where no order already identifies. -/
def arterialOriginalDesignationGate
    (section135OrderIdentifies validBylaw namesAndNumbersOrIllustration : Prop) : Prop :=
  ¬ section135OrderIdentifies ∧ validBylaw ∧ namesAndNumbersOrIllustration

/-- Section 23. Ordinary central arterial maintenance and management, excluding specified penal prosecution. -/
def arterialMaintenanceJurisdictionGate
    (identifiedArterial roadManagementOrMaintenance penalProceeding : Prop) : Prop :=
  identifiedArterial ∧ roadManagementOrMaintenance ∧ ¬ penalProceeding

/-- Section 24. Whether central municipality must use or obtain allocated subsidy according to arterial location. -/
def arterialSubsidyAllocationGate
    (withinCentralTerritory : Bool) (usesSubsidy obtainsSubsidy : Prop) : Prop :=
  if withinCentralTerritory then usesSubsidy else obtainsSubsidy

/-- Section 24.1. Declassified arterial in reconstituted municipality becomes its property. -/
def arterialOwnershipTransfers
    (inReconstitutedMunicipality councilRemovesFromArterialSystem : Prop) : Prop :=
  inReconstitutedMunicipality ∧ councilRemovesFromArterialSystem

/-- Section 25. Montréal/Québec exception for specified local main work and immovable connections. -/
def purelyLocalConnectionWorkExcluded
    (montrealOrQuebec localMainWork connectionToImmovable : Prop) : Prop :=
  montrealOrQuebec ∧ (localMainWork ∨ connectionToImmovable)

/-- Section 26. Two statutory trunk drinking-water paths. -/
def trunkWaterMainGate
    (filtrationToReservoir reservoirToDistributionMain : Prop) : Prop :=
  filtrationToReservoir ∨ reservoirToDistributionMain

/-- Section 27. Ordinary original designation by illustration in a by-law where no §135 order already identifies. -/
def nonlocalMainOriginalDesignationGate
    (section135OrderIdentifies validBylaw qualifiedIllustration : Prop) : Prop :=
  ¬ section135OrderIdentifies ∧ validBylaw ∧ qualifiedIllustration

/-- Section 27.1. Reclassified main becomes property of reconstituted municipality in whose territory it lies. -/
def reclassifiedMainOwnershipTransfers
    (reconstitutedMunicipalityTerritory becomesPurelyLocalByCouncilDecision : Prop) : Prop :=
  reconstitutedMunicipalityTerritory ∧ becomesPurelyLocalByCouncilDecision

/-- Section 28. Ordinary pre-constitution agreement route outside Montréal, Québec and Longueuil. -/
def historicAgreementWaterJurisdictionGate
    (otherAgglomeration priorJurisdictionUnderAgreementOrDeemedPooling coveredAssetOrReplacement
      formerPartyTerritoryWithinCentralMunicipality : Prop) : Prop :=
  otherAgglomeration ∧ priorJurisdictionUnderAgreementOrDeemedPooling ∧
    coveredAssetOrReplacement ∧ formerPartyTerritoryWithinCentralMunicipality

/-- Section 28.1. First responder services in Côte-Saint-Luc are a city responsibility. -/
def coteSaintLucFirstResponderLocal
    (coteSaintLucTerritory firstResponderServices : Prop) : Prop :=
  coteSaintLucTerritory ∧ firstResponderServices

/-- Section 29. Central social housing financing limb is subject to specified financing allocations. -/
def socialHousingFinancingCentralScope
    (socialHousing financingAssignedElsewhere : Prop) : Prop :=
  socialHousing ∧ ¬ financingAssignedElsewhere

/-- Section 31. Ports/airports primarily serving leisure craft or specified immovable access excluded. -/
def portAirportCentralJurisdiction
    (mainlyRecreationalCraft mainlyProvidesImmovableAccess : Prop) : Prop :=
  ¬ mainlyRecreationalCraft ∧ ¬ mainlyProvidesImmovableAccess

/-- Section 32. Qualifying industrial land within the statutory identifiable-whole test. -/
def industrialParkQualifyingLandGate
    (identifiableWhole authorizedIndustrialLand : Prop) : Prop :=
  identifiableWhole ∧ authorizedIndustrialLand

/-- Section 33. Functions for new parks and management of parks existing at reorganization. -/
def industrialParkFunctions
    (statutoryFunction newParkCreationOrManagement existingAtReorganizationManagement : Prop) : Prop :=
  statutoryFunction ∧ (newParkCreationOrManagement ∨ existingAtReorganizationManagement)

/-- Section 34. Industrial park lease or alienation decision by objection-eligible by-law; notice of motion and draft are dispensed with. -/
def industrialPropertyDispositionGate
    (industrialParkImmovable leaseOrAlienation objectionEligibleBylaw : Prop) : Prop :=
  industrialParkImmovable ∧ leaseOrAlienation ∧ objectionEligibleBylaw

/-- Section 35. Central municipality uses or obtains the applicable industrial park amount based on location. -/
def parkRevenueAllocationGate
    (withinCentralTerritory : Bool) (usesAllocatedRevenue obtainsAllocatedRevenue : Prop) : Prop :=
  if withinCentralTerritory then usesAllocatedRevenue else obtainsAllocatedRevenue

/-- Section 36. Council can exclude identified industrial park existing at reorganization by objection-eligible by-law. -/
def industrialParkExclusionGate
    (existingAtReorganization identifiedInObjectionEligibleBylaw : Prop) : Prop :=
  existingAtReorganization ∧ identifiedInObjectionEligibleBylaw

/-- Section 37. Council may grant business tax credit against tax it levies. -/
def businessTaxCreditGate
    (agglomerationCouncil taxLeviedByAgglomerationCouncil : Prop) : Prop :=
  agglomerationCouncil ∧ taxLeviedByAgglomerationCouncil

/-- Section 38. Council by-law can classify business assistance or exclude a specified type. -/
def businessAssistanceBylawGate
    (objectionEligibleBylaw identifiesClassificationOrExclusion : Prop) : Prop :=
  objectionEligibleBylaw ∧ identifiesClassificationOrExclusion

/-- Section 39. Original equipment list by objection-eligible by-law, subject to conditions and no existing §135 list. -/
def equipmentOriginalListGate
    (inAgglomeration conditionsUnder40 existingSection135List objectionEligibleBylaw : Prop) : Prop :=
  inAgglomeration ∧ conditionsUnder40 ∧ ¬ existingSection135List ∧ objectionEligibleBylaw

/-- Section 40. Ownership, shared finance/revenue appropriateness and Municipal Code by-law exclusion. -/
def equipmentMayBeListed
    (belongsToRelatedMunicipalityOrBody commonFinancingOrRevenue inForceMunicipalCodeBylaw : Prop) : Prop :=
  belongsToRelatedMunicipalityOrBody ∧ commonFinancingOrRevenue ∧ ¬ inForceMunicipalCodeBylaw

/-- Section 41. Rule-making gate for shared equipment on statutory management and financial subjects. -/
def commonEquipmentRuleGate
    (listedEquipment objectionEligibleBylaw concernsCentralAndReconstituted listedSubject : Prop) : Prop :=
  listedEquipment ∧ objectionEligibleBylaw ∧ concernsCentralAndReconstituted ∧ listedSubject

/-- Section 42. By-law may apply Chapter II-equivalent management, cost and revenue treatment. -/
def equipmentMayFollowChapterIITreatment
    (equipmentOnList rulesPrescribeSameTreatment : Prop) : Prop :=
  equipmentOnList ∧ rulesPrescribeSameTreatment

/-- Section 43. Additions or removals trigger appropriate transitional conditions. -/
def equipmentTransitionConditionsRequired
    (listBylawAddsOrRemovesEquipment : Prop) : Prop :=
  listBylawAddsOrRemovesEquipment

/-- Section 44. Extends §§39–43 with adaptations to infrastructure and qualifying activities. -/
def collectiveInterestExtension
    (infrastructure qualifyingActivity : Prop) : Prop :=
  infrastructure ∨ qualifyingActivity

/-- Section 44.1. Québec arbitration board addresses three categories. -/
def quebecBoardSubject
    (quebecAgglomeration arterialRoad nonlocalMain collectiveInterestItem : Prop) : Prop :=
  quebecAgglomeration ∧ (arterialRoad ∨ nonlocalMain ∨ collectiveInterestItem)

/-- Section 44.2. One designation per prescribed source. -/
def arbitrationBoardComposition
    (mayoralDesignation centralCouncilDesignation ministerialDesignation : Prop) : Prop :=
  mayoralDesignation ∧ centralCouncilDesignation ∧ ministerialDesignation

/-- Section 44.3. First board evaluation on request for qualifying item/event on or after 25 October 2007. -/
def boardEvaluationGate
    (relatedMunicipalityRequest neverEvaluated coveredSubject : Prop) (qualifyingEventDate : Nat) : Prop :=
  relatedMunicipalityRequest ∧ neverEvaluated ∧ coveredSubject ∧ 20071025 ≤ qualifyingEventDate

/-- Section 44.4. Separate council amendment routes divided at 25 October 2007. -/
def councilAmendmentGate
    (qualifyingEventDate : Nat) (overallVoteMajority centralVoteMajority reconstitutedMemberVote priorBoardReview objectionEligibleBylaw : Prop) : Prop :=
  (qualifyingEventDate < 20071025 ∧ overallVoteMajority ∧ centralVoteMajority ∧ reconstitutedMemberVote) ∨ (20071025 ≤ qualifyingEventDate ∧ priorBoardReview ∧ objectionEligibleBylaw)

/-- Section 45. Conferral by itself does not bar RCM assumption; assumption must cover all related municipalities or territories. -/
def rcmAssumptionTerritoryGate
    (otherwiseAuthorized coversAllRelatedMunicipalitiesOrTerritories : Prop) : Prop :=
  otherwiseAuthorized ∧ coversAllRelatedMunicipalitiesOrTerritories

/-- Section 46. Substitutes regular council for qualifying central acts following delegation, excluding by-laws and taxation. -/
def regularCouncilSubstitutionGate
    (delegatedToEachReconstitutedMunicipality centralTerritoryOrActivity ordinarilyAgglomerationCouncil bylawOrTaxPower : Prop) : Prop :=
  delegatedToEachReconstitutedMunicipality ∧ centralTerritoryOrActivity ∧ ordinarilyAgglomerationCouncil ∧ ¬ bylawOrTaxPower

/-- Section 47. Delegation by objection-eligible by-law throughout the agglomeration with nondiscriminatory conditions. -/
def allMunicipalitiesDelegationBylaw
    (objectionEligibleBylaw appliesToAll nondiscriminatoryConditions : Prop) : Prop :=
  objectionEligibleBylaw ∧ appliesToAll ∧ nondiscriminatoryConditions

/-- Section 48. Other central municipality delegation route through similar in-force resolutions for a fixed period. -/
def fixedPeriodCentralDelegationGate
    (outside46And47 matchingResolutions bothInForce fixedPeriod : Prop) : Prop :=
  outside46And47 ∧ matchingResolutions ∧ bothInForce ∧ fixedPeriod

/-- Section 9. The maritime-community name designates the Îles-de-la-Madeleine
    agglomeration in documents. -/
def maritimeCommunityReference (wording : String) : Prop :=
  wording = "Communauté maritime des Îles-de-la-Madeleine"

end QuebecLaw.MunicipalAgglomerations.Provisions001To055
