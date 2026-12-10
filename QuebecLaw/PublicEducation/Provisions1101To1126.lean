import Std.Internal.Rat

namespace QuebecLaw.PublicEducation.Provisions1101To1126

open Std.Internal (Rat)

/-- Verify the applicable edition and the provision’s application to the facts. -/
structure Context where
  sectionApplies : String → Prop

/-- Section 708. Kativik commissioner holdover pending statutory endpoint or replacement. -/
def kativikCommissionerTransition (c : Context) (inOfficeJune301989 beforeThirdWednesdayNov1990 replacementUnderI14 : Prop) : Prop :=
  c.sectionApplies "708" ∧
    (inOfficeJune301989 ∧ beforeThirdWednesdayNov1990 ∧ ¬ replacementUnderI14)

/-- Section 709. Holdover of specified principal or committee members already in office. -/
def existingSchoolOfficialHoldover (c : Context) (qualifyingOfficeJune301989 reelectedReappointedOrReplaced : Prop) : Prop :=
  c.sectionApplies "709" ∧
    (qualifyingOfficeJune301989 ∧ ¬ reelectedReappointedOrReplaced)

/-- Section 710. Montréal Council and chair or vice-chair holdover under meeting or replacement trigger. -/
def montrealCouncilHoldover (c : Context) (qualifyingOfficeJune301989 beforeFirstMeetingFollowingThirdSundayNov1990 replacedUnderAct : Prop) : Prop :=
  c.sectionApplies "710" ∧
    (qualifyingOfficeJune301989 ∧ beforeFirstMeetingFollowingThirdSundayNov1990 ∧ ¬ replacedUnderAct)

/-- Section 711. Deemed lawful establishment of existing schools or adult centres. -/
def existingSchoolOrAdultCentre (c : Context) (schoolOrAdultCentreExistedJune301989 : Prop) : Prop :=
  c.sectionApplies "711" ∧
    (schoolOrAdultCentreExistedJune301989)

/-- Section 712. Deemed teaching licence for prescribed legacy permits, certificates or diplomas. -/
def legacyTeachingCredential (c : Context) (credentialIssuedUnderHistoricalRegulation : Prop) : Prop :=
  c.sectionApplies "712" ∧
    (credentialIssuedUnderHistoricalRegulation)

/-- Section 713. Special-tax funding gate for 1980 deficits and qualifying historical expenses. -/
def legacyDeficitSpecialTaxRoute (c : Context) (deficitAtJune301980 prescribedJudgmentOrAwardPreCutoffCause ministerConditionsMet : Prop) : Prop :=
  c.sectionApplies "713" ∧
    ((deficitAtJune301980 ∨ prescribedJudgmentOrAwardPreCutoffCause) ∧ ministerConditionsMet)

/-- Section 714. Removal of covered bonded debt from general fund and discharge by special tax. -/
def legacyBondedDebtSpecialTax (c : Context) (bondedDebtContractedBeforeJuly11980 takenOutOfGeneralFund specialTaxWholeTerritory : Prop) : Prop :=
  c.sectionApplies "714" ∧
    (bondedDebtContractedBeforeJuly11980 ∧ takenOutOfGeneralFund ∧ specialTaxWholeTerritory)

/-- Section 716. Distribution of rights and obligations between qualifying historical boards. -/
def dissentientBoardPropertyDistribution (c : Context) (jurisdictionExpandedJuly11989 territoryOverlaps religiousBoardRightsAndDutiesDistributed : Prop) : Prop :=
  c.sectionApplies "716" ∧
    (jurisdictionExpandedJuly11989 ∧ territoryOverlaps ∧ religiousBoardRightsAndDutiesDistributed)

/-- Section 717. Preservation of pre-July 1989 D-7 rules for covered bond issues. -/
def legacyBondIssueSaved (c : Context) (issuedBeforeJuly11989 issuedByCoveredBoardOrMontrealCouncil oldD7PreviouslyApplied : Prop) : Prop :=
  c.sectionApplies "717" ∧
    (issuedBeforeJuly11989 ∧ issuedByCoveredBoardOrMontrealCouncil ∧ oldD7PreviouslyApplied)

/-- Section 718. Continued effect of qualifying board or Montréal Council instruments. -/
def legacySchoolBoardInstrumentContinues (c : Context) (inForceJune301989 consistent objectOutstanding notReplacedOrRepealed : Prop) : Prop :=
  c.sectionApplies "718" ∧
    (inForceJune301989 ∧ consistent ∧ objectOutstanding ∧ notReplacedOrRepealed)

