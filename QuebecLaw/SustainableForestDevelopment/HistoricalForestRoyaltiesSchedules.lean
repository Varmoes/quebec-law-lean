namespace QuebecLaw.SustainableForestDevelopment.HistoricalForestRoyaltiesSchedules

/-- Schedule I and section 1. The zone maps determine geographical membership, supplied as a fact. -/
def scheduleIHistoricalTariffZoneApplies (verifiedHistoricalVersionApplies
    geographicMembershipEstablishedFromScheduleIMap usesZoneBasedUnitRate : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ geographicMembershipEstablishedFromScheduleIMap ∧
    usesZoneBasedUnitRate

/-- Section 1 establishes 187 tariffing zones identified by the maps in Schedule I. -/
def scheduleIHistoricalZoneCount (verifiedHistoricalVersionApplies : Prop) (count : Nat) : Prop :=
  verifiedHistoricalVersionApplies ∧ count = 187

/-- Schedule II treatment categories in the order used in both archived editions. -/
inductive HistoricalSilviculturalTreatment
  | selectionCutting
  | selectionAndSanitationCutting
  | preselectionCutting
  | preselectionAndSanitationCutting
  | selectionCuttingForMapleSapAndWoodProduction
  | selectionCuttingByPatches
  | selectionAndSanitationCuttingByPatches
  | selectionAndRegenerationCuttingByParquets
  | selectionCuttingForSingleTreeAndGroupOfTrees
  | selectionAndSanitationCuttingForSingleTreeAndGroupOfTrees
  | selectiveThinning
  | spreadingCommercialThinning
  | commercialThinning
  | commercialThinningForOtherPurposes
  | progressiveSeedCutting
  | improvementCutting

/-- Schedule II columns. The four mixed-softwood constructors denote the headings marked
(H) in English and (F) in French. Classification of individual stands remains external. -/
inductive HistoricalForestGroup
  | whiteCedar
  | poplar
  | whiteBirch
  | birch
  | oak
  | intermediaryTolerantHardwood
  | pine
  | maple
  | hemlock
  | tolerantHardwood
  | mixedWhiteBirchSoftwood
  | mixedPoplarSoftwood
  | mixedRedMapleSoftwood
  | mixedSoftwoodBirch
  | mixedSoftwoodIntermediaryTolerantHardwood
  | mixedSoftwoodMaple
  | mixedSoftwoodTolerantHardwood
  deriving DecidableEq

/-- Transcribes the matching marks in the French and English Schedule II XML text grids. -/
def scheduleIIListedForestGroups : HistoricalSilviculturalTreatment → List HistoricalForestGroup
  | .selectionCutting | .selectionAndSanitationCutting =>
      [.whiteCedar, .maple, .hemlock, .tolerantHardwood,
        .mixedSoftwoodMaple, .mixedSoftwoodTolerantHardwood]
  | .preselectionCutting | .preselectionAndSanitationCutting =>
      [.maple, .hemlock, .tolerantHardwood, .mixedSoftwoodMaple, .mixedSoftwoodTolerantHardwood]
  | .selectionCuttingForMapleSapAndWoodProduction => [.maple]
  | .selectionCuttingByPatches | .selectionAndSanitationCuttingByPatches
  | .selectionAndRegenerationCuttingByParquets | .selectionCuttingForSingleTreeAndGroupOfTrees
  | .selectionAndSanitationCuttingForSingleTreeAndGroupOfTrees | .selectiveThinning =>
      [.birch, .oak, .intermediaryTolerantHardwood, .mixedSoftwoodBirch,
        .mixedSoftwoodIntermediaryTolerantHardwood]
  | .spreadingCommercialThinning => [.birch, .mixedSoftwoodBirch]
  | .commercialThinning =>
      [.poplar, .whiteBirch, .birch, .oak, .intermediaryTolerantHardwood, .pine, .maple, .hemlock,
        .tolerantHardwood, .mixedWhiteBirchSoftwood, .mixedPoplarSoftwood, .mixedRedMapleSoftwood,
        .mixedSoftwoodBirch, .mixedSoftwoodIntermediaryTolerantHardwood, .mixedSoftwoodMaple,
        .mixedSoftwoodTolerantHardwood]
  | .commercialThinningForOtherPurposes =>
      [.poplar, .whiteBirch, .mixedWhiteBirchSoftwood, .mixedPoplarSoftwood, .mixedRedMapleSoftwood,
        .mixedSoftwoodBirch, .mixedSoftwoodIntermediaryTolerantHardwood]
  | .progressiveSeedCutting =>
      [.whiteBirch, .birch, .oak, .intermediaryTolerantHardwood, .pine, .maple, .hemlock,
        .tolerantHardwood, .mixedWhiteBirchSoftwood, .mixedPoplarSoftwood, .mixedRedMapleSoftwood,
        .mixedSoftwoodBirch, .mixedSoftwoodIntermediaryTolerantHardwood, .mixedSoftwoodMaple,
        .mixedSoftwoodTolerantHardwood]
  | .improvementCutting => [.whiteCedar]

/-- Schedule II and section 10.2. Legal conditions for crediting the treatment value. -/
def scheduleIIHistoricalTreatmentCreditAvailable (treatment : HistoricalSilviculturalTreatment)
    (group : HistoricalForestGroup)
    (verifiedHistoricalVersionApplies agreementHolder acceptedByMinister admittedAsPayment
      markerHoldsRequiredCertificate apprenticeHoldsRequiredAttestation
      apprenticeSupervisedByQualifiedJourneyman : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ agreementHolder ∧ group ∈ scheduleIIListedForestGroups treatment ∧
    acceptedByMinister ∧ admittedAsPayment ∧ (markerHoldsRequiredCertificate ∨
      (apprenticeHoldsRequiredAttestation ∧ apprenticeSupervisedByQualifiedJourneyman))

end QuebecLaw.SustainableForestDevelopment.HistoricalForestRoyaltiesSchedules
