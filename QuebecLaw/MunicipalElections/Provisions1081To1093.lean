namespace QuebecLaw.MunicipalElections.Provisions1081To1093

/-- E-2.2, s. 877: Prior list or valuation-roll schedule deemed the operative list until new list takes effect. -/
def MunicipalLegacyListDeemedInForce (itemUsedAtLastElectionIsListOrValuationRollSchedule newActListInForce : Prop) : Prop :=
  itemUsedAtLastElectionIsListOrValuationRollSchedule ∧ ¬ newActListInForce

/-- E-2.2, s. 878: Historical C-19 tariff applies with adaptations pending the section 580 tariff. -/
def MunicipalLegacyElectionTariffApplies (electionOrReferendumUnderAct tariffUnderSection580InForce : Prop) : Prop :=
  electionOrReferendumUnderAct ∧ ¬ tariffUnderSection580InForce

/-- E-2.2, s. 880: Historical E-3.2 tariff applies to extent consistent pending section 584 tariff. -/
def MunicipalLegacyRecountTariffApplies (recountUnderAct tariffUnderSection584InForce legacyTariffConsistent : Prop) : Prop :=
  recountUnderAct ∧ ¬ tariffUnderSection584InForce ∧ legacyTariffConsistent

/-- E-2.2, s. 881: Historical preparatory window open after June 23, 1987 and before January 1, 1988. -/
def MunicipalElectionPreparatoryActDateGate (coveredActToGivePromptEffectToAct : Prop) (actDate : Nat) : Prop :=
  coveredActToGivePromptEffectToAct ∧ 19870623 < actDate ∧ actDate < 19880101

/-- E-2.2, s. 882: Shared continuation gate for proceedings started before December 31, 1987. -/
def MunicipalLegacyProceedingContinuationCommonGate (proceedingStartedBeforeDecember31Of1987 commencedUnderAffectedProvision cannotContinueUnderNewAct proceedsUnderInterpretationActException : Prop) : Prop :=
  proceedingStartedBeforeDecember31Of1987 ∧ commencedUnderAffectedProvision ∧ cannotContinueUnderNewAct ∧ ¬ proceedsUnderInterpretationActException

/-- E-2.2, s. 883: Qualifying legacy instruments continue until expiry, purpose achieved or statutory replacement or repeal. -/
def MunicipalLegacyInstrumentRemainsInForce (inForceOnDecember31Of1987 madeUnderReplacedOrRepealedProvision effectExpired objectAchieved replacedOrRepealedByAct : Prop) : Prop :=
  inForceOnDecember31Of1987 ∧ madeUnderReplacedOrRepealedProvision ∧ ¬ (effectExpired ∨ objectAchieved ∨ replacedOrRepealedByAct)

/-- E-2.2, s. 884: Preserves relevant prior acts. -/
def MunicipalLegacyElectionActRetainsEffect (performedBeforeJanuary1Of1988 underReplacedOrRepealedProvision stillRelevant : Prop) : Prop :=
  performedBeforeJanuary1Of1988 ∧ underReplacedOrRepealedProvision ∧ stillRelevant

/-- E-2.2, s. 885: Ordinary appointment continuation until expiry or other lawful cessation. -/
def MunicipalLegacyAppointeeOrdinaryContinuationApplies (inOfficeOnDecember31Of1987 appointedUnderReplacedOrRepealedProvision termExpired replacedOrOtherwiseCeased : Prop) : Prop :=
  inOfficeOnDecember31Of1987 ∧ appointedUnderReplacedOrRepealedProvision ∧ ¬ termExpired ∧ ¬ replacedOrOtherwiseCeased

/-- E-2.2, s. 886: Annual activity reports to Assembly President by September 30. -/
def MunicipalElectionActivitiesAnnualReportTimingSatisfied (chiefAndCommissionReportedToAssemblyPresident bySeptember30 : Prop) : Prop :=
  chiefAndCommissionReportedToAssemblyPresident ∧ bySeptember30

/-- E-2.2, s. 887: Archived designation of administering minister. -/
def municipalElectionActArchivedAdministeringMinister  : String :=
  "Minister of Municipal Affairs, Regions and Land Occupancy"

/-- E-2.2, s. 888: Enumerates provisions that apply despite section 9 of A-2.1. -/
def MunicipalElectionListedProvisionOverridesAccessActSection9 (electionActSection : String) : Prop :=
  electionActSection = "261" ∨ electionActSection = "579" ∨ electionActSection = "659.0.1" ∨ electionActSection = "659.0.2"

end QuebecLaw.MunicipalElections.Provisions1081To1093