/-- Section 719. Temporary adult education directive reference for eligible school years with section 458 exception. -/
def adultEducationDirectiveReference (c : Context) (schoolYearBeginning sectionNumber : Nat) (basicRegulationAlreadyInForce refersToBasicRegulation : Prop) : Prop :=
  c.sectionApplies "719" ∧
    (1989 ≤ schoolYearBeginning ∧ schoolYearBeginning ≤ 1993 ∧ sectionNumber ≠ 458 ∧ ¬ basicRegulationAlreadyInForce ∧ refersToBasicRegulation)

/-- Section 720. Advance exercise of Chapter VII and section 719 powers for July 1989 implementation. -/
def advanceExerciseForCommencement (c : Context) (beforeJuly11989 governmentOrEducationMinister chapterSevenOr719 forJulyImplementation : Prop) : Prop :=
  c.sectionApplies "720" ∧
    (beforeJuly11989 ∧ governmentOrEducationMinister ∧ chapterSevenOr719 ∧ forJulyImplementation)

/-- Section 721. Saving for consistent regulations and decisions from identified predecessor authorities. -/
def legacyEducationRegulationOrDecision (c : Context) (madeUnderPrescribedAuthority applicableToCoveredBody consistent noContraryRule : Prop) : Prop :=
  c.sectionApplies "721" ∧
    (madeUnderPrescribedAuthority ∧ applicableToCoveredBody ∧ consistent ∧ noContraryRule)

/-- Section 722. General exclusion for Cree School Board, Kativik School Board and Naskapi Education Committee, with range and regulation exceptions. -/
def specificEducationBodiesGeneralExclusion (c : Context) (sectionNumber : Nat) (coveredCreeKativikOrNaskapiBody extendsByApplicableRegulation : Prop) : Prop :=
  c.sectionApplies "722" ∧
    (coveredCreeKativikOrNaskapiBody ∧ ¬ (620 ≤ sectionNumber ∧ sectionNumber ≤ 656) ∧ ¬ extendsByApplicableRegulation)

inductive EducationBody where
  | creeSchoolBoard
  | kativikSchoolBoard
  | naskapiEducationCommittee

/-- Section 722. Historical reference dates for I-14, expressed as YYYYMMDD. -/
def formerActReferenceDate : EducationBody → Nat
  | .creeSchoolBoard | .kativikSchoolBoard => 19780608
  | .naskapiEducationCommittee => 19790622

/-- Section 722. A later amendment to I-14 or a regulation under I-14 must
    be expressly applicable to the body for that source to govern it. -/
def formerActSourceGoverns (c : Context) (inBodyReferenceEdition
    laterAmendmentExpresslyApplies formerActRegulationExpresslyApplies : Prop) : Prop :=
  c.sectionApplies "722" ∧
    (inBodyReferenceEdition ∨ laterAmendmentExpresslyApplies ∨ formerActRegulationExpresslyApplies)

/-- Section 722. The Government's extending regulation takes effect at Gazette
    publication or a later date stated in the regulation. The target and the
    request of the relevant body must be verified separately from those dates. -/
def extensionByRegulationApplies (c : Context)
    (requestedByRelevantBody verifiedPublishedGovernmentRegulation namesTarget : Prop)
    (publicationDate assessmentDate : Nat) (laterDateSpecified : Option Nat) : Prop :=
  c.sectionApplies "722" ∧ requestedByRelevantBody ∧ verifiedPublishedGovernmentRegulation ∧
    namesTarget ∧
    match laterDateSpecified with
    | none => publicationDate ≤ assessmentDate
    | some laterDate => publicationDate < laterDate ∧ laterDate ≤ assessmentDate

/-- Section 723. Replacement of I-14 except for three specified bodies. -/
def replacementOfFormerEducationAct (c : Context) (coveredException : Prop) : Prop :=
  c.sectionApplies "723" ∧
    (¬ coveredException)

/-- Section 723.1. Selected standardized assessment product for Montréal Council school tax for 2001–02 or 2002–03. -/
def montrealTransitionalStandardizedAssessment (c : Context) (levyYear : Nat)
    (adjustedValue comparativeFactor assessment : Rat) : Prop :=
  c.sectionApplies "723.1" ∧
    ((levyYear = 2001 ∨ levyYear = 2002) ∧ assessment = adjustedValue * comparativeFactor)

/-- Section 725. Allocation of administrative responsibility to the named minister. -/
def ministerAdministersEducationAct (c : Context) (isDesignatedEducationMinister : Prop) : Prop :=
  c.sectionApplies "725" ∧
    (isDesignatedEducationMinister)

end QuebecLaw.PublicEducation.Provisions1101To1126
