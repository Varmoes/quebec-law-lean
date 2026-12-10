namespace QuebecLaw.PublicContracting.Schedules

/-- Schedule II lists the bodies for the statutory cross-references in
    sections 21.8 and 21.48.16. Classification of the actual entity is external. -/
inductive ListedBody
  | agenceDuRevenuDuQuebec | autoriteDesMarchesFinanciers
  | directorOfCriminalAndPenalProsecutions | chiefElectoralOfficer

def august2009VersionRepealed (revisedChapterCommenced sectionInVersion : Prop)
    (sectionNumber : Nat) : Prop :=
  revisedChapterCommenced ∧ sectionInVersion ∧ sectionNumber ≠ 60

/-- Enactment named in the archived Schedule I table. -/
inductive OffenceInstrument where
  | criminalCode -- C-46
  | competitionAct -- C-34
  | foreignPublicOfficials -- S.C. 1998, c. 34
  | controlledDrugsAndSubstances -- S.C. 1996, c. 19
  | cannabisAct -- S.C. 2018, c. 16
  | incomeTaxAct -- R.S.C. 1985, c. 1 (5th Supp.)
  | exciseTaxAct -- E-15
  | taxAdministration -- A-6.002
  | insurers -- A-32.1
  | publicProcurementAuthority -- A-33.2.1
  | municipalContracting -- C-65.01
  | publicContracting -- C-65.1
  | financialCooperatives -- C-67.3
  | financialDistribution -- D-9.2
  | municipalElections -- E-2.2
  | schoolElections -- E-2.3
  | electionAct -- E-3.3
  | moneyServices -- E-12.000001
  | taxation -- I-3
  | depositInstitutions -- I-13.2.2
  | derivatives -- I-14.01
  | antiCorruption -- L-6.1
  | constructionLabour -- R-20
  | trustCompanies -- S-29.02
  | fuelTax -- T-1
  | securities -- V-1.1
  | municipalConstruction -- C-19, r. 3
  | sectionSevenBodies -- C-65.1, r. 1.1
  | supplyContracts -- C-65.1, r. 2
  | serviceContracts -- C-65.1, r. 4
  | constructionContracts -- C-65.1, r. 5
  | informationTechnologyContracts -- C-65.1, r. 5.1
  deriving BEq, DecidableEq, Repr

/-- Printed subdivisions, kept separate from the section label. -/
inductive OffenceSubdivision where
  | number (label : String)
  | firstParagraph
  | letter (label : Char)
  deriving BEq, DecidableEq, Repr

/-- Ways in which the cited offence can depend on another listed offence. -/
inductive ScheduledOffenceRelation where
  | attemptOrAccessory
  | counsellingUncommitted
  | conspiracy
  | directedAuthorizedOrParticipated
  deriving BEq, DecidableEq, Repr

inductive ElectionOffencePredicate where
  | section87 | section90 | section91
  | section127Paragraph1 | section127Paragraph3 | section1278Paragraph1With90
  deriving BEq, DecidableEq, Repr

/-- Selected express limits from the schedule's summary column. A summary is
    neither a consolidated offence definition nor proof that its facts are met. -/
inductive OffenceQualifier where
  | asCited
  | electionFundForGovernmentContract
  | inCourseOfBusiness
  | scheduledOffence (relation : ScheduledOffenceRelation)
  | scheduledFiscalOffenceAssistance
  | electionPredicate (predicate : ElectionOffencePredicate)
  | languageDependentSummary
  deriving BEq, DecidableEq, Repr

structure ArchivedOffenceRow where
  /-- One-based table row, excluding the header and counting blank separators. -/
  sourceRow : Nat
  instrument : OffenceInstrument
  sectionLabel : String
  subdivisions : List OffenceSubdivision
  companionSection : Option String
  qualifier : OffenceQualifier
  deriving BEq, DecidableEq, Repr

/-- Every nonblank offence row from the 2 April 2026 schedule in archive order.
    A continuation cell inherits the preceding instrument and section locator. -/
