namespace QuebecLaw.EnvironmentQuality.WaterWithdrawalEnforcement

/-- §74. Outer protection zone for the classified Category 1 withdrawal. -/
def outerZoneRequired (categoryOne : Prop) : Prop := categoryOne

/-- §75. Ordinary reporting intervals in years. The first runs from the
beginning of operations, the second from filing the first report. -/
def ordinaryReportIntervalYears (reportsAlreadySent : Nat) : Nat :=
  match reportsAlreadySent with
  | 0 => 6
  | 1 => 9
  | _ => 5

/-- §75. Paragraphs 4–7 are the listed exceptions to public report information. -/
def reportFieldPublic (field : Fin 7) : Prop := field.val < 3

inductive SpecialTerritoryMunicipality where
  | mercier | saintIsidore | sainteMartine | saintUrbainPremier
  deriving DecidableEq, Repr

/-- §76. The four municipalities within this chapter. -/
def specialTerritoryMunicipalities : List SpecialTerritoryMunicipality :=
  [.mercier, .saintIsidore, .sainteMartine, .saintUrbainPremier]

/-- §77. Legal prohibition and authorized rehabilitation exception. -/
def coveredActivityProhibited
    (inSchedulePerimeter coveredActivity authorizedForRehabilitation : Prop) : Prop :=
  inSchedulePerimeter ∧ coveredActivity ∧ ¬ authorizedForRehabilitation

/-- §78. Compliance gate using classified geographic, facility and standard facts. -/
def coveredWellStandardSatisfied
    (inChapterMunicipality outsidePerimeter bedrockTubeWell meetsStandard : Prop) : Prop :=
  inChapterMunicipality ∧ outsidePerimeter ∧ bedrockTubeWell → meetsStandard

/-- §79. Notification and records obligations following a classified event. -/
def monitoringDisclosureComplies
    (detected ministerNotifiedImmediately statementWithinThirtyDays
      registerRetainedFiveYears requested registerSupplied : Prop) : Prop :=
  (detected → ministerNotifiedImmediately ∧ statementWithinThirtyDays) ∧
    registerRetainedFiveYears ∧ (requested → registerSupplied)

/-- §80. Category 2 extension relies on covered use and intersection of the specified zone. -/
def categoryTwoMonitoringApplies (categoryTwo coveredUse specifiedZoneIntersects : Prop) : Prop :=
  categoryTwo ∧ coveredUse ∧ specifiedZoneIntersects

inductive AdministrativeProvision where
  | s81 | s82 | s83 | s84 | s85 | s86 | s87 | s95_1 | s98 | s100
  deriving DecidableEq, Repr

/-- Administrative penalty amounts in dollars, assuming independently classified
grounds and an exercise of discretion. -/
def administrativePenaltyDollars (provision : AdministrativeProvision) (natural : Bool) : Nat :=
  let amounts := match provision with
    | .s81 => (250, 1000)
    | .s82 | .s100 => (350, 1500)
    | .s83 => (500, 2500)
    | .s84 | .s95_1 | .s98 => (750, 3500)
    | .s85 => (1000, 5000)
    | .s86 => (1500, 7500)
    | .s87 => (2000, 10000)
  if natural then amounts.1 else amounts.2

inductive PenalProvision where
  | s88 | s89 | s90 | s91 | s92 | s93 | s94 | s95_1 | s98 | s100
  deriving DecidableEq, Repr

/-- Fine bounds in dollars. The French text supplies the §90 upper limit for
other persons, where the English archive amount is malformed. -/
def offenceFineBounds (provision : PenalProvision) (natural : Bool) : Nat × Nat :=
  let bounds := match provision with
    | .s88 => ((1000, 100000), (3000, 600000))
    | .s89 | .s100 => ((2000, 100000), (6000, 600000))
    | .s90 => ((2500, 250000), (7500, 1500000))
    | .s91 | .s95_1 | .s98 => ((4000, 250000), (12000, 1500000))
    | .s92 => ((5000, 500000), (15000, 3000000))
    | .s93 => ((8000, 500000), (24000, 3000000))
    | .s94 => ((10000, 1000000), (30000, 6000000))
  if natural then bounds.1 else bounds.2

/-- §§92–94. Maximum term of imprisonment in months for a natural person. -/
def maximumImprisonmentMonths (provision : PenalProvision) (natural : Bool) : Option Nat :=
  if natural then
    match provision with
    | .s92 | .s93 => some 18
    | .s94 => some 36
    | _ => none
  else none

/-- §95. Classified applicability of the transitional distance rule. -/
def transitionalDistanceRuleApplies
    (substantialModification constructedInSpecifiedInterval oldSealStandardMet : Prop) : Prop :=
  substantialModification ∧ constructedInSpecifiedInterval ∧ oldSealStandardMet

/-- §96. A reduced inner protection zone may be set in the covered legacy case
when existing obstacles warrant it. -/
def reducedInnerProtectionZoneAvailable (qualifyingLegacySite obstaclesPresent : Prop) : Prop :=
  qualifyingLegacySite ∧ obstaclesPresent

/-- §97. Initial assessment and classified recommendation deadlines in years. -/
def legacyAssessmentTimingComplies (yearsFromCommencement : Nat) : Prop :=
  yearsFromCommencement ≤ 4

def legacyRecommendationTimingComplies (yearsFromReceipt : Nat) : Prop :=
  yearsFromReceipt ≤ 2

/-- §99. Responsible party must inform the Minister within 30 days after
operations begin when the second transitional report branch applies. -/
def legacyCommencementNoticeComplies
    (authorizedButNotOperatingAtCommencement noticeSent : Prop) (daysAfterStart : Nat) : Prop :=
  authorizedButNotOperatingAtCommencement → noticeSent ∧ daysAfterStart ≤ 30

/-- §104. The listed legacy expressions refer to a groundwater withdrawal facility. -/
def formerWithdrawalTerms : List String :=
  ["groundwater catchment facility", "groundwater catchment works", "water supply intake"]

/-- §105. Municipal enforcement requires a covered provision and a subject
within the municipality's territory. -/
def municipalEnforcementApplies (coveredProvision subjectInMunicipalTerritory : Prop) : Prop :=
  coveredProvision ∧ subjectInMunicipalTerritory

/-- §106. Initial and repeat regulatory review intervals in years. -/
def evaluationIntervalYears (first : Bool) : Nat := if first then 3 else 5

/-- §107. The predecessor's Chapter II and Schedule I continue during the
classified transition ending 2 March 2015. -/
def predecessorProvisionPreserved (chapterIIOrScheduleI withinTransition : Prop) : Prop :=
  chapterIIOrScheduleI ∧ withinTransition

end QuebecLaw.EnvironmentQuality.WaterWithdrawalEnforcement
