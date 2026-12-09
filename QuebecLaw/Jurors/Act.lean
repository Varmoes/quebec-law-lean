namespace QuebecLaw.Jurors.Act

/-- J-2, s. 1. Court has its default statutory meaning unless context indicates otherwise. -/
def fallsUnderDefaultCourtDefinition (superiorCourt exercisingCriminalJurisdiction : Prop) :
    Prop :=
  superiorCourt ∧ exercisingCriminalJurisdiction

/-- J-2, s. 2. A deputy may exercise a function assigned to the sheriff. -/
def deputyMayExercise (assignedToSheriff actingAsDeputy : Prop) : Prop :=
  assignedToSheriff ∧ actingAsDeputy

/-- J-2, s. 3. Basic qualifications precede the separate disqualification analysis. -/
def hasBasicQualifications (canadianCitizen ofFullAge onTransmittedElectorList : Prop) :
    Prop :=
  canadianCitizen ∧ ofFullAge ∧ onTransmittedElectorList

inductive DisqualificationGround where
  | lacksQualifications | federalOffice | provincialOffice | judicialOffice
  | practisingAdvocateOrNotary | peaceOfficer | firefighter | statutoryMentalCondition
  | language | indictableOffence | domicile
  deriving DecidableEq

/-- J-2, s. 4(i). Sections 30 and 45 may affect the language ground. -/
def disqualifiedOnLanguageGround (fluentFrench fluentEnglish applicableException : Prop) :
    Prop :=
  ¬ fluentFrench ∧ ¬ fluentEnglish ∧ ¬ applicableException

/-- J-2, s. 4(k). Domicile uses the whole local municipal territory classification. -/
def disqualifiedOnDomicileGround (districtCovered territoryExcepted
    municipalityWhollyOrPartlyWithinRadius : Prop) : Prop :=
  districtCovered ∧ ¬ territoryExcepted ∧ ¬ municipalityWhollyOrPartlyWithinRadius

/-- J-2, s. 5(c), (e), (h). The exemption grounds do not themselves grant an exemption. -/
def ageExemptionGround (ageYears : Nat) : Prop := 65 ≤ ageYears

def priorServiceExemptionGround (servedOrRetained withinFollowingFiveYears : Prop) :
    Prop :=
  servedOrRetained ∧ withinFollowingFiveYears

def discretionaryExemptionGround (reasonableCause publicInterestAllows : Prop) : Prop :=
  reasonableCause ∧ publicInterestAllows

inductive ExemptionGround where
  | religiousMinister | assemblyPersonnel | justiceFunctionary | age
  | regularForces | recentService | infirmity | incompatibleHealthOrDomesticObligation
  | otherReasonableCause
  deriving DecidableEq

/-- J-2, s. 6. Only the listed personal grounds extend to a spouse. -/
def extendsSpousalDisqualification : DisqualificationGround → Bool
  | .federalOffice | .provincialOffice | .judicialOffice | .practisingAdvocateOrNotary
  | .peaceOfficer | .indictableOffence => true
  | _ => false

def extendsSpousalExemption : ExemptionGround → Bool
  | .justiceFunctionary | .age => true
  | _ => false

/-- J-2, ss. 7 and 7.1. Deadlines are month and day within the same year. -/
def municipalityListDeadline : Nat × Nat := (9, 15)
def electorListDeadline : Nat × Nat := (9, 30)

def electorTransmissionScope (onPermanentList subdivisionInListedMunicipality : Prop) :
    Prop :=
  onPermanentList ∧ subdivisionInListedMunicipality

/-- J-2, ss. 8–10. Source, approval procedure, and period of effect of the jury list. -/
def juryListUsesStatutorySource (preparedBySheriff listTransmittedByElectoralOfficer : Prop) :
    Prop :=
  preparedBySheriff ∧ listTransmittedByElectoralOfficer

def juryListApprovalCompliant (sheriffApproved ministerialFormUsed : Prop) : Prop :=
  sheriffApproved ∧ ministerialFormUsed

def juryListInForce (sheriffApproved successorApproved : Prop) : Prop :=
  sheriffApproved ∧ ¬ successorApproved

/-- J-2, ss. 11–13. Panel preparation, court staff assistance and judicial composition. -/
def sheriffMustDrawPanel (requiredToSummonJury : Prop) : Prop := requiredToSummonJury
def courtStaffMayAssistPanelFormation (sheriffRequests : Prop) : Prop := sheriffRequests