def scheduleOneOffences : List ArchivedOffenceRow :=
  [⟨1, .criminalCode, "119", [], none, .asCited⟩,
   ⟨2, .criminalCode, "120", [], none, .asCited⟩,
   ⟨3, .criminalCode, "121", [], none, .electionFundForGovernmentContract⟩,
   ⟨4, .criminalCode, "122", [], none, .asCited⟩,
   ⟨5, .criminalCode, "123", [], none, .asCited⟩,
   ⟨6, .criminalCode, "124", [], none, .asCited⟩,
   ⟨7, .criminalCode, "125", [], none, .asCited⟩,
   ⟨8, .criminalCode, "132", [], none, .inCourseOfBusiness⟩,
   ⟨9, .criminalCode, "136", [], none, .inCourseOfBusiness⟩,
   ⟨10, .criminalCode, "220", [], none, .inCourseOfBusiness⟩,
   ⟨11, .criminalCode, "221", [], none, .inCourseOfBusiness⟩,
   ⟨12, .criminalCode, "236", [], none, .inCourseOfBusiness⟩,
   ⟨13, .criminalCode, "334", [], none, .inCourseOfBusiness⟩,
   ⟨14, .criminalCode, "336", [], none, .asCited⟩,
   ⟨15, .criminalCode, "337", [], none, .asCited⟩,
   ⟨16, .criminalCode, "346", [], none, .asCited⟩,
   ⟨17, .criminalCode, "347", [], none, .asCited⟩,
   ⟨18, .criminalCode, "362", [], none, .asCited⟩,
   ⟨19, .criminalCode, "366", [], none, .asCited⟩,
   ⟨20, .criminalCode, "368", [], none, .asCited⟩,
   ⟨21, .criminalCode, "375", [], none, .asCited⟩,
   ⟨22, .criminalCode, "380", [], none, .asCited⟩,
   ⟨23, .criminalCode, "382", [], none, .asCited⟩,
   ⟨24, .criminalCode, "382.1", [], none, .asCited⟩,
   ⟨25, .criminalCode, "388", [], none, .asCited⟩,
   ⟨26, .criminalCode, "397", [], none, .asCited⟩,
   ⟨27, .criminalCode, "398", [], none, .asCited⟩,
   ⟨28, .criminalCode, "422", [], none, .asCited⟩,
   ⟨29, .criminalCode, "426", [], none, .asCited⟩,
   ⟨30, .criminalCode, "462.31", [], none, .asCited⟩,
   ⟨31, .criminalCode, "463", [], none, .scheduledOffence .attemptOrAccessory⟩,
   ⟨32, .criminalCode, "464", [], none, .scheduledOffence .counsellingUncommitted⟩,
   ⟨33, .criminalCode, "465", [], none, .scheduledOffence .conspiracy⟩,
   ⟨34, .criminalCode, "467.11", [], none, .asCited⟩,
   ⟨35, .criminalCode, "467.12", [], none, .asCited⟩,
   ⟨36, .criminalCode, "467.13", [], none, .asCited⟩,
   ⟨38, .competitionAct, "45", [], none, .asCited⟩,
   ⟨39, .competitionAct, "46", [], none, .asCited⟩,
   ⟨40, .competitionAct, "47", [], none, .asCited⟩,
   ⟨42, .foreignPublicOfficials, "3", [], none, .asCited⟩,
   ⟨44, .controlledDrugsAndSubstances, "5", [], none, .asCited⟩,
   ⟨45, .controlledDrugsAndSubstances, "6", [], none, .asCited⟩,
   ⟨46, .controlledDrugsAndSubstances, "7", [], none, .asCited⟩,
   ⟨48, .cannabisAct, "9", [], none, .asCited⟩,
   ⟨49, .cannabisAct, "10", [], none, .asCited⟩,
   ⟨50, .cannabisAct, "11", [], none, .asCited⟩,
   ⟨51, .cannabisAct, "12", [], none, .asCited⟩,
   ⟨52, .cannabisAct, "14", [], none, .asCited⟩,
   ⟨54, .incomeTaxAct, "239", [.number "1", .letter 'a'], none, .asCited⟩,
   ⟨55, .incomeTaxAct, "239", [.number "1", .letter 'b'], none, .asCited⟩,
   ⟨56, .incomeTaxAct, "239", [.number "1", .letter 'c'], none, .asCited⟩,
   ⟨57, .incomeTaxAct, "239", [.number "1", .letter 'd'], none, .asCited⟩,
   ⟨58, .incomeTaxAct, "239", [.number "1", .letter 'e'], none, .asCited⟩,
   ⟨59, .incomeTaxAct, "239", [.number "1.1"], none, .asCited⟩,
   ⟨60, .incomeTaxAct, "239", [.number "2.1"], none, .asCited⟩,
   ⟨61, .incomeTaxAct, "239", [.number "2.2", .letter 'a'], none, .asCited⟩,
   ⟨62, .incomeTaxAct, "239", [.number "2.2", .letter 'b'], none, .asCited⟩,
   ⟨63, .incomeTaxAct, "239", [.number "2.21"], none, .asCited⟩,
   ⟨64, .incomeTaxAct, "239", [.number "2.3"], none, .asCited⟩,
   ⟨66, .exciseTaxAct, "327", [.number "1", .letter 'a'], none, .asCited⟩,
   ⟨67, .exciseTaxAct, "327", [.number "1", .letter 'b'], none, .asCited⟩,
   ⟨68, .exciseTaxAct, "327", [.number "1", .letter 'c'], none, .asCited⟩,
   ⟨69, .exciseTaxAct, "327", [.number "1", .letter 'd'], none, .asCited⟩,
   ⟨70, .exciseTaxAct, "327", [.number "1", .letter 'e'], none, .asCited⟩,
   ⟨72, .taxAdministration, "60.1", [], none, .asCited⟩,
   ⟨73, .taxAdministration, "60.2", [], none, .asCited⟩,
   ⟨74, .taxAdministration, "62", [], none, .asCited⟩,
   ⟨75, .taxAdministration, "62.0.1", [], none, .asCited⟩,
   ⟨76, .taxAdministration, "62.1", [], none, .asCited⟩,
   ⟨77, .taxAdministration, "68", [], none, .scheduledOffence .directedAuthorizedOrParticipated⟩,
   ⟨78, .taxAdministration, "68.0.1", [], none, .scheduledFiscalOffenceAssistance⟩,
   ⟨79, .taxAdministration, "71.3.2", [], none, .asCited⟩,
   ⟨81, .insurers, "515", [.number "4"], none, .asCited⟩,
   ⟨83, .publicProcurementAuthority, "67.2", [], none, .asCited⟩,
   ⟨85, .municipalContracting, "125", [], none, .asCited⟩,
   ⟨86, .municipalContracting, "126", [], none, .asCited⟩,
   ⟨87, .municipalContracting, "127", [], none, .asCited⟩,
   ⟨88, .municipalContracting, "128", [], none, .asCited⟩,
   ⟨89, .municipalContracting, "130", [], none, .asCited⟩,
   ⟨91, .publicContracting, "27.5", [], none, .asCited⟩,
   ⟨92, .publicContracting, "27.6", [], none, .asCited⟩,
   ⟨93, .publicContracting, "27.10.0.1", [], none, .asCited⟩,
   ⟨94, .publicContracting, "27.10.1", [], none, .asCited⟩,
   ⟨95, .publicContracting, "27.10.2", [], none, .asCited⟩,
   ⟨96, .publicContracting, "27.11", [], none, .asCited⟩,
   ⟨97, .publicContracting, "27.13", [], none, .asCited⟩,
   ⟨99, .financialCooperatives, "605", [], none, .asCited⟩,
   ⟨101, .financialDistribution, "16", [], (some "485"), .asCited⟩,
   ⟨102, .financialDistribution, "469", [], none, .asCited⟩,
   ⟨103, .financialDistribution, "469.1", [], none, .asCited⟩,
   ⟨105, .municipalElections, "610", [.number "2"], none, .asCited⟩,
   ⟨106, .municipalElections, "610", [.number "3"], none, .asCited⟩,
   ⟨107, .municipalElections, "610", [.number "4"], none, .asCited⟩,
   ⟨108, .municipalElections, "610.1", [.number "2"], none, .asCited⟩,
   ⟨110, .schoolElections, "219.8", [.number "2"], none, .asCited⟩,
   ⟨111, .schoolElections, "219.8", [.number "3"], none, .asCited⟩,
   ⟨112, .schoolElections, "219.8", [.number "4"], none, .asCited⟩,
   ⟨114, .electionAct, "564.1", [.number "1"], none, .asCited⟩,
   ⟨115, .electionAct, "564.1", [.number "2"], none, .asCited⟩,
   ⟨116, .electionAct, "564.2", [], none, .electionPredicate .section87⟩,
   ⟨117, .electionAct, "564.2", [], none, .electionPredicate .section90⟩,
   ⟨118, .electionAct, "564.2", [], none, .electionPredicate .section91⟩,
   ⟨119, .electionAct, "564.2", [], none, .electionPredicate .section127Paragraph1⟩,
   ⟨120, .electionAct, "564.2", [], none, .electionPredicate .section127Paragraph3⟩,
   ⟨121, .electionAct, "564.2", [], none, .electionPredicate .section1278Paragraph1With90⟩,
   ⟨123, .moneyServices, "66", [.number "1"], none, .languageDependentSummary⟩,
   ⟨125, .taxation, "1079.8.35", [.firstParagraph, .letter 'a'], none, .asCited⟩,
   ⟨126, .taxation, "1079.8.35", [.firstParagraph, .letter 'b'], none, .asCited⟩,
   ⟨127, .taxation, "1079.8.35", [.firstParagraph, .letter 'c'], none, .asCited⟩,
   ⟨128, .taxation, "1079.8.35", [.firstParagraph, .letter 'd'], none, .asCited⟩,
   ⟨129, .taxation, "1079.8.35", [.firstParagraph, .letter 'e'], none, .asCited⟩,
   ⟨130, .taxation, "1079.8.35", [.firstParagraph, .letter 'f'], none, .asCited⟩,
   ⟨132, .depositInstitutions, "46.2", [.number "3"], none, .asCited⟩,
   ⟨134, .derivatives, "65", [], (some "160"), .asCited⟩,
   ⟨135, .derivatives, "144", [], none, .asCited⟩,
   ⟨136, .derivatives, "145.1", [], none, .asCited⟩,
   ⟨137, .derivatives, "148", [.number "6"], none, .asCited⟩,
   ⟨138, .derivatives, "150", [], none, .asCited⟩,
   ⟨139, .derivatives, "151", [], none, .asCited⟩,
   ⟨141, .antiCorruption, "34", [], none, .asCited⟩,
   ⟨142, .antiCorruption, "35", [], none, .asCited⟩,
   ⟨144, .constructionLabour, "84", [], none, .asCited⟩,
   ⟨145, .constructionLabour, "111.1", [], none, .asCited⟩,
   ⟨146, .constructionLabour, "122", [.number "4"], none, .asCited⟩,
   ⟨148, .trustCompanies, "305", [.number "4"], none, .asCited⟩,
   ⟨150, .fuelTax, "44", [], none, .asCited⟩,
   ⟨152, .securities, "160", [], (some "202"), .asCited⟩,
   ⟨153, .securities, "187", [], none, .asCited⟩,
   ⟨154, .securities, "188", [], none, .asCited⟩,
   ⟨155, .securities, "189.1", [], none, .asCited⟩,
   ⟨156, .securities, "190", [], none, .asCited⟩,
   ⟨157, .securities, "195", [.number "6"], none, .asCited⟩,
   ⟨158, .securities, "195.2", [], none, .asCited⟩,
   ⟨159, .securities, "196", [], none, .asCited⟩,
   ⟨160, .securities, "197", [], none, .asCited⟩,
   ⟨161, .securities, "199.1", [], none, .asCited⟩,
   ⟨163, .municipalConstruction, "7", [], (some "10"), .asCited⟩,
   ⟨164, .municipalConstruction, "8", [], (some "10"), .asCited⟩,
   ⟨166, .sectionSevenBodies, "7", [], (some "10"), .asCited⟩,
   ⟨167, .sectionSevenBodies, "8", [], (some "10"), .asCited⟩,
   ⟨169, .supplyContracts, "37.4", [], (some "45.1"), .asCited⟩,
   ⟨170, .supplyContracts, "37.5", [], (some "45.1"), .asCited⟩,
   ⟨172, .serviceContracts, "50.4", [], (some "58.1"), .asCited⟩,
   ⟨173, .serviceContracts, "50.5", [], (some "58.1"), .asCited⟩,
   ⟨175, .constructionContracts, "40.6", [], (some "58.1"), .asCited⟩,
   ⟨176, .constructionContracts, "40.7", [], (some "58.1"), .asCited⟩,
   ⟨178, .informationTechnologyContracts, "65", [], (some "83"), .asCited⟩,
   ⟨179, .informationTechnologyContracts, "66", [], (some "83"), .asCited⟩]

/-- Archival lookup. The locator can match multiple rows with different qualifiers. -/
def scheduleOneRows (instrument : OffenceInstrument) (sectionLabel : String) :
    List ArchivedOffenceRow :=
  scheduleOneOffences.filter fun row =>
    row.instrument == instrument && row.sectionLabel == sectionLabel

/-- Archival inclusion by a supplied row and established qualifier only.
    Application under any originating section requires a separate legal assessment. -/
def scheduleOneInclusion (row : ArchivedOffenceRow) (qualifyingFactsSatisfied : Prop) : Prop :=
  row ∈ scheduleOneOffences ∧ qualifyingFactsSatisfied

end QuebecLaw.PublicContracting.Schedules
