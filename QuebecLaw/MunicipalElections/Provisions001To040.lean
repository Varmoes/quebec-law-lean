namespace QuebecLaw.MunicipalElections.Provisions001To040

/-- E-2.2 s. 1. Municipal scope and exclusions. -/
def municipalElectionTitleApplies
    (regionalCounty northernCreeOrNaskapiVillage councilNotElectedByCitizensUnderGoverningAct :
      Prop) : Prop :=
  ¬ regionalCounty ∧ ¬ northernCreeOrNaskapiVillage ∧ ¬ councilNotElectedByCitizensUnderGoverningAct

/-- E-2.2 s. 2. General election recurrence. -/
def generalElectionFourYearInterval (earlierElectionYear laterElectionYear : Nat) : Prop :=
  laterElectionYear = earlierElectionYear + 4

/-- E-2.2 s. 3. Statutory polling date criterion.. -/
def ordinaryPollingDate (firstSundayInNovember : Prop) : Prop :=
  firstSundayInNovember

/-- E-2.2 s. 4. Population and historical routes to mandatory division. -/
def electoralDistrictDivisionRequired
    (populationAtStatutoryDate : Nat) (requiredOrDividedAtEndOf1987 : Prop) : Prop :=
  20000 ≤ populationAtStatutoryDate ∨ requiredOrDividedAtEndOf1987

/-- E-2.2 s. 5. Voluntary by-law vote and effective calendar year. -/
def voluntaryDivisionBylawComplies
    (councilMembers votesFor effectiveYear electionYear : Nat) (otherwiseNotRequired : Prop) : Prop
      :=
  otherwiseNotRequired ∧ 0 < councilMembers ∧ 2 * councilMembers ≤ 3 * votesFor ∧ effectiveYear + 2
    = electionYear

/-- E-2.2 s. 6. Continuity rule. -/
def electoralDivisionRequirementContinues
    (previouslyRequiredByLaw previouslyVoluntarilySubmitted : Prop) : Prop :=
  previouslyRequiredByLaw ∨ previouslyVoluntarilySubmitted

/-- E-2.2 s. 7. Exemption, vote, and earliest applicable election year. -/
def divisionExemptionMayApply
    (population councilMembers votesFor effectiveYear electionYear : Nat) (previouslyRequired
      renewedRequirement : Prop) : Prop :=
  population < 20000 ∧ previouslyRequired ∧ 0 < councilMembers ∧ 2 * councilMembers ≤ 3 * votesFor ∧
    effectiveYear + 2 ≤ electionYear ∧ ¬ renewedRequirement

/-- E-2.2 s. 8. Permitted unit of territorial division.. -/
def municipalElectionDivisionComplies (electoralDistrictsOnly : Prop) : Prop :=
  electoralDistrictsOnly

/-- E-2.2 s. 9. Ordinary inclusive district-count bounds. -/
def districtCountBounds (population : Nat) : Nat × Nat :=
  if population < 20000 then (6, 8)
  else if population < 50000 then (8, 12)
  else if population < 100000 then (10, 16)
  else if population < 250000 then (14, 24)
  else if population < 500000 then (18, 36)
  else (30, 90)

/-- E-2.2 s. 9. Population bracket minima and maxima. -/
def districtCountComplies (population districts : Nat) : Prop :=
  let bounds := districtCountBounds population
  bounds.1 ≤ districts ∧ districts ≤ bounds.2

/-- E-2.2 s. 10. Discretionary authorization prerequisites. -/
def districtCountVarianceMayBeAuthorized (applied outsideOrdinaryBounds : Prop) : Prop :=
  applied ∧ outsideOrdinaryBounds

/-- E-2.2 s. 11. Homogeneity criterion. -/
def districtHomogeneityRequirementMet
    (greatestPossibleSocioeconomicHomogeneity relevantFactorsConsidered : Prop) : Prop :=
  greatestPossibleSocioeconomicHomogeneity ∧ relevantFactorsConsidered

/-- Compare against the exact quotient by cross-multiplication. -/
def electorDeviationComplies (population totalElectors districts districtElectors : Nat) :
    Prop :=
  let percent := if population < 20000 then 25 else 15
  0 < districts ∧
    (100 - percent) * totalElectors ≤ 100 * districtElectors * districts ∧
    100 * districtElectors * districts ≤ (100 + percent) * totalElectors

/-- E-2.2 ss. 12 and 12.0.1. An exception to the ordinary band requires submission. -/
def electorDeviationExceptionMustBeSubmitted (outsideOrdinaryBand : Prop) : Prop :=
  outsideOrdinaryBand

/-- E-2.2 s. 12. General municipal elector band subject to borough rule. -/
def ordinaryMunicipalElectorDeviationComplies
    (population totalElectors districts districtElectors : Nat) : Prop :=
  electorDeviationComplies population totalElectors districts districtElectors