inductive CompositionAuthority where
  | judge

def juryCompositionAuthority : CompositionAuthority := .judge

inductive JuryLanguage where
  | french | english | mixed

/-- J-2, s. 14. Counts refer to assigned language categories for the jury. -/
def languageComposition (french english : Nat) : JuryLanguage → Prop
  | .french => english = 0
  | .english => french = 0
  | .mixed => french = english

/-- J-2, ss. 15–16. Usual panel size and classified statutory selection. -/
def panelSizeAuthorized (entries : Nat) (differentNumberSetForCircumstances : Prop) : Prop :=
  entries = 150 ∨ differentNumberSetForCircumstances

def panelSelectionConforms (selectedUnderSections17To20 : Prop) : Prop :=
  selectedUnderSections17To20

/-- J-2, s. 17. The common number selects a corresponding elector in each subdivision. -/
def numberedDrawRequirements (clerkOrDeputyPresent equalSize consecutiveLabels
    selectedCardSetAside : Prop) (cards : Nat) : Prop :=
  clerkOrDeputyPresent ∧ equalSize ∧ consecutiveLabels ∧ cards = 300 ∧ selectedCardSetAside

def matchesSelectedEntry (drawnNumber electorNumber : Nat) : Prop := drawnNumber = electorNumber

/-- J-2, s. 18. Continue until enough entries for panels over the next twelve months. -/
def enoughEntriesForAnnualPanels (entries requiredOverNextTwelveMonths : Nat) : Prop :=
  requiredOverNextTwelveMonths ≤ entries

inductive PanelBox where
  | french | english
  deriving DecidableEq

/-- J-2, s. 19. Routing uses the sheriff’s language classification. -/
def selectedCardBox (classifiedLanguage : PanelBox) : PanelBox := classifiedLanguage

/-- J-2, s. 20. Unilingual exclusion grounds and alternation between two boxes. -/
def excludeFromUnilingualDrawing (reasonableGroundDisqualified reasonableGroundAbsent reasonableGroundDeceased :
    Prop) : Prop :=
  reasonableGroundDisqualified ∨ reasonableGroundAbsent ∨ reasonableGroundDeceased

def mixedDrawUsesOtherBox (previous next : PanelBox) : Prop := previous ≠ next

/-- J-2, s. 21. Names, signed minutes, and prescribed forms. -/
def panelDocumentsConform (namesEntered minutesDrawn sheriffSigned prescribedForms : Prop) :
    Prop :=
  namesEntered ∧ minutesDrawn ∧ sheriffSigned ∧ prescribedForms

/-- J-2, ss. 22–22.3. Lifecycle of cards and seals across sessions. -/
def sealBoxesRequired (sessionPanelsDrawn : Prop) : Prop := sessionPanelsDrawn
def removeSealsForNewSession (newJuryMustBeSummoned : Prop) : Prop := newJuryMustBeSummoned

def mayRepeatOrContinueNewPanelDraw (newSession tooFewEntries drawsUnder17To21 : Prop) :
    Prop :=
  newSession ∧ tooFewEntries ∧ drawsUnder17To21

def destroyUnusedCards (twelveMonthPeriodExpired : Prop) : Prop := twelveMonthPeriodExpired

/-- J-2, s. 23. For a uniform panel size, allocate draw order round-robin. -/
def panelForDrawPosition (panelCount zeroBasedPosition : Nat) : Option Nat :=
  if panelCount = 0 then none else some (zeroBasedPosition % panelCount + 1)

/-- J-2, s. 24. File at the criminal court clerk’s office on attendance day. -/
def panelFilingConforms (filedBothAtCriminalClerksOffice : Prop)
    (filingDay attendanceDay : Nat) : Prop :=
  filedBothAtCriminalClerksOffice ∧ filingDay = attendanceDay

/-- J-2, s. 25. Judicial variation has a floor of eight days. -/
def summonsNoticeTimely (daysBeforeAttendance : Nat) : Option Nat → Prop
  | none => 30 ≤ daysBeforeAttendance
  | some deadline => 8 ≤ deadline ∧ deadline ≤ daysBeforeAttendance

inductive OrdinaryServiceMode where
  | mail | fax | otherElectronic
  deriving DecidableEq

