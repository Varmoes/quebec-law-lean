namespace QuebecLaw.MunicipalAgglomerations.Provisions276To330

/-- E-20.001, s. 138. Power to prescribe commission creation process; pertinent §136 rules and adaptations remain open. -/
def orderMayRegulateCommissionCreation (urbanAgglomerationOrder concernsAgglomerationCommissionEstablishment : Prop) : Prop := urbanAgglomerationOrder ∧ concernsAgglomerationCommissionEstablishment

/-- E-20.001, s. 139. Enumerated employment-condition subjects; additional expense allocation rules remain open. -/
def orderEmploymentConditionRulesComplete (remunerationAndCompensation reimbursement lossIncomeAndTerminationAllowances pension : Prop) : Prop := remunerationAndCompensation ∧ reimbursement ∧ lossIncomeAndTerminationAllowances ∧ pension

/-- E-20.001, s. 140. Order may take up and adapt qualifying removed provisions; history and adaptation remain external. -/
def removedCharterProvisionMayBeTakenUp (removedUnder132 concernsAgglomerationPower : Prop) : Prop := removedUnder132 ∧ concernsAgglomerationPower

/-- E-20.001, s. 141. Rules substituting the two F-2.1 §205.1 figures. -/
def orderMustPrescribeTaxFigureReplacement (coveredUrbanAgglomerationOrder : Prop) : Prop := coveredUrbanAgglomerationOrder

/-- E-20.001, s. 142. Three statutory ways to identify the arterial network. -/
def arterialNetworkIdentificationAllowed (listedNamesAndNumbers illustration referencedDocument : Prop) : Prop := listedNamesAndNumbers ∨ illustration ∨ referencedDocument

/-- E-20.001, s. 143. Limited geographic scope and identification by illustration or reference. -/
def orderMayIdentifyNonlocalMains (montrealQuebecOrLongueuil nonlocalMains mapOrReferencedIllustration : Prop) : Prop := montrealQuebecOrLongueuil ∧ nonlocalMains ∧ mapOrReferencedIllustration

/-- E-20.001, s. 144. Continuity of order-prescribed rule deemed council-made for qualifying listed infrastructure, equipment or activities; §§40–41 details remain open. -/
def collectiveInterestInventoryRuleApplies (qualifyingListedElement replacedByCouncil : Prop) : Prop := qualifyingListedElement ∧ ¬ replacedByCouncil

/-- E-20.001, s. 145. Mandatory list for assets and liabilities transferred to each reconstituted municipality. -/
def orderHasTransferredAssetLiabilityList (includesList incorporatesByReference : Prop) : Prop := includesList ∨ incorporatesByReference

/-- E-20.001, s. 146. Order may distinguish retained items by their connection to agglomeration powers. -/
def orderMayDistinguishRetainedAssetLiability (remainsWithCentralMunicipality distinguishesAgglomerationPowerConnection : Prop) : Prop := remainsWithCentralMunicipality ∧ distinguishesAgglomerationPowerConnection

/-- E-20.001, s. 147. Continuity power for nonterminated plan within specified period. -/
def orderMayMaintainPensionPlan (planNotTerminatedImmediatelyBeforeReorganization transitionPeriodSpecified : Prop) : Prop := planNotTerminatedImmediatelyBeforeReorganization ∧ transitionPeriodSpecified

/-- E-20.001, s. 147.1. Limited pre-reorganization decision-facilitation power; qualifying amendments and early publication consequences remain external. -/
def orderMayAdjustReorganizationBylawProcess (solePurposeAnticipatoryDecisionFacilitation listedAdjustment : Prop) : Prop := solePurposeAnticipatoryDecisionFacilitation ∧ listedAdjustment

/-- E-20.001, s. 147.2. Continuity despite statutory power sharing for specified subject and period. -/
def orderMayPreservePreReorganizationSituation (facilitatesTransition specifiedSubject specifiedPeriod : Prop) : Prop := facilitatesTransition ∧ specifiedSubject ∧ specifiedPeriod