/-- E-2.2 s. 12.0.1. Borough-only election elector band based on borough totals. -/
def boroughCouncillorDistrictDeviationComplies
    (population boroughElectors boroughDistricts districtElectors : Nat) : Prop :=
  electorDeviationComplies population boroughElectors boroughDistricts districtElectors

/-- E-2.2 s. 12.1. Elector compilation contents. -/
def districtElectorDocumentContainsRequiredCounts
    (compiledByClerkOrClerkTreasurer countsByImmovableOrBusiness usesApplicablePermanentListData :
      Prop) : Prop :=
  compiledByClerkOrClerkTreasurer ∧ countsByImmovableOrBusiness ∧ usesApplicablePermanentListData

/-- E-2.2 s. 13. List snapshot criterion and abstract supplemental eligibility. -/
def electorCountsForDivision
    (onPermanentListAtRequest listedAsImmovableOwnerOrBusinessOccupant : Prop) : Prop :=
  onPermanentListAtRequest ∨ listedAsImmovableOwnerOrBusinessOccupant

/-- E-2.2 s. 14. Council resolution and timing gate. -/
def districtDivisionDraftPassageComplies
    (passedByCouncilResolution afterJanuary1InPrecedingYear : Prop) : Prop :=
  passedByCouncilResolution ∧ afterJanuary1InPrecedingYear

/-- E-2.2 s. 15. Draft descriptive and map requirements. -/
def districtDraftBylawContents
    (boundariesMeetCommissionStandards usesStreetNamesWherePossible givesElectorCounts
      includesMapOrSketch : Prop) : Prop :=
  boundariesMeetCommissionStandards ∧ usesStreetNamesWherePossible ∧ givesElectorCounts ∧
    includesMapOrSketch

/-- E-2.2 s. 16. Publication within fifteen days. -/
def draftDistrictNoticeTimely
    (daysSinceDraftPassage : Nat) (publishedInGeneralCirculationNewspaper : Prop) : Prop :=
  daysSinceDraftPassage ≤ 15 ∧ publishedInGeneralCirculationNewspaper

/-- E-2.2 s. 17. Written objection, elector status, and timing.. -/
def districtDraftObjectionTimely
    (daysSinceNotice : Nat) (elector writtenToClerkOrClerkTreasurer : Prop) : Prop :=
  elector ∧ writtenToClerkOrClerkTreasurer ∧ daysSinceNotice ≤ 15

/-- E-2.2 s. 17.1. Verification list request for timely objection. -/
def electorListRequestTriggered (timelyDraftObjectionReceived : Prop) : Prop :=
  timelyDraftObjectionReceived

/-- E-2.2 s. 18. Count only complete blocks of one thousand inhabitants. -/
def districtObjectionThreshold (population : Nat) : Nat :=
  if population < 20000 then 100
  else if population < 100000 then 5 * (population / 1000)
  else 500

/-- E-2.2 s. 18. Population-sensitive threshold for a council public meeting.. -/
def councilDistrictMeetingRequired (population timelyObjections : Nat) : Prop :=
  districtObjectionThreshold population ≤ timelyObjections

/-- E-2.2 s. 19. Meeting notice and delivery of notice and certified draft.. -/
def councilDistrictMeetingNoticeComplies
    (daysBeforeMeeting : Nat) (publishedInQualifyingNewspaper listsPlaceDayTimePurpose
      copiesSentToCommission : Prop) : Prop :=
  10 ≤ daysBeforeMeeting ∧ publishedInQualifyingNewspaper ∧ listsPlaceDayTimePurpose ∧
    copiesSentToCommission

/-- E-2.2 s. 20. Majority attendance, clerk and presider. -/
def councilDistrictMeetingAttendanceComplies
    (members presentMembers : Nat) (clerkOrClerkTreasurerPresent qualifiedPresider : Prop) : Prop :=
  members < 2 * presentMembers ∧ clerkOrClerkTreasurerPresent ∧ qualifiedPresider

/-- E-2.2 s. 21. Passage deadline and separate admissibility gate for narrow corrections. -/
def districtBylawPassageTimely
    (afterApplicableObjectionPeriodOrMeeting beforeJune1InPrecedingYear : Prop) : Prop :=
  afterApplicableObjectionPeriodOrMeeting ∧ beforeJune1InPrecedingYear

/-- E-2.2 s. 22. Publication and certified delivery timing where meeting was required. -/
def districtBylawNoticeTimely
    (daysSinceBylawPassage daysFromPublicationToCopy : Nat) (publishedInQualifyingNewspaper
      certifiedCopyAndPublicationAttestationSent : Prop) : Prop :=
  daysSinceBylawPassage ≤ 15 ∧ daysFromPublicationToCopy ≤ 5 ∧ publishedInQualifyingNewspaper ∧
    certifiedCopyAndPublicationAttestationSent