/-- J-2, s. 26. Ordinary summons and reachability for electronic delivery. -/
def ordinarySummonsService (mode : OrdinaryServiceMode)
    (lastKnownResidentialOrWorkAddress reachableByChosenMode : Prop) : Prop :=
  lastKnownResidentialOrWorkAddress ∧ (mode ≠ .mail → reachableByChosenMode)

/-- J-2, s. 26.1. Judicial authority to direct renewed summons after a classified failure. -/
def renewalMayBeOrdered (judgeBeforeWhomCalled failedToAppear leftBeforeRelease : Prop) :
    Prop :=
  judgeBeforeWhomCalled ∧ (failedToAppear ∨ leftBeforeRelease)

/-- J-2, ss. 27–28. Appearance particulars and required accompanying materials. -/
def summonsParticularsPresent (appearanceDate appearanceTime : Prop) : Prop :=
  appearanceDate ∧ appearanceTime

def summonsAttachmentsPresent (sectionsThreeThroughSix prescribedForm : Prop) : Prop :=
  sectionsThreeThroughSix ∧ prescribedForm

/-- J-2, s. 29. Notification time for at least thirty days’ notice. -/
def sheriffApplicationTimely (daysNotice daysFromService : Nat) : Prop :=
  30 ≤ daysNotice ∧ daysFromService ≤ 20

def laterSessionRequestGround (unableToServeProved sessionWithinNextTwelveMonths : Prop) :
    Prop :=
  unableToServeProved ∧ sessionWithinNextTwelveMonths

/-- J-2, s. 30. Applies to a qualifying mismatch in a multiple-panel district. -/
def languagePanelReassignmentAuthorized (multiplePanels qualifyingApplication
    mismatchedUnilingualPanel targetIsMatchingPanel : Prop) : Prop :=
  multiplePanels ∧ qualifyingApplication ∧ mismatchedUnilingualPanel ∧ targetIsMatchingPanel

/-- J-2, ss. 31–32. Decision communication and alternative service. -/
def sheriffApplicationDecisionComplete (ruled notifiedAsSoonAsPossible appropriateMeans :
    Prop) : Prop :=
  ruled ∧ notifiedAsSoonAsPossible ∧ appropriateMeans

def alternativeServiceAuthorized (circumstancesRequire : Prop) : Prop := circumstancesRequire

/-- J-2, ss. 33–35. Attendance, pre-oath application and review. -/
def attendanceRequired (failedToApplyWithinApplicableTime noExemptionDisqualificationOrDeferral :
    Prop) : Prop :=
  failedToApplyWithinApplicableTime ∨ noExemptionDisqualificationOrDeferral

def applicationToJudgePermitted (didNotProceedUnder29 beforeOath : Prop) : Prop :=
  didNotProceedUnder29 ∧ beforeOath

def judgeMayDelegateApplicationDecision (attendanceDay statutoryApplication : Prop) : Prop :=
  attendanceDay ∧ statutoryApplication

def judicialReviewAvailable (sheriffRefused beforeOath : Prop) : Prop :=
  sheriffRefused ∧ beforeOath

/-- J-2, s. 35.1. First panel at selected session, or first subsequent panel where no trial. -/
def deferredJurorPanelSession (trialInDesignatedSession : Bool)
    (designatedSession firstSubsequentPanelSession : Nat) : Nat :=
  if trialInDesignatedSession then designatedSession else firstSubsequentPanelSession

def deferredJurorReleased (twelveMonthPeriodExpired : Prop) : Prop := twelveMonthPeriodExpired

/-- J-2, ss. 36–38. Account for attrition and add jurors if the panel is insufficient. -/
def panelAttrition (acceptedApplications unservedSummonses : Nat) : Nat :=
  acceptedApplications + unservedSummonses

def additionalDrawingRequired (sheriffFindsPanelInsufficient : Prop) : Prop :=
  sheriffFindsPanelInsufficient

def additionalJurorNoticeDays : Nat := 8

/-- J-2, s. 39. Filed panel records the disposition associated with each relevant name. -/
def filedPanelRecordsDecisions (allRelevantNamesAccountedFor dispositionsIndicated : Prop) :
    Prop :=
  allRelevantNamesAccountedFor ∧ dispositionsIndicated

/-- J-2, s. 40. The court may release an unselected juror or require later attendance. -/
def unselectedJurorMayBeReleased (juryFormed notChosen : Prop) : Prop := juryFormed ∧ notChosen