/-- E-20.001, s. 147.3. Deeming of preceding-year budget or its central-municipality part for specified purposes. -/
def documentMayBeDeemedPreviousYearBudget (qualifyingDocument orderPrescribesDeeming purposeListed : Prop) : Prop := qualifyingDocument ∧ orderPrescribesDeeming ∧ purposeListed

/-- E-20.001, s. 163. Continuity of C-11 §29.1 recognition. -/
def reconstitutedMunicipalityDeemedRecognized (correspondingFormerMunicipalTerritory formerMunicipalityRecognizedImmediatelyBeforeCityConstitution : Prop) : Prop := correspondingFormerMunicipalTerritory ∧ formerMunicipalityRecognizedImmediatelyBeforeCityConstitution

/-- E-20.001, s. 164. Regular council and exclusion of agglomeration matters. -/
def centralCouncilDevelopmentPlanScope (charterConfersPowerOrDuty actByRegularCouncil includesAgglomerationMatter : Prop) : Prop := charterConfersPowerOrDuty ∧ actByRegularCouncil ∧ ¬ includesAgglomerationMatter

/-- E-20.001, s. 165. Deeming only to extent of delegation to Montréal; actual scope remains external. -/
def delegatedMetropolitanPowerDeemedAgglomeration (specifiedEnvironmentalJurisdiction delegatedToVilleDeMontreal : Prop) : Prop := specifiedEnvironmentalJurisdiction ∧ delegatedToVilleDeMontreal

/-- E-20.001, s. 165.1. Exclusive central-municipality agglomeration agreement power. -/
def foodInspectionAgreementWithinCentralPower (centralMunicipality qualifyingMinisterialAgreement : Prop) : Prop := centralMunicipality ∧ qualifyingMinisterialAgreement

/-- E-20.001, s. 166. Definition of “Act” for this chapter only. -/
def municipalTaxationActChapterReference : String := "F-2.1"

/-- E-20.001, s. 167. Three-year schedule once cohort start verified. -/
def firstAssessmentRollFiscalYears (firstYear : Nat) : List Nat := [firstYear, firstYear + 1, firstYear + 2]

/-- E-20.001, s. 168. Deemed roll year for the second and third §167 cohorts. -/
def transitionalCityRollDeemedApplicationYear (cohort fiscalYear : Nat) : Option Nat := if cohort = 2 && fiscalYear = 2006 then some 3 else if cohort = 3 && fiscalYear = 2006 then some 2 else if cohort = 3 && fiscalYear = 2007 then some 3 else none

/-- E-20.001, s. 169. Updated predecessor roll applies at agglomeration level for specified prior year. -/
def formerCityRollIsAgglomerationRoll (updatedCityRoll priorFiscalYearUnder168 : Prop) : Prop := updatedCityRoll ∧ priorFiscalYearUnder168

/-- E-20.001, s. 170. Separate summary duty for each covered part. -/
def assessorMustSummarizeRelatedMunicipalRollPart (cityRollPartIsRelatedMunicipalRoll : Prop) : Prop := cityRollPartIsRelatedMunicipalRoll

/-- E-20.001, s. 171. Coefficient-use gate for specified categories and relevant years. -/
def transitionalSpecificTaxRateCoefficientApplies (coveredCouncilUsesRateScheme specifiedFiscalYear coveredImmovableCategory : Prop) : Prop := coveredCouncilUsesRateScheme ∧ specifiedFiscalYear ∧ coveredImmovableCategory

/-- E-20.001, s. 172. Prior-roll substitution for taxable value averaging. -/
def averagingUsesLocalPartOf2005CityRoll (section167FirstCohort appliedAveragingToJanuary2006Roll : Prop) : Prop := section167FirstCohort ∧ appliedAveragingToJanuary2006Roll

/-- E-20.001, s. 173. Limited statutory power bar for initial roll years. -/
def initialCohortAbatementSurchargePowerBar (section167FirstCohort withinInitialRelatedMunicipalRoll : Prop) : Prop := section167FirstCohort ∧ withinInitialRelatedMunicipalRoll