/-- E-2.2 s. 23. Written objection to Commission within fifteen days.. -/
def districtBylawObjectionTimely (daysSinceNotice : Nat) (elector writtenToCommission : Prop) : Prop :=
  elector ∧ writtenToCommission ∧ daysSinceNotice ≤ 15

/-- E-2.2 s. 24. Trigger for written notice to municipality.. -/
def commissionMunicipalityObjectionNoticeRequired (timelyBylawObjectionReceived : Prop) : Prop :=
  timelyBylawObjectionReceived

/-- E-2.2 s. 25. Reuses council meeting threshold for Commission meeting on by-law.. -/
def commissionDistrictMeetingRequired (population timelyObjections : Nat) : Prop :=
  districtObjectionThreshold population ≤ timelyObjections

/-- E-2.2 s. 26. Publication timing and routing.. -/
def commissionDistrictMeetingNoticeComplies
    (daysBeforeMeeting : Nat) (publishedInQualifyingNewspaper listsPlaceDayTimePurpose
      copyToMunicipality : Prop) : Prop :=
  10 ≤ daysBeforeMeeting ∧ publishedInQualifyingNewspaper ∧ listsPlaceDayTimePurpose ∧ copyToMunicipality

/-- E-2.2 s. 27. Municipality may be heard. -/
def districtHearingParticipantMayMakeSubmissions (municipality personPresent : Prop) : Prop :=
  municipality ∨ personPresent

/-- E-2.2 s. 30. Effective date subject to section 34 exception.. -/
def ordinaryDistrictBylawEffectiveDate (october31InPrecedingYear section34Applies : Prop) : Prop :=
  october31InPrecedingYear ∧ ¬ section34Applies

/-- E-2.2 s. 31. Commission intervention on municipal default and late cure. -/
def commissionDivisionDefaultTrigger
    (noTimelyMunicipalBylaw municipalityHasSincePassedBylaw : Prop) : Prop :=
  noTimelyMunicipalBylaw ∧ ¬ municipalityHasSincePassedBylaw

/-- E-2.2 s. 32. Trigger for certified decision copy to municipality.. -/
def commissionDecisionCopyRequired
    (commissionDividedTerritory commissionMaintainedMunicipalDivision : Prop) : Prop :=
  commissionDividedTerritory ∨ commissionMaintainedMunicipalDivision

/-- E-2.2 s. 33. Required publication particulars and boundaries for Commission-made division. -/
def commissionDecisionPublicationContents
    (decisionOrBylawObject relevantDate inspectionPlaceDaysHours commissionDivided
      boundariesDescriptionOrMap : Prop) : Prop :=
  decisionOrBylawObject ∧ relevantDate ∧ inspectionPlaceDaysHours ∧ (commissionDivided →
    boundariesDescriptionOrMap)

/-- E-2.2 s. 34. Publication commencement alternatives.. -/
def districtDivisionEffectiveOnNoticePublication
    (commissionMadeDivision commissionMaintainedDivisionAfterOrdinaryDate : Prop) : Prop :=
  commissionMadeDivision ∨ commissionMaintainedDivisionAfterOrdinaryDate

/-- E-2.2 s. 35. Municipal liability for division costs.. -/
def municipalityBearsCommissionDistrictDivisionCosts (commissionMadeDivision : Prop) : Prop :=
  commissionMadeDivision

/-- E-2.2 s. 36. First general election and subsequent by-election before second general election.. -/
def newDistrictDivisionElectionScope
    (firstGeneralElectionAfterEffectiveDate byElectionAfterFirstAndBeforeSecondGeneral : Prop) :
      Prop :=
  firstGeneralElectionAfterEffectiveDate ∨ byElectionAfterFirstAndBeforeSecondGeneral

/-- E-2.2 s. 36.1. Description routing after commencement. -/
def districtDescriptionTransmissionComplies
    (divisionInForce transmittedToChiefElectoralOfficer followsRequiredParameters : Prop) : Prop :=
  divisionInForce ∧ transmittedToChiefElectoralOfficer ∧ followsRequiredParameters

/-- E-2.2 s. 21. Corrections are limited to authorized grounds. -/
def districtBylawCorrectionAllowed
    (commissionRecommendedInWriting electorCountUnaffected
      clericalError descriptionMapConflict standardsCompliance : Prop) : Prop :=
  commissionRecommendedInWriting ∧ electorCountUnaffected ∧
    (clericalError ∨ descriptionMapConflict ∨ standardsCompliance)

end QuebecLaw.MunicipalElections.Provisions001To040