def unselectedJurorMayBeRecalled (juryFormed notChosen laterInSameSession : Prop) : Prop :=
  juryFormed ∧ notChosen ∧ laterInSameSession

inductive NamedNorthernTerritory where
  | abitibi | mistassini | nouveauQuebec | other
  deriving DecidableEq

/-- J-2, s. 41. The Act applies in the named territories subject to Division VI. -/
def northernDivisionTerritory : NamedNorthernTerritory → Bool
  | .abitibi | .mistassini | .nouveauQuebec => true
  | .other => false

inductive AlternativeListSource where
  | municipalValuationRoll | statutoryBandList | healthMinistryPopulationRegister

/-- J-2, s. 42. Includes a qualifying reserve outside the judicial district. -/
def alternateListSourceAuthorized (northernTerritory outsideQualifyingReserve
    judgeAuthorized conditionsMet : Prop) : Prop :=
  (northernTerritory ∨ outsideQualifyingReserve) ∧ judgeAuthorized ∧ conditionsMet

/-- J-2, ss. 43–45. Special designation, summons and language rules. -/
def northernDesignationAuthorized (notEnoughJurors judgeAuthorized citizen adult
    residingInDistrict : Prop) : Prop :=
  notEnoughJurors ∧ judgeAuthorized ∧ citizen ∧ adult ∧ residingInDistrict

def northernServiceModeAllowed (northernDivisionApplies sheriffDeemsMostAppropriate : Prop) :
    Prop :=
  northernDivisionApplies ∧ sheriffDeemsMostAppropriate

def northernLanguageException (northernDivisionApplies qualifyingJuror qualifyingAccused :
    Prop) : Prop :=
  northernDivisionApplies ∧ qualifyingJuror ∧ qualifyingAccused

/-- J-2, ss. 46 and 51. Gazette publication and any specified later commencement. -/
def publishedRuleInForce (publicationDate assessedDate : Nat) : Option Nat → Prop
  | none => publicationDate ≤ assessedDate
  | some laterDate => publicationDate ≤ assessedDate ∧ laterDate ≤ assessedDate

inductive RegulatorySubject where
  | jurorIndemnitiesAndAllowances | summonsFeeTariff

/-- J-2, s. 47. Employment sanctions on account of summons or service are prohibited. -/
def employmentMeasureProhibited (employerOrAgent adverseMeasure
    becauseSummonedOrActedAsJuror : Prop) : Prop :=
  employerOrAgent ∧ adverseMeasure ∧ becauseSummonedOrActedAsJuror

/-- J-2, ss. 48 and 48.1. Restrictions on panel and elector information. -/
def panelDisclosureProhibited (panelOrNameCommunicated alreadyFiled : Prop) : Prop :=
  panelOrNameCommunicated ∧ ¬ alreadyFiled

def electorInformationMisuse (electorInformation usedOrCommunicated permittedPurpose
    communicated recipientLegallyEntitled : Prop) : Prop :=
  electorInformation ∧
    ((usedOrCommunicated ∧ ¬ permittedPurpose) ∨
      (communicated ∧ ¬ recipientLegallyEntitled))

/-- J-2, s. 49. Amounts are stated in dollars as inclusive bounds for s. 48.1 offences. -/
def electorInformationFineBounds (subsequentOffence : Bool) : Nat × Nat :=
  if subsequentOffence then (200, 2000) else (100, 1000)

/-- J-2, s. 52. The listed sections and Division VI are covered by the express clause. -/
def expressCharterClauseApplies (sectionNumber : Nat) (inDivisionSix : Bool) : Bool :=
  inDivisionSix || [3, 4, 6, 14, 19, 30, 37].contains sectionNumber

inductive AdministeringMinister where
  | justice

/-- J-2, s. 53. The Act is administered by the Minister of Justice. -/
def administeringMinister : AdministeringMinister := .justice

/-- Repeal Schedule. A provision of the specified 1976 Act version is within the
repeal only once the revised chapter commences and outside the two exceptions. -/
def historicalProvisionRepealed (revisedChapterCommenced in1976ChapterAsOf1977YearEnd : Prop)
    (sectionNumber : Nat) : Prop :=
  revisedChapterCommenced ∧ in1976ChapterAsOf1977YearEnd ∧
    sectionNumber ≠ 57 ∧ sectionNumber ≠ 60

end QuebecLaw.Jurors.Act
