namespace QuebecLaw.MunicipalTerritory.Provisions441To484

/-- O-9, s. 271. General local corporation substitution. -/
def legacyLocalCorporationReadAsLocalMunicipality (otherAct usesTermInSpecifiedLocalCorporationSense : Prop) : Prop :=
  otherAct ∧ usesTermInSpecifiedLocalCorporationSense

/-- O-9, s. 272. Priority to O-9 over conflicting classified older provisions. -/
def historicInstrumentProvisionInoperative (inForceOnDecember311988 statutoryInstrument conflictsWithAct : Prop) : Prop :=
  inForceOnDecember311988 ∧ statutoryInstrument ∧ conflictsWithAct

/-- O-9, s. 273. Continued inoperability after removal of former C-19 rule. -/
def historicMunicipalCharterProvisionRemainsInoperative (inoperativeAtCutoffUnderFormerCitiesAndTownsProvision : Prop) : Prop :=
  inoperativeAtCutoffUnderFormerCitiesAndTownsProvision

/-- O-9, s. 274. Redirect to O-9 counterpart where one exists. -/
def legacyStatutoryReferenceRedirects (lawReferencesReplacedOrRepealedProvision correspondingProvisionExists : Prop) : Prop :=
  lawReferencesReplacedOrRepealedProvision ∧ correspondingProvisionExists

/-- O-9, s. 275. Continuance of eligible prior municipality, excluding O-8 municipalities. -/
def pre1989MunicipalityContinues (incorporatedBeforeJanuary1989 incorporatedUnderO8 : Prop) : Prop :=
  incorporatedBeforeJanuary1989 ∧ ¬ incorporatedUnderO8

/-- O-9, s. 276. Municipal Code continuance subject to C-19 §§15–26 and O-9 §§210.3.1–210.3.12. -/
def municipalCodeGovernanceContinues (governedByCodeAt1988Cutoff statutoryException : Prop) : Prop :=
  governedByCodeAt1988Cutoff ∧ ¬ statutoryException

/-- O-9, s. 277. Continuance under C-19 for covered historic municipality. -/
def citiesAndTownsActGovernanceContinues (governedByCitiesAndTownsActAt1988Cutoff : Prop) : Prop :=
  governedByCitiesAndTownsActAt1988Cutoff

/-- O-9, s. 278. Survival of applicable Montréal or Québec charter. -/
def cityCharterGovernanceContinues (governedByMontrealOrQuebecCharterAt1988Cutoff : Prop) : Prop :=
  governedByMontrealOrQuebecCharterAt1988Cutoff

/-- O-9, s. 279. Historical Ministerial power on qualifying application for water boundary extension. -/
def historicWaterBoundaryExtensionPower (verifiedHistoricalProcedureApplies localMunicipalityApplied boundedByWater : Prop) : Prop :=
  verifiedHistoricalProcedureApplies ∧ localMunicipalityApplied ∧ boundedByWater

/-- O-9, s. 280. Historical resolution and survey filing before January 1, 1993. -/
def historicalWaterBoundaryResolutionFilingComplies (beforeJanuary11993 certifiedCopySent originalDescriptionAndSurveyPlanSent : Prop) : Prop :=
  beforeJanuary11993 ∧ certifiedCopySent ∧ originalDescriptionAndSurveyPlanSent

/-- O-9, s. 281. Gazette notice and approved boundary description. -/
def historicalWaterBoundaryDecisionNoticeComplies (validHistoricalDecision publishedInGazette ministryPreparedDescriptionIncluded : Prop) : Prop :=
  validHistoricalDecision ∧ publishedInGazette ∧ ministryPreparedDescriptionIncluded

/-- O-9, s. 282. Publication or later prescribed date for qualifying historical decision. -/
def waterBoundaryDecisionCommencementDay (publicationDay : Nat) (laterIndicatedDay : Option Nat) : Nat :=
  max publicationDay (laterIndicatedDay.getD publicationDay)

/-- O-9, s. 283. Clerk’s prompt post-effect public notice. -/
def historicalWaterBoundaryPublicNoticeRequired (validHistoricalDecisionInForce : Prop) : Prop :=
  validHistoricalDecisionInForce

/-- O-9, s. 284. Historic water jurisdiction continues until December 31, 1992 or entry into force of applicable §279 decision. -/
def historicWaterJurisdictionContinues (qualifiedHistoricalWaterJurisdiction beforeApplicableTransitionalEnd : Prop) : Prop :=
  qualifiedHistoricalWaterJurisdiction ∧ beforeApplicableTransitionalEnd

/-- O-9, s. 285. Education Act incorporation deeming for qualifying mining school entities. -/
def historicMiningSchoolEntityDeemedIncorporatedUnderEducationAct (entityEstablishedUnderV7Section15 : Prop) : Prop :=
  entityEstablishedUnderV7Section15

/-- O-9, s. 286. Continuation under former law for qualifying proceedings filed by cutoff. -/
def legacyProceedingMayContinueUnderFormerRule (institutedByDecember311988 broughtUnderAffectedProvision cannotContinueUnderNewAct : Prop) : Prop :=
  institutedByDecember311988 ∧ broughtUnderAffectedProvision ∧ cannotContinueUnderNewAct

/-- O-9, s. 287. Continued validity until statutory endpoint and deemed counterpart authority. -/
def legacyInstrumentRemainsInForce (instrumentInForceAt1988Cutoff underReplacedOrRepealedProvision cessationPurposeAttainedOrReplacement : Prop) : Prop :=
  instrumentInForceAt1988Cutoff ∧ underReplacedOrRepealedProvision ∧ ¬ cessationPurposeAttainedOrReplacement

/-- O-9, s. 288. Preserved historical act if expedient, with regrouping unit exception. -/
def legacyActRetainsEffect (performedBeforeJanuary1989 underAffectedProvision remainsExpedient excludedRegroupingUnit : Prop) : Prop :=
  performedBeforeJanuary1989 ∧ underAffectedProvision ∧ remainsExpedient ∧ ¬ excludedRegroupingUnit

/-- O-9, s. 289. Minister of Labour for specified chapter; municipal affairs minister otherwise. -/
def responsibleMinisterIsLabour (inTitleIIChapterV1 : Prop) : Prop :=
  inTitleIIChapterV1

end QuebecLaw.MunicipalTerritory.Provisions441To484