/-- E-20.001, s. 174. Prior-roll substitution for transitional diversification in 2006 or 2007. -/
def transitionalRateDiversificationUses2005RollPart (section167FirstCohort diversificationUsed : Prop) (fiscalYear : Nat) : Prop := section167FirstCohort ∧ diversificationUsed ∧ (fiscalYear = 2006 ∨ fiscalYear = 2007)

/-- E-20.001, s. 176. Deadline before May 1, 2006. -/
def equalizationAssessorFormSentTimely (qualifying2006EqualizationForm : Prop) (sentDate : Nat) : Prop := qualifying2006EqualizationForm ∧ sentDate < 20060501

/-- E-20.001, s. 177. Estimate and territorial basis for advance determination. -/
def advancedPopulationEstimateGate (usesInstitutEstimate reflectsTerritoryAfterReorganization : Prop) : Prop := usesInstitutEstimate ∧ reflectsTerritoryAfterReorganization

/-- E-20.001, s. 178. Majority sworn prerequisite for preparatory acts effective at reorganization. -/
def relatedCouncilMayActInAnticipation (coveredElection fiscalYearPreparatoryAct delayedEffectAtReorganization : Prop) (sworn elected : Nat) : Prop := coveredElection ∧ fiscalYearPreparatoryAct ∧ delayedEffectAtReorganization ∧ elected < 2 * sworn ∧ sworn ≤ elected

/-- E-20.001, s. 178.1. Cross-reorganization contract gate. -/
def reconstitutedCouncilMayContractAcrossReorganization (duringPreReorganizationWindow coveredContract councilConsidersTerritorialPreApplicationAppropriate spansReorganization : Prop) : Prop := duringPreReorganizationWindow ∧ coveredContract ∧ councilConsidersTerritorialPreApplicationAppropriate ∧ spansReorganization

/-- E-20.001, s. 178.2. Adapted early contract route for central municipality. -/
def centralMunicipalityAdaptedContractRuleApplies (coveredElectedCouncil duringSection178Period coveredContract preReorganizationApplicationAppropriate : Prop) : Prop := coveredElectedCouncil ∧ duringSection178Period ∧ coveredContract ∧ preReorganizationApplicationAppropriate

/-- E-20.001, s. 179. Later-of establishment gate. -/
def agglomerationCouncilEstablishmentEarliest (allRelatedCouncilsOperational allElectedRelatedMayorsSworn : Prop) : Prop := allRelatedCouncilsOperational ∧ allElectedRelatedMayorsSworn

/-- E-20.001, s. 179.1. Adapted early contracting gate. -/
def agglomerationCouncilAdaptedContractRuleApplies (earlyAgglomerationCouncil duringSection179Period coveredContract preReorganizationApplicationAppropriate : Prop) : Prop := earlyAgglomerationCouncil ∧ duringSection179Period ∧ coveredContract ∧ preReorganizationApplicationAppropriate

/-- E-20.001, s. 180. Concurrent position holding during transition. -/
def mayHoldLegacyAndNewCouncilPositionsConcurrently (termFromSection121ElectionBegun reorganizationOccurred : Prop) : Prop := termFromSection121ElectionBegun ∧ ¬ reorganizationOccurred

/-- E-20.001, s. 181. Permission for retroactivity to date council could act. -/
def remunerationRetroactivityMayBeginAtEarlyCouncilAuthority (coveredRemunerationInstrument effectiveDateMatchesCouncilFirstAuthority : Prop) : Prop := coveredRemunerationInstrument ∧ effectiveDateMatchesCouncilFirstAuthority

/-- E-20.001, s. 182. Commencement of Titles II–IV and §§148–154 and 163–165.1 on reorganization of the corresponding city. -/
def specifiedFrameworkAppliesAtReorganization (coveredTitleOrSection cityReorganized : Prop) : Prop := coveredTitleOrSection ∧ cityReorganized

/-- E-20.001, s. 183. Retroactive effect from December 18, 2003, for named original sections. -/
def sections156_157_160Through162EffectDate : Nat := 20031218

/-- E-20.001, s. 184. Retroactive effect from November 11, 2004, for original §159. -/
def section159EffectDate : Nat := 20041111

end QuebecLaw.MunicipalAgglomerations.Provisions276To330
