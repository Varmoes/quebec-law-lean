namespace QuebecLaw.AgriculturalLand.AgriculturalLand2025Transitions

/-- Date keys are verified calendar dates encoded as YYYYMMDD. -/
abbrev DateKey := Nat

def assent : DateKey := 20250325

def retroactiveEffect : DateKey := 20241205

inductive PendingApplicationAmendment where
  | s58_1 | s58_2 | s58_4 | s60_1 | s61_1 | s61_2 | s61_3 | s61_4
  | s61_5 | s62_2 | s65 | s65_0_2 | s65_0_3 | s65_1

/-- Annual Act s. 103. Every constructor is an amended rule excluded by this transition. -/
def excludedFromPendingApplication (_ : PendingApplicationAmendment)
    (pendingBeforeCommissionAtAssent : Prop) : Prop :=
  pendingBeforeCommissionAtAssent

inductive PreliminaryIntentAmendment where
  | s11SecondParagraph | s59_3 | s62

/-- Annual Act s. 104. The predicate concerns the pending-application branch. -/
def appliesToPendingApplication (_ : PreliminaryIntentAmendment)
    (pendingBeforeCommissionAtAssent preliminaryIntentGivenAtAssent : Prop) : Prop :=
  pendingBeforeCommissionAtAssent ∧ ¬ preliminaryIntentGivenAtAssent

/-- Annual Act s. 105. The five-year clock for pre-assent decisions starts at assent. -/
def preAssentDecisionClock (decision : DateKey) : Option (DateKey × Nat) :=
  if decision < assent then some (assent, 5) else none

/-- Annual Act s. 106. Temporary discretion to refuse on the sole specified ground. -/
def mayRejectExclusionForAvailableArea
    (applicationFromCoveredMunicipalityOrCommunity revisedPlanUnderDirections
      appropriateAvailableAreaExists : Prop) : Prop :=
  applicationFromCoveredMunicipalityOrCommunity ∧ ¬ revisedPlanUnderDirections ∧
    appropriateAvailableAreaExists

/-- Annual Act s. 107. The decision date and recalculated 24-month window are legal inputs. -/
def amendedInclusionOrExclusionRuleApplies
    (governmentOrCommissionLotDecision withinPrecedingTwentyFourMonths : Prop) : Prop :=
  governmentOrCommissionLotDecision ∧ withinPrecedingTwentyFourMonths

/-- Annual Act s. 108. Extension in years under this section. -/
def permitExtensionYears (issued : DateKey)
    (commissionSection70Permit inForceAtAssent : Bool) : Nat :=
  if issued < assent ∧ commissionSection70Permit = true ∧ inForceAtAssent = true then 1 else 0

/-- Annual Act s. 109. Here the verified cutoff is when the first regulation was made. -/
def transitionalInvestmentFundProhibition (date : DateKey)
    (withinVerifiedPeriodBeforeRegulationMade securitiesActInvestmentFund : Prop) : Prop :=
  retroactiveEffect ≤ date ∧ withinVerifiedPeriodBeforeRegulationMade ∧ securitiesActInvestmentFund

/-- Annual Act s. 110. Elapsed time is measured at assent against the statutory trigger. -/
def useDeemedConsistent
    (nonResidential declarationRequired moreThanFiveYearsSinceApplicableTrigger : Prop) : Prop :=
  nonResidential ∧ ¬ declarationRequired ∧ moreThanFiveYearsSinceApplicableTrigger

/-- Annual Act s. 111. Each fact includes its own statutory timing and source qualifications. -/
def exemptFromSection101_2
    (heldCoveredComplianceNotice sentCoveredDeclaration issuedCoveredAdditionPermit : Prop) : Prop :=
  heldCoveredComplianceNotice ∨ sentCoveredDeclaration ∨ issuedCoveredAdditionPermit

/-- Annual Act s. 112. A five-year period from assent for a person covered by s. 111. -/
def constructionStartWindow (coveredBySection111 : Bool) : Option (DateKey × Nat) :=
  if coveredBySection111 then some (assent, 5) else none

inductive RetroactiveProvision where
  | s79_0_3 | s79_0_6FirstParagraphSubparagraph1 | s79_0_6FirstParagraphSubparagraph2
  | s101_2 | s105_5 | scheduleB

/-- Annual Act s. 113. Legal effect date for the listed integrated provisions. -/
def retroactiveProvisionEffect (_ : RetroactiveProvision) : DateKey :=
  retroactiveEffect

inductive CommencementGroup where
  | general | firstRegulation79_0_1 | firstRegulation79_0_6FirstParagraphSubparagraph3
  | firstRegulation86_2FirstParagraph

/-- Annual Act s. 114. For an exception, provide the verified first regulation's in-force date. -/
def commencement (group : CommencementGroup) (verifiedFirstRegulationDate : Option DateKey) :
    Option DateKey :=
  match group with
  | .general => some assent
  | .firstRegulation79_0_1 | .firstRegulation79_0_6FirstParagraphSubparagraph3
  | .firstRegulation86_2FirstParagraph => verifiedFirstRegulationDate

end QuebecLaw.AgriculturalLand.AgriculturalLand2025Transitions
