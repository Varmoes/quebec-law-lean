namespace QuebecLaw.StateDomainLands.Provisions079To104

/-- T-8.1, s. 52. Gratuitous transfer of designated usufruct to Canada in trust. -/
def designatedUsufructTransferComplies (ministerDesignated landTransferredGratuitously canadaAdministersInTrust conditionsComplied : Prop) : Prop :=
  ministerDesignated ∧ landTransferredGratuitously ∧ canadaAdministersInTrust ∧ conditionsComplied

/-- T-8.1, s. 53. General access subject to statutory limits and regulatory rules on ministerially administered land. -/
def stateLandAccessGate (generalProhibition ministerHasAuthority regulatoryRulesMet : Prop) : Prop :=
  ¬ generalProhibition ∧ (ministerHasAuthority → regulatoryRulesMet)

/-- T-8.1, s. 54. Authorization or exception for covered works. -/
def landImprovementAuthorizationGate (ministerAuthorized statutoryRightOrDuty regulatoryExemption : Prop) : Prop :=
  ministerAuthorized ∨ statutoryRightOrDuty ∨ regulatoryExemption

/-- T-8.1, s. 55. Prior written Ministerial authorization trigger. -/
def stateRoadAuthorizationRequired (roadConstructionOrImprovement stateLand forestOrMiningRoad : Prop) : Prop :=
  roadConstructionOrImprovement ∧ stateLand ∧ ¬ forestOrMiningRoad

/-- T-8.1, s. 56. Regulatory obligations for permit holder. -/
def authorizedRoadRegulatoryDutyComplies (authorizationHolder applicableRulesComplied : Prop) : Prop :=
  authorizationHolder → applicableRulesComplied

/-- T-8.1, s. 57. Constructed road forms part of the domain of the State. -/
def constructedRoadBelongsToStateDomain (constructedInStateDomain : Prop) : Prop :=
  constructedInStateDomain

/-- T-8.1, s. 58. Public use of covered road subject to restrictions and regulations. -/
def authorizedRoadUsePermitted (constructedUnderSection55 compliesWithRegulations accessRestrictedOrProhibited : Prop) : Prop :=
  constructedUnderSection55 ∧ compliesWithRegulations ∧ ¬ accessRestrictedOrProhibited

/-- T-8.1, s. 59. Bar for user damages from covered road defects. -/
def roadDefectDamagesClaimBarApplies (roadUser damageFromCoveredRoadDefect : Prop) : Prop :=
  roadUser ∧ damageFromCoveredRoadDefect

/-- T-8.1, s. 60. Authority, service and six clear days’ notice. -/
def evictionApplicationNoticeGate (authorityOverLand servedOnAllegedUnlawfulOccupant : Prop) (clearDaysNotice : Nat) : Prop :=
  authorityOverLand ∧ servedOnAllegedUnlawfulOccupant ∧ 6 ≤ clearDaysNotice

/-- T-8.1, s. 61. Tenth day after judgment becomes executory. -/
def stateDevolutionDayAfterExecutableJudgment : Nat :=
  10

/-- T-8.1, s. 62. Unknown-owner possession route after seven months’ notice. -/
def unlawfulBuildingTakingPossessionAvailable (ministerHasAuthority unlawfullyErected ownerUnknown adequateNoticePosted : Prop) (monthsElapsed : Nat) : Prop :=
  ministerHasAuthority ∧ unlawfullyErected ∧ ownerUnknown ∧ adequateNoticePosted ∧ 7 ≤ monthsElapsed

/-- T-8.1, s. 62.1. Successor continues an instituted §60 or §62 procedure. -/
def successorMinisterContinuesProcedure (authorityTransferred afterApplicationOrPossessionBegan : Prop) : Prop :=
  authorityTransferred ∧ afterApplicationOrPossessionBegan

/-- T-8.1, s. 63. Cancellation following breach and corrective default. -/
def cancellationAfterBreachAvailable (conditionBreached orderedCorrectionsNotTakenWithinTime : Prop) : Prop :=
  conditionBreached ∧ orderedCorrectionsNotTakenWithinTime

/-- T-8.1, s. 64. Forfeiture consequence of §63 cancellation. -/
def cancellationEffectIncludesForfeiture (section63Cancellation : Prop) : Prop :=
  section63Cancellation

/-- T-8.1, s. 65. Mistake and public-interest cancellation grounds. -/
def stateDispositionCancellationAvailable (issuedByMistake assignmentOrLease publicInterestRequires : Prop) : Prop :=
  issuedByMistake ∨ (assignmentOrLease ∧ publicInterestRequires)

/-- T-8.1, s. 66. Registered mail and publication/posting where required, with 30-day wait. -/
def stateRightCancellationNoticeGate (lastAddressRegisteredMail lettersPatent publicationAndPosting : Prop) (daysAfterStatutoryTrigger : Nat) : Prop :=
  lastAddressRegisteredMail ∧ (lettersPatent → publicationAndPosting) ∧ 30 ≤ daysAfterStatutoryTrigger

/-- T-8.1, s. 67. Fine bands for §53 contraventions. -/
def accessContraventionFineBounds (repeatConviction : Bool) : Nat × Nat :=
  if repeatConviction then (100, 400) else (50, 200)

/-- T-8.1, s. 68. Fine bands for §§54–55 and §63 contraventions. -/
def constructionOrCorrectionFineBounds (repeatConviction : Bool) : Nat × Nat :=
  if repeatConviction then (200, 1000) else (100, 500)

/-- T-8.1, s. 69. Fine band for contravention of a prescription under §71(11). -/
def designatedRegulatoryOffenceFineBounds : Nat × Nat :=
  (100, 200)

/-- T-8.1, s. 71. Selected regulatory subjects. -/
def selectedRegulatorySubjectsAuthorized (financialTerms accessAndStay designatedRegulatoryOffences : Prop) : Prop :=
  financialTerms ∨ accessAndStay ∨ designatedRegulatoryOffences

/-- T-8.1, s. 72. Municipal notice and Land Registrar notice for letters patent. -/
def ministerialLandInstrumentNotificationComplies (concernedMunicipalitiesNotified isLettersPatent landRegistrarNotified : Prop) : Prop :=
  concernedMunicipalitiesNotified ∧ (isLettersPatent → landRegistrarNotified)

/-- T-8.1, s. 72.1. Simplified publication route for qualifying pre-1994 instruments. -/
def legacyLettersPatentPublicationAvailable (issuedBeforeJanuary1994 coveredInstrumentOrModification : Prop) : Prop :=
  issuedBeforeJanuary1994 ∧ coveredInstrumentOrModification

/-- T-8.1, s. 74. Historical-only authorization by order for qualified lands or rights. -/
def historicalTransitionalOrderAvailable (verifiedHistoricalApplicability beforeDecember1987Sunset qualifiesUnderFormerT9Section19 : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ beforeDecember1987Sunset ∧ qualifiesUnderFormerT9Section19

end QuebecLaw.StateDomainLands.Provisions079To104
