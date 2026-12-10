import Std.Internal.Rat

namespace QuebecLaw.QuebecSalesTax.Provisions571To690

open Std.Internal

/-- The caller verifies the edition and any governing transitional rules for the facts. -/
structure Applicability where
  verifiedArchivedApplicability : Prop

/-- T-0.1, s. 228. Models institutional builder exclusion where construction, renovation or acquisition is primarily to house its students. -/
def institutionalBuilderExceptionGate (law : Applicability)
    (university publicCollege schoolAuthority primarilyForOwnStudents : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ ((university ∨ publicCollege ∨ schoolAuthority) ∧ primarilyForOwnStudents)

/-- T-0.1, s. 228.1. Models personal class and residential use facts in group builder exception. -/
def groupBuilderExceptionGate (law : Applicability)
    (groupOfIndividuals qualifyingResidentialUse : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (groupOfIndividuals ∧ qualifyingResidentialUse)

/-- T-0.1, s. 229. Identifies the supply and occupation class for this deeming rule. -/
def tenancyOccupationDeemingGate (law : Applicability)
    (residentialComplexOrUnit suppliedForResidenceOrLodging : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (residentialComplexOrUnit ∧ suppliedForResidenceOrLodging)

/-- T-0.1, s. 230. Identifies builders with the incorporated federal election. -/
def federalBuilderElectionGate (law : Applicability)
    (registrant electedUnderExcise191Subsection7 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (registrant ∧ electedUnderExcise191Subsection7)

/-- T-0.1, s. 231. Completion deemed no later than substantial occupancy of covered complex or addition. -/
def multipleUnitCompletionLimit (law : Applicability)
    (coveredComplexOrAddition : Prop)
    (substantialOccupancyDay deemedCompletionDay : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (coveredComplexOrAddition ∧ deemedCompletionDay ≤ substantialOccupancyDay)

/-- T-0.1, s. 231.1. Identifies qualifying builder's residential transaction. -/
def builderSupplyGateway (law : Applicability)
    (builder suppliesComplexOrUnit : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (builder ∧ suppliesComplexOrUnit)

/-- T-0.1, s. 231.2. Classifies eligible monetary funding including forgivable loans. -/
def governmentFundingMonetaryBranch (law : Applicability)
    (moneyOrForgivableLoan ordinaryLoan statutoryGovernmentSource : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (moneyOrForgivableLoan ∧ ¬ ordinaryLoan ∧ statutoryGovernmentSource)

/-- T-0.1, s. 231.3. Identifies government-funded deemed supply subject to special calculation. -/
def governmentFundedSelfSupplyGateway (law : Applicability)
    (builder deemedMadeAndReceivedUnder223To226 governmentFunding : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (builder ∧ deemedMadeAndReceivedUnder223To226 ∧ governmentFunding)

/-- T-0.1, s. 232. Identifies business renovations subject to special rule. -/
def commercialRenovationGateway (law : Applicability)
    (immovableSupplyBusiness renovationOrAlteration ownResidentialComplex : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (immovableSupplyBusiness ∧ renovationOrAlteration ∧ ownResidentialComplex)

/-- T-0.1, s. 232.1. Identifies property types for special taxable supply rule. -/
def singleUnitOrCoOwnedSaleGateway (law : Applicability)
    (taxableSupply singleUnitUnder3605 coOwnedResidentialUnit : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (taxableSupply ∧ (singleUnitUnder3605 ∨ coOwnedResidentialUnit))

/-- T-0.1, s. 233. Models basic eligibility for immovable-sale input refund. -/
def immovableSaleInputRefundGate (law : Applicability)
    (registrant taxableSaleOfImmovable subjectTo23401 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (registrant ∧ taxableSaleOfImmovable ∧ ¬ subjectTo23401)

/-- T-0.1, s. 234. Public sector registrant gateway for special sale refund. -/
def publicSectorSaleInputRefundGate (law : Applicability)
    (registrant publicSectorBody financialInstitution taxableSale : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (registrant ∧ publicSectorBody ∧ ¬ financialInstitution ∧ taxableSale)

/-- T-0.1, s. 234.0.1. Identifies non-arm’s-length sales subject to the restriction. -/
def relatedPublicSectorSaleRestriction (law : Applicability)
    (coveredSaleUnder233Or234 publicSectorBody nonArmLengthBuyer : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (coveredSaleUnder233Or234 ∧ publicSectorBody ∧ nonArmLengthBuyer)

/-- T-0.1, s. 234.1. Identifies creditor receipts in satisfaction of a debt or obligation. -/
def creditorDebtSettlementGateway (law : Applicability)
    (creditor receivesProperty toSatisfyDebt : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (creditor ∧ receivesProperty ∧ toSatisfyDebt)

/-- T-0.1, s. 235. Identifies incorrect written statement on taxable immovable sale. -/
def incorrectWrittenTaxExemption (law : Applicability)
    (taxableImmovableSale incorrectWrittenCertification : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (taxableImmovableSale ∧ incorrectWrittenCertification)

/-- T-0.1, s. 237. Deems prescribed property acquired or imported for capital use movable. -/
def prescribedCapitalPropertyMovable (law : Applicability)
    (prescribedProperty acquiredOrImported forCapitalUse : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (prescribedProperty ∧ acquiredOrImported ∧ forCapitalUse)

/-- T-0.1, s. 237.1. Models exclusion from builder capital property subject to completion and receipt of a qualifying supply. -/
def residentialComplexCapitalExclusion (law : Applicability)
    (residentialComplex statutePurposeException completed exemptSupplyAfterCompletion deemedUnder223To225AfterCompletion : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (residentialComplex ∧ ¬ statutePurposeException ∧ ¬ (completed ∧ (exemptSupplyAfterCompletion ∨ deemedUnder223To225AfterCompletion)))

/-- T-0.1, s. 237.2. Models exclusion for additions subject to completion and receipt of a qualifying supply. -/
def residentialAdditionCapitalExclusion (law : Applicability)
    (additionToMultiUnitComplex statutePurposeException completed exemptSupplyAfterCompletion deemedUnder226AfterCompletion : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (additionToMultiUnitComplex ∧ ¬ statutePurposeException ∧ ¬ (completed ∧ (exemptSupplyAfterCompletion ∨ deemedUnder226AfterCompletion)))

/-- T-0.1, s. 237.3. Identifies the ordinary import history context excluding sections 17 and 81. -/
def importDisregardGateway (law : Applicability)
    (broughtIntoQuebec section17Or81Purpose : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (broughtIntoQuebec ∧ ¬ section17Or81Purpose)

/-- T-0.1, s. 237.4. Identifies temporal deeming used for last-acquisition history. -/
def historicalAcquisitionDeeming (law : Applicability)
    (determinesLastAcquisitionOrImport preCommencementPeriod : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (determinesLastAcquisitionOrImport ∧ preCommencementPeriod)

/-- T-0.1, s. 238. Identifies statutory capital acquisition, import or appropriation. -/
def initialCapitalUseGateway (law : Applicability)
    (acquiredImportedOrAppropriated usedAsCapitalProperty : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (acquiredImportedOrAppropriated ∧ usedAsCapitalProperty)

/-- T-0.1, s. 238.0.1. Identifies import of existing capital property used in relevant activity. -/
def importedExistingCapitalGateway (law : Applicability)
    (imported capitalProperty priorUseInActivity : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (imported ∧ capitalProperty ∧ priorUseInActivity)

/-- T-0.1, s. 238.1. Identifies qualifying appropriation by a registrant. -/
def capitalAppropriationGateway (law : Applicability)
    (registrant appropriatedOwnProperty forCapitalOrImprovement : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (registrant ∧ appropriatedOwnProperty ∧ forCapitalOrImprovement)

/-- T-0.1, s. 239. Uses later starting date for applicable capital-property period. -/
def historicCapitalPeriodStart (law : Applicability)
    (lastAcquisitionOrImport laterStatutoryEvent start : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (start = max lastAcquisitionOrImport laterStatutoryEvent)

/-- T-0.1, s. 239.0.1. Classifies ordinary registrants within the special rule. -/
def ordinaryRegistrantClass (law : Applicability)
    (registrant listedFinancialInstitution specifiedFinancialInstitution : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (registrant ∧ ¬ listedFinancialInstitution ∧ ¬ specifiedFinancialInstitution)

/-- T-0.1, s. 240. Identifies commercially used movable capital property. -/
def movableCapitalCommercialUseGate (law : Applicability)
    (registrant movableProperty acquiredOrImported commercialCapitalUse : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (registrant ∧ movableProperty ∧ acquiredOrImported ∧ commercialCapitalUse)

/-- T-0.1, s. 241. Identifies improvement to movable capital property. -/
def movableCapitalImprovementGate (law : Applicability)
    (registrant acquiredOrImportedImprovement ownMovableCapitalProperty : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (registrant ∧ acquiredOrImportedImprovement ∧ ownMovableCapitalProperty)

/-- T-0.1, s. 242. Identifies shift to primary commercial use. -/
def movableCapitalBecomesCommercial (law : Applicability)
    (lastAcquiredOrImportedForCapital priorPrimarilyCommercial nowPrimarilyCommercial : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (lastAcquiredOrImportedForCapital ∧ ¬ priorPrimarilyCommercial ∧ nowPrimarilyCommercial)

/-- T-0.1, s. 243. Identifies shift away from primary commercial use. -/
def movableCapitalCeasesPrimaryCommercialUse (law : Applicability)
    (lastAcquiredOrImportedForCapital priorPrimarilyCommercial nowPrimarilyCommercial : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (lastAcquiredOrImportedForCapital ∧ priorPrimarilyCommercial ∧ ¬ nowPrimarilyCommercial)

/-- T-0.1, s. 244. Identifies non-government registrant sale for special deeming. -/
def nonGovernmentCapitalMovableSaleGate (law : Applicability)
    (registrant government movableCapitalSale : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (registrant ∧ ¬ government ∧ movableCapitalSale)

/-- T-0.1, s. 244.1. Identifies government sale under special rule. -/
def governmentMovableSaleGate (law : Applicability)
    (government movableSale : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (government ∧ movableSale)

/-- T-0.1, s. 244.2. Identifies municipal entities subject to adapted capital rules. -/
def municipalityCapitalRuleGate (law : Applicability)
    (registrant municipality designatedMunicipality : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (registrant ∧ (municipality ∨ designatedMunicipality))

/-- T-0.1, s. 245. Identifies individual’s capital musical instrument within cited sections. -/
def musicalInstrumentCapitalGateway (law : Applicability)
    (individualRegistrant instrumentUsedAsCapital : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (individualRegistrant ∧ instrumentUsedAsCapital)

/-- T-0.1, s. 246. Identifies two excluded registrant classes for sections 240–245. -/
def financialInstitutionCapitalExclusion (law : Applicability)
    (financialInstitution prescribedRegistrant : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (financialInstitution ∨ prescribedRegistrant)

/-- T-0.1, s. 247. Identifies passenger vehicle input refund calculation. -/
def passengerVehicleRefundGateway (law : Applicability)
    (registrant passengerVehicle acquiredOrImported : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (registrant ∧ passengerVehicle ∧ acquiredOrImported)

/-- T-0.1, s. 248. Identifies vehicle cost increase eligible for special calculation. -/
def passengerVehicleImprovementGateway (law : Applicability)
    (registrant passengerVehicle improvementIncreasesCost : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (registrant ∧ passengerVehicle ∧ improvementIncreasesCost)

/-- T-0.1, s. 249. Identifies taxable passenger-vehicle sale by nonmunicipal registrant. -/
def nonMunicipalVehicleSaleGateway (law : Applicability)
    (registrant municipality taxablePassengerVehicleSale : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (registrant ∧ ¬ municipality ∧ taxablePassengerVehicleSale)

/-- T-0.1, s. 250. Identifies vehicle or aircraft capital acquisition by qualifying persons. -/
def individualOrPartnershipCapitalAcquisition (law : Applicability)
    (individualOrPartnershipRegistrant passengerVehicleOrAircraft acquiredOrImportedForCapital : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (individualOrPartnershipRegistrant ∧ passengerVehicleOrAircraft ∧ acquiredOrImportedForCapital)

/-- T-0.1, s. 251. Identifies capital vehicle or aircraft improvement. -/
def individualOrPartnershipCapitalImprovement (law : Applicability)
    (individualOrPartnershipRegistrant passengerVehicleOrAircraftCapital acquiredOrImportedImprovement : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (individualOrPartnershipRegistrant ∧ passengerVehicleOrAircraftCapital ∧ acquiredOrImportedImprovement)

/-- T-0.1, s. 252. Identifies entity and assets for special input refund. -/
def specialVehicleOrAircraftInputRefundGateway (law : Applicability)
    (individualOrPartnershipRegistrant qualifyingVehicleOrAircraft : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (individualOrPartnershipRegistrant ∧ qualifyingVehicleOrAircraft)

/-- T-0.1, s. 253. Identifies prior exclusive use relevant to later deemed supply. -/
def exclusivelyUsedVehicleOrAircraftGateway (law : Applicability)
    (individualOrPartnershipRegistrant vehicleOrAircraftCapital priorExclusiveUse : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (individualOrPartnershipRegistrant ∧ vehicleOrAircraftCapital ∧ priorExclusiveUse)

/-- T-0.1, s. 254. Applies deemed supply classification for section 252. -/
def deemedSupplyEffectOnRefundGateway (law : Applicability)
    (deemedTaxableSupplyUnder253 passengerVehicleOrAircraft : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (deemedTaxableSupplyUnder253 ∧ passengerVehicleOrAircraft)

/-- T-0.1, s. 255. Identifies nonmunicipal vehicle or aircraft sale by individual or partnership. -/
def individualOrPartnershipVehicleSaleGateway (law : Applicability)
    (individualOrPartnershipRegistrant municipality saleOfClassifiedVehicleOrAircraft : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (individualOrPartnershipRegistrant ∧ ¬ municipality ∧ saleOfClassifiedVehicleOrAircraft)

/-- T-0.1, s. 255.0.1. Identifies municipal registrant subject to special capital sale rules. -/
def municipalNonIndividualRegistrant (law : Applicability)
    (registrant municipalityOrDesignated individual partnership : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (registrant ∧ municipalityOrDesignated ∧ ¬ individual ∧ ¬ partnership)

/-- T-0.1, s. 255.1. Applies modified sections 256–259 for covered institution's movables. -/
def financialMovablesAdaptedImmovableRules (law : Applicability)
    (financialInstitutionRegistrant movablePropertyAcquiredOrImported : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (financialInstitutionRegistrant ∧ movablePropertyAcquiredOrImported)

/-- T-0.1, s. 255.2. Identifies effective election and prior financial status. -/
def financialElectionTransitionGateway (law : Applicability)
    (electionUnder297021Effective priorFinancialInstitution : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (electionUnder297021Effective ∧ priorFinancialInstitution)

/-- T-0.1, s. 255.3. Identifies beginning financial status and prior movable use. -/
def becomingFinancialInstitutionGateway (law : Applicability)
    (becameFinancialInstitution priorMovablePropertyUse : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (becameFinancialInstitution ∧ priorMovablePropertyUse)

/-- T-0.1, s. 255.4. Identifies ending financial status and prior movable use. -/
def ceasingFinancialInstitutionGateway (law : Applicability)
    (ceasedFinancialInstitution priorMovablePropertyUse : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (ceasedFinancialInstitution ∧ priorMovablePropertyUse)

/-- T-0.1, s. 255.5. Identifies business acquisition for exception to section 239. -/
def financialBusinessAcquisitionInputGateway (law : Applicability)
    (financialInstitutionRegistrant acquiredBusinessOrPart fromRegistrant : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (financialInstitutionRegistrant ∧ acquiredBusinessOrPart ∧ fromRegistrant)

/-- T-0.1, s. 255.6. Identifies business acquisition gateway for related capital rule. -/
def financialBusinessAcquisitionChangeGateway (law : Applicability)
    (financialInstitutionRegistrant acquiredBusinessOrPart fromRegistrant : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (financialInstitutionRegistrant ∧ acquiredBusinessOrPart ∧ fromRegistrant)

/-- T-0.1, s. 256. Identifies first move to commercial capital use. -/
def immovableBecomesCommercialCapital (law : Applicability)
    (immovableCapital priorCommercial currentCommercial : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (immovableCapital ∧ ¬ priorCommercial ∧ currentCommercial)

/-- T-0.1, s. 257. Calculates deemed paid tax on nonexempt increase in commercial use. -/
def increasedImmovableCommercialUse (law : Applicability)
    (immovableCapital priorCommercial notExempt : Prop)
    (oldExtent newExtent basicTaxContent deemedTaxPaid : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (immovableCapital ∧ priorCommercial ∧ notExempt ∧ oldExtent < newExtent ∧ deemedTaxPaid = basicTaxContent * (newExtent - oldExtent))

/-- T-0.1, s. 258. Identifies new-use trigger in the specified branch. -/
def immovableCapitalChangeGateway (law : Applicability)
    (immovableCapital lastAcquiredForCommercialUse beginsStatutoryChangedUse : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (immovableCapital ∧ lastAcquiredForCommercialUse ∧ beginsStatutoryChangedUse)

/-- T-0.1, s. 259. Calculates deemed collected tax on nonexempt decrease outside section 258. -/
def decreasedImmovableCommercialUse (law : Applicability)
    (immovableCapital section258Applies notExempt : Prop)
    (oldExtent newExtent basicTaxContent deemedTaxCollected : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (immovableCapital ∧ ¬ section258Applies ∧ notExempt ∧ newExtent < oldExtent ∧ deemedTaxCollected = basicTaxContent * (oldExtent - newExtent))

/-- T-0.1, s. 259.1. Models January 1, 2013 transitional decrease gateway. -/
def datedImmovableCommercialDecrease (law : Applicability)
    (date : Nat)
    (priorCommercialCapital reducedUse : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (date = 20130101 ∧ priorCommercialCapital ∧ reducedUse)

/-- T-0.1, s. 260. Models one registrant class excluded from sections 256–259.1 outside election. -/
def excludedIndividualCapitalRules (law : Applicability)
    (individualRegistrant section272Overrides : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (individualRegistrant ∧ ¬ section272Overrides)

/-- T-0.1, s. 261. Identifies individual’s prior-use conditions for changed immovable use. -/
def individualPreviouslyCommercialImmovableGateway (law : Applicability)
    (individualRegistrant previouslyCommercialCapital notPrimarilyPersonal : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (individualRegistrant ∧ previouslyCommercialCapital ∧ notPrimarilyPersonal)

/-- T-0.1, s. 262. Identifies residual individual commercial immovable branch. -/
def individualReducedCommercialImmovableGateway (law : Applicability)
    (individualRegistrant previouslyCommercialCapital section261Applies : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (individualRegistrant ∧ previouslyCommercialCapital ∧ ¬ section261Applies)

/-- T-0.1, s. 262.1. Models individual January 1, 2013 transition. -/
def individualDatedImmovableDecrease (law : Applicability)
    (date : Nat)
    (individualRegistrant reducedCommercialCapitalUse : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (date = 20130101 ∧ individualRegistrant ∧ reducedCommercialCapitalUse)

/-- T-0.1, s. 263. Identifies preferentially personal capital immovable acquisition. -/
def individualPersonalImmovableGateway (law : Applicability)
    (individualRegistrant acquiredImmovableForCapital primarilyPersonalUse : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (individualRegistrant ∧ acquiredImmovableForCapital ∧ primarilyPersonalUse)

/-- T-0.1, s. 264. Identifies individual’s original personal capital use. -/
def individualPreviouslyPersonalImmovableGateway (law : Applicability)
    (individualRegistrant lastAcquiredAsCapital primarilyPersonalThen : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (individualRegistrant ∧ lastAcquiredAsCapital ∧ primarilyPersonalThen)

/-- T-0.1, s. 265. Identifies move to primary personal use. -/
def individualPreviouslyCommercialToPersonalGate (law : Applicability)
    (individualRegistrant lastAcquiredCommercialCapital newlyPrimarilyPersonal : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (individualRegistrant ∧ lastAcquiredCommercialCapital ∧ newlyPrimarilyPersonal)

/-- T-0.1, s. 266. Identifies improvement to individual’s immovable capital. -/
def individualImmovableImprovementGate (law : Applicability)
    (individualRegistrant improvementAcquiredOrImported ownImmovableCapital : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (individualRegistrant ∧ improvementAcquiredOrImported ∧ ownImmovableCapital)

/-- T-0.1, s. 267. Identifies public service bodies subject to adapted capital-property provisions. -/
def publicServiceBodyAdaptationGateway (law : Applicability)
    (publicServiceBodyRegistrant financialInstitution government : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (publicServiceBodyRegistrant ∧ ¬ financialInstitution ∧ ¬ government)

/-- T-0.1, s. 267.1. Identifies eligible governmental agents for adapted rules. -/
def prescribedGovernmentAgentGateway (law : Applicability)
    (registrant financialInstitution prescribedQuebecMandatary prescribedFederalAgent : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (registrant ∧ ¬ financialInstitution ∧ (prescribedQuebecMandatary ∨ prescribedFederalAgent))

/-- T-0.1, s. 268. Identifies one category excluded from adapted movable-capital sales rules. -/
def residentialCapitalOverrideGateway (law : Applicability)
    (residentialComplexOrInterest qualifyingSale : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (residentialComplexOrInterest ∧ qualifyingSale)

/-- T-0.1, s. 272. Identifies validly filed immovable election for public service body. -/
def publicServiceBodyElectionGateway (law : Applicability)
    (publicServiceBody eligibleImmovable filedElection : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (publicServiceBody ∧ eligibleImmovable ∧ filedElection)

/-- T-0.1, s. 273. Identifies property and effective election affecting transition. -/
def effectivePublicServiceElectionGateway (law : Applicability)
    (publicServiceBody electionUnder272 takesEffectOnSpecifiedDay qualifyingImmovable : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (publicServiceBody ∧ electionUnder272 ∧ takesEffectOnSpecifiedDay ∧ qualifyingImmovable)

/-- T-0.1, s. 274. Election effective period runs between specified election and revocation dates. -/
def publicServiceElectionPeriod (law : Applicability)
    (specifiedStart specifiedRevocation startDay endDay : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (startDay = specifiedStart ∧ endDay = specifiedRevocation)

/-- T-0.1, s. 275. Identifies transition when covered immovable election ends. -/
def publicServiceElectionEndGateway (law : Applicability)
    (electionUnder272 qualifyingImmovable electionEnds : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (electionUnder272 ∧ qualifyingImmovable ∧ electionEnds)

/-- T-0.1, s. 276. Requires statutory form and particulars for election or revocation. -/
def publicServiceElectionForm (law : Applicability)
    (electionOrRevocation prescribedFormAndInformation : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (electionOrRevocation → prescribedFormAndInformation)

/-- T-0.1, s. 277. Identifies gambling activity with section 279 exclusion. -/
def gamePrizeCommercialActivityGate (law : Applicability)
    (registrant coveredBy279 takesBetsOrConductsGames : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (registrant ∧ ¬ coveredBy279 ∧ takesBetsOrConductsGames)

/-- T-0.1, s. 278. Identifies prize awarded in the course of staging competitive event. -/
def competitiveEventPrizeGateway (law : Applicability)
    (organizedPromotedHostedOrStaged gavePrizeToCompetitor : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (organizedPromotedHostedOrStaged ∧ gavePrizeToCompetitor)

/-- T-0.1, s. 279. Requires prescribed net tax method for reporting period of prescribed registrant. -/
def prescribedRegistrantNetTaxMethod (law : Applicability)
    (requiredStatusAtAnyTime usedPrescribedMethod : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (requiredStatusAtAnyTime → usedPrescribedMethod)

/-- T-0.1, s. 279.1. Incorporates federal definitions for four named terms. -/
def qualifyingExternalChargeDefinitions (law : Applicability)
    (externalChargeOrConsiderationOrServiceOrTaxpayer assignedFederalMeaning : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (externalChargeOrConsiderationOrServiceOrTaxpayer → assignedFederalMeaning)

/-- T-0.1, s. 279.2. Identifies federally included expenses for corresponding provincial treatment. -/
def importTaxExpenseInclusionGate (law : Applicability)
    (includedInFederal2171Subsection2 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (includedInFederal2171Subsection2)

/-- T-0.1, s. 279.3. Identifies amount relevant to qualified taxpayer input calculation. -/
def qualifyingTaxpayerRefundAmountGate (law : Applicability)
    (qualifyingTaxpayer refundOrEligibleAmount specifiedAmount : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifyingTaxpayer ∧ refundOrEligibleAmount ∧ specifiedAmount)

/-- T-0.1, s. 279.4. Identifies tax relevant to separate qualified taxpayer input rule. -/
def qualifyingTaxpayerSpecifiedTaxGate (law : Applicability)
    (qualifyingTaxpayer refundOrEligibleAmount specifiedTax : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifyingTaxpayer ∧ refundOrEligibleAmount ∧ specifiedTax)

/-- T-0.1, s. 285. Identifies appropriation by individual registrant of business input. -/
def individualCommercialAppropriationGate (law : Applicability)
    (individualRegistrant acquiredOrProducedInCommercialActivity appropriatedForCoveredUse : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (individualRegistrant ∧ acquiredOrProducedInCommercialActivity ∧ appropriatedForCoveredUse)

/-- T-0.1, s. 286. Identifies appropriation by an enumerated entity. -/
def entityAppropriationGate (law : Applicability)
    (coveredEntityRegistrant appropriatedPropertyOrService : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (coveredEntityRegistrant ∧ appropriatedPropertyOrService)

/-- T-0.1, s. 287. Identifies transaction eligible for exception to sections 285 and 286. -/
def appropriationExceptionGate (law : Applicability)
    (propertyOrServiceAppropriated toPersonOrForBenefit classifiedException : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (propertyOrServiceAppropriated ∧ toPersonOrForBenefit ∧ classifiedException)

/-- T-0.1, s. 287.1. Identifies nonregistrant use change following zero-rated vehicle supply. -/
def nonregistrantZeroRatedVehicleChange (law : Applicability)
    (nonRegistrant vehicleSuppliedUnder1972 beginsSpecifiedUse : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (nonRegistrant ∧ vehicleSuppliedUnder1972 ∧ beginsSpecifiedUse)

/-- T-0.1, s. 287.2. Identifies registrant use change for zero-rated vehicle acquired or imported. -/
def registrantZeroRatedVehicleChange (law : Applicability)
    (registrant zeroRatedVehicleReceivedOrImported laterSpecifiedUse : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (registrant ∧ zeroRatedVehicleReceivedOrImported ∧ laterSpecifiedUse)

/-- T-0.1, s. 289.2. Incorporates federal pension active-member definition. -/
def activePensionMemberDefinition (law : Applicability)
    (activeUnderFederal8500Subsection1 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (activeUnderFederal8500Subsection1)

/-- T-0.1, s. 289.3. Identifies transactions subject to participating-employer supply rule. -/
def participatingEmployerInputGateway (law : Applicability)
    (propertyOrServiceSupplied participatingEmployer pensionPlan : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (propertyOrServiceSupplied ∧ participatingEmployer ∧ pensionPlan)

/-- T-0.1, s. 289.4. Identifies structural condition applicable to pension employer rules. -/
def participatingEmployerPlanGateway (law : Applicability)
    (participatingEmployer qualifyingPlanStructureThroughoutYear : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (participatingEmployer ∧ qualifyingPlanStructureThroughoutYear)

/-- T-0.1, s. 289.5. Identifies registrant-employer status for specified pension resource rule. -/
def participatingEmployerRegistrantGateway (law : Applicability)
    (registrant participatingEmployer sameTimeInFiscalYear : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (registrant ∧ participatingEmployer ∧ sameTimeInFiscalYear)

/-- T-0.1, s. 289.5.1. Identifies registrant acquisition of specified resource during particular year. -/
def specifiedPensionResourceAcquisition (law : Applicability)
    (registrant acquiredSpecifiedResourceInFiscalYear : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (registrant ∧ acquiredSpecifiedResourceInFiscalYear)

/-- T-0.1, s. 289.6. Identifies non-selected qualifying class subject to special pension input rule. -/
def nonSelectedPensionEmployerGateway (law : Applicability)
    (registrant participatingEmployer selectedQualifyingEmployer : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (registrant ∧ participatingEmployer ∧ ¬ selectedQualifyingEmployer)

/-- T-0.1, s. 289.6.1. Identifies registrant fiscal-year use subject to master pension provision. -/
def specifiedPensionConsumptionGateway (law : Applicability)
    (registrant consumesOrUsesDuringFiscalYear : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (registrant ∧ consumesOrUsesDuringFiscalYear)

/-- T-0.1, s. 289.7. Identifies non-qualifying participating employer for pension rule. -/
def nonQualifyingEmployerGateway (law : Applicability)
    (registrant participatingEmployer qualifyingEmployer : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (registrant ∧ participatingEmployer ∧ ¬ qualifyingEmployer)

/-- T-0.1, s. 289.7.1. Identifies fiscal-year use subject to pension deeming. -/
def specifiedResourceUseTiming (law : Applicability)
    (registrant consumesOrUsesResourceInFiscalYear : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (registrant ∧ consumesOrUsesResourceInFiscalYear)

/-- T-0.1, s. 289.8. Requires disclosure in prescribed form and manner for covered participating employer. -/
def participatingEmployerDisclosure (law : Applicability)
    (participatingEmployer sections2895To28971Apply providesPrescribedDisclosure : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ ((participatingEmployer ∧ sections2895To28971Apply) → providesPrescribedDisclosure)

/-- T-0.1, s. 289.8.0.1. Identifies relevant ministerial determination in net-tax assessment. -/
def pensionTaxAssessmentGateway (law : Applicability)
    (ministerAssessingNetTax determinesSpecifiedPensionSupplyTax : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (ministerAssessingNetTax ∧ determinesSpecifiedPensionSupplyTax)

/-- T-0.1, s. 289.8.1. Requires master pension factor disclosure in Minister's manner. -/
def masterPensionFactorDisclosure (law : Applicability)
    (masterPensionEntity providesFactorAsRequired : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (masterPensionEntity → providesFactorAsRequired)

/-- T-0.1, s. 289.8.2. Links special pension treatment to enumerated purposes. -/
def specialPensionFactorPurposeGateway (law : Applicability)
    (forEnumeratedSections appliesSpecialPensionFactorRule : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (forEnumeratedSections → appliesSpecialPensionFactorRule)

/-- T-0.1, s. 289.9. Identifies eligible joint election parties. -/
def pensionEntityJointElectionGateway (law : Applicability)
    (participatingEmployer pensionEntity samePlan jointElection : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (participatingEmployer ∧ pensionEntity ∧ samePlan ∧ jointElection)

/-- T-0.1, s. 289.9.1. Identifies master pension entity election parties. -/
def masterPensionEntityJointElection (law : Applicability)
    (participatingEmployer masterPensionEntity samePlan jointElection : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (participatingEmployer ∧ masterPensionEntity ∧ samePlan ∧ jointElection)

/-- T-0.1, s. 289.9.2. Requires prescribed form and information for either election. -/
def jointPensionElectionForm (law : Applicability)
    (jointElectionUnder2899Or28991 prescribedFormAndInformation : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (jointElectionUnder2899Or28991 → prescribedFormAndInformation)

/-- T-0.1, s. 289.10. Identifies parties and joint election subject to termination rule. -/
def jointPensionElectionEndGateway (law : Applicability)
    (existingElection employerAndOtherPerson : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (existingElection ∧ employerAndOtherPerson)

/-- T-0.1, s. 289.11. Identifies written notice to participating employer. -/
def ministerialNoticeOfIntent (law : Applicability)
    (participatingEmployer writtenMinisterialNotice : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (participatingEmployer ∧ writtenMinisterialNotice)

end QuebecLaw.QuebecSalesTax.Provisions571To690
