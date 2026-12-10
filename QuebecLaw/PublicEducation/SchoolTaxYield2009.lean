import Std.Internal.Rat

namespace QuebecLaw.PublicEducation.SchoolTaxYield2009

open Std.Internal (Rat mkRat)

inductive ArchiveLanguage where
  | french
  | english
  deriving DecidableEq, Repr

/-- The archive records revocation effective June 26, 2010. The governing historical
    date and applicability of the regulation to the calculation must be verified. -/
def historicalRegulationApplies (schoolYearBeginning legalDateYYYYMMDD : Nat)
    (verifiedHistoricalApplicability : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ schoolYearBeginning = 2009 ∧ legalDateYYYYMMDD < 20100626

/-- Section 1. Inputs incorporate the legally verified enrolment, eligibility and
    exclusion rules. The vocational capacity difference is represented without rounding. -/
structure EligibleEnrolment where
  preschoolAgeFour : Rat
  preschoolAgeFive : Rat
  elementary : Rat
  secondary : Rat
  vocationalDiplomaAndSpecialization : Rat
  vocationalAttestationsAndConcurrentStudies : Rat
  vocationalCapacityDifference : Rat
  adultGeneralEducation : Rat
  studentsWithDisabilities : Rat
  preschoolFrenchLanguageSupport : Rat
  elementaryFrenchLanguageSupport : Rat
  secondaryFrenchLanguageSupport : Rat
  schoolDayCare : Rat
  exclusiveSchoolTransport : Rat
  qualifyingPublicTransit : Rat
  deriving Repr

def weightedEnrolment (record : EligibleEnrolment) : Rat :=
  record.preschoolAgeFour + (180 * record.preschoolAgeFive + 155 * record.elementary +
    240 * record.secondary + 340 * (record.vocationalDiplomaAndSpecialization +
    record.vocationalAttestationsAndConcurrentStudies + record.vocationalCapacityDifference) +
    240 * record.adultGeneralEducation + 640 * record.studentsWithDisabilities +
    225 * record.preschoolFrenchLanguageSupport + 240 * record.elementaryFrenchLanguageSupport +
    340 * record.secondaryFrenchLanguageSupport + 5 * record.schoolDayCare +
    75 * record.exclusiveSchoolTransport + 40 * record.qualifyingPublicTransit) / 100

/-- Section 2. The previous figure already incorporates the applicable prior-year adjustment.
    The current figure uses the count before any section 3 substitution. -/
structure DeclineComparison where
  previousWeightedWithApplicableAdjustment : Rat
  currentWeightedBeforeForecastSubstitution : Rat
  deriving Repr

private def nonnegative (value : Rat) : Rat :=
  if value < 0 then 0 else value

def enrolmentDecline (figures : DeclineComparison) : Rat :=
  nonnegative (99 * figures.previousWeightedWithApplicableAdjustment / 100 -
    figures.currentWeightedBeforeForecastSubstitution)

/-- The groups match paragraphs 1–3, including the specified disability categories. -/
def declineAdjustment (overall preschoolAndElementary secondary : DeclineComparison) : Rat :=
  let overallReduction := enrolmentDecline overall
  let groupReductions := enrolmentDecline preschoolAndElementary + enrolmentDecline secondary
  overallReduction + 37 * nonnegative (groupReductions - overallReduction) / 100

/-- Section 2 adds the decline adjustment to the section 1 weighted count. -/
def adjustedAllowableEnrolment (sectionOneCount : Rat)
    (overall preschoolAndElementary secondary : DeclineComparison) : Rat :=
  sectionOneCount + declineAdjustment overall preschoolAndElementary secondary

/-- Section 3. Threshold comparisons are verified against the preceding and forecast
    reference counts. This keeps the interpretation of “200 or 2%” external. -/
def forecastSubstitutionRequired (currentExceedsPreviousByStatutoryThreshold
    currentBelowForecastByStatutoryThreshold verifiedHistoricalApplicability : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ currentExceedsPreviousByStatutoryThreshold ∧
    currentBelowForecastByStatutoryThreshold

/-- Section 3 substitutes the three ordinary age-five, elementary and secondary inputs.
    The remaining categories are preserved by the update. -/
def substituteOrdinaryForecastCounts (record : EligibleEnrolment)
    (preschoolAgeFive elementary secondary : Rat) : EligibleEnrolment :=
  { record with preschoolAgeFive := preschoolAgeFive, elementary := elementary, secondary := secondary }

/-- Section 4(2). A positive applicable denominator and verified hours are required. -/
def partTimeAttendanceFractionMatches (activityHours minimumHours fraction : Rat)
    (verifiedHistoricalApplicability : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ 0 ≤ activityHours ∧ 0 < minimumHours ∧
    fraction = activityHours / minimumHours

def fullTimeEquivalentCount (eligibleFullTime : Rat) (partTimeFractions : List Rat) : Rat :=
  eligibleFullTime + partTimeFractions.foldl (· + ·) 0

/-- Section 4(1). Admissibility for weighted vocational enrolment. -/
def vocationalTrainingEligible (admittedFor2007_2008 centreUnderBoardJurisdiction
    vocationalProgramAuthorizedUnderSection467 verifiedHistoricalApplicability : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ admittedFor2007_2008 ∧ centreUnderBoardJurisdiction ∧
    vocationalProgramAuthorizedUnderSection467

/-- Section 4(3). The count is for a covered pupil enrolled on the specified date. -/
def dayCareStudentEligible (daysPerWeek dailyPeriods : Nat)
    (coveredPreschoolOrElementaryPupil enrolledInBoardDayCareSeptember30_2008
      verifiedHistoricalApplicability : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ coveredPreschoolOrElementaryPupil ∧
    enrolledInBoardDayCareSeptember30_2008 ∧ 3 ≤ daysPerWeek ∧ 2 ≤ dailyPeriods

/-- Section 4(4). Commuting service must cover the start and end of daily classes. -/
def transportationStudentEligible (boardProvidesTransportAtDailyStartAndEnd
    verifiedHistoricalApplicability : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ boardProvidesTransportAtDailyStartAndEnd

/-- Section 5. Amounts are in cents. -/
def perStudentAmountCents (allowableStudents : Rat) : Nat :=
  if allowableStudents < 1000 then 98923 else 76097

def baseAmountCents : Nat := 22828400

/-- Section 6. The repeal target is the prior regulation made by O.C. 599-2008. -/
def predecessorRegulationRevoked (orderNumber orderYear : Nat)
    (verifiedHistoricalSectionSixApplies : Prop) : Prop :=
  verifiedHistoricalSectionSixApplies ∧ orderNumber = 599 ∧ orderYear = 2008

structure AdultEducationArchiveRow where
  boardCode : Nat
  frenchBoardLabel : String
  englishBoardLabel : String
  frenchTenthsOfFTE : Nat
  englishTenthsOfFTE : Nat
  deriving DecidableEq, Repr

/-- Schedule. Board names and decimal counts are transcribed by language. -/
def archivedAdultEducationRows : List AdultEducationArchiveRow :=
  [ ⟨711000, "Monts-et-Marées, CS des", "des Monts-et-Marées", 5021, 5021⟩,
    ⟨712000, "Phares, CS des", "des Phares", 4454, 4454⟩,
    ⟨713000, "Fleuve-et-des-Lacs, CS du", "du Fleuve-et-des-Lacs", 2978, 2978⟩,
    ⟨714000, "Kamouraska-Rivière-du-Loup, CS de", "de Kamouraska-Rivière-du-Loup", 2853, 2853⟩,
    ⟨721000, "Pays-des-Bleuets, CS du", "du Pays-des-Bleuets", 5094, 5094⟩,
    ⟨722000, "Lac-Saint-Jean, CS du", "du Lac-Saint-Jean", 5449, 5449⟩,
    ⟨723000, "Rives-du-Saguenay, CS des", "des Rives-du-Saguenay", 8535, 8535⟩,
    ⟨724000, "De La Jonquière, CS", "De La Jonquière", 3897, 3897⟩,
    ⟨731000, "Charlevoix, CS de", "de Charlevoix", 1097, 1097⟩,
    ⟨732000, "Capitale, CS de la", "de la Capitale", 18973, 18973⟩,
    ⟨733000, "Découvreurs, CS des", "des Découvreurs", 5293, 5293⟩,
    ⟨734000, "Premières-Seigneuries, CS des", "des Premières-Seigneuries", 9640, 9640⟩,
    ⟨735000, "Portneuf, CS de", "de Portneuf", 1653, 1653⟩,
    ⟨741000, "Chemin-du-Roy, CS du", "du Chemin-du-Roy", 7455, 7455⟩,
    ⟨742000, "Énergie, CS de l’", "de l’Énergie", 5984, 5984⟩,
    ⟨751000, "Hauts-Cantons, CS des", "des Hauts-Cantons", 1960, 1960⟩,
    ⟨752000, "Région-de-Sherbrooke, CS de la", "de la Région-de-Sherbrooke", 10574, 10574⟩,
    ⟨753000, "Sommets, CS des", "des Sommets", 1923, 1923⟩,
    ⟨761000, "Pointe-de-l’Île, CS de la", "de la Pointe-de-l’Île", 28761, 28761⟩,
    ⟨762000, "Montréal, CS de", "de Montréal", 79141, 79141⟩,
    ⟨763000, "Marguerite-Bourgeoys, CS", "Marguerite-Bourgeoys", 26940, 26940⟩,
    ⟨771000, "Draveurs, CS des", "des Draveurs", 8940, 8940⟩,
    ⟨772000, "Portages-de-l’Outaouais, CS des", "des Portages-de-l’Outaouais", 6787, 6787⟩,
    ⟨773000, "Coeur-des-Vallées, CS au", "au Coeur-des-Vallées", 3518, 3518⟩,
    ⟨774000, "Hauts-Bois-de-l’Outaouais, CS des", "des Hauts-Bois-de-l’Outaouais", 3238, 3238⟩,
    ⟨781000, "Lac-Témiscamingue, CS du", "du Lac-Témiscamingue", 1304, 1304⟩,
    ⟨782000, "Rouyn-Noranda, CS de", "de Rouyn-Noranda", 3544, 3544⟩,
    ⟨783000, "Harricana, CS", "Harricana", 1899, 1899⟩,
    ⟨784000, "Or-et-des-Bois, CS de l’", "de l’Or-et-des-Bois", 3495, 3495⟩,
    ⟨785000, "Lac-Abitibi, CS du", "du Lac-Abitibi", 1228, 1228⟩,
    ⟨791000, "Estuaire, CS de l’", "de l’Estuaire", 2888, 2888⟩,
    ⟨792000, "Fer, CS du", "du Fer", 1663, 1663⟩,
    ⟨793000, "Moyenne-Côte-Nord, CS de la", "de la Moyenne-Côte-Nord", 284, 284⟩,
    ⟨801000, "Baie-James, CS de la", "de la Baie-James", 788, 788⟩,
    ⟨811000, "Îles, CS des", "des Îles", 82, 482⟩,
    ⟨812000, "Chic-Chocs, CS des", "des Chic-Chocs", 1900, 1900⟩,
    ⟨813000, "René-Lévesque, CS", "René-Lévesque", 3515, 3515⟩,
    ⟨821000, "Côte-du-Sud, CS de la", "de la Côte-du-Sud", 3288, 3288⟩,
    ⟨822000, "Appalaches, CS des", "des Appalaches", 2926, 2926⟩,
    ⟨823000, "Beauce-Etchemin, CS de la", "de la Beauce-Etchemin", 7066, 7066⟩,
    ⟨824000, "Navigateurs, CS des", "des Navigateurs", 5160, 5160⟩,
    ⟨831000, "Laval, CS de", "de Laval", 13313, 13313⟩,
    ⟨841000, "Affluents, CS des", "des Affluents", 12541, 12541⟩,
    ⟨842000, "Samares, CS des", "des Samares", 7976, 7976⟩,
    ⟨851000, "Seigneurie-des-Mille-Îles, CS de la", "de la Seigneurie-des-Mille-Îles", 8832, 8832⟩,
    ⟨852000, "Rivière-du-Nord, CS de la", "de la Rivière-du-Nord", 6637, 6637⟩,
    ⟨853000, "Laurentides, CS des", "des Laurentides", 2448, 2448⟩,
    ⟨854000, "Pierre-Neveu, CS", "Pierre-Neveu", 2731, 2731⟩,
    ⟨861000, "Sorel-Tracy, CS de", "de Sorel-Tracy", 4607, 4607⟩,
    ⟨862000, "Saint-Hyacinthe, CS de", "de Saint-Hyacinthe", 3647, 3647⟩,
    ⟨863000, "Hautes-Rivières, CS des", "des Hautes-Rivières", 4671, 4671⟩,
    ⟨864000, "Marie-Victorin, CS", "Marie-Victorin", 14201, 14201⟩,
    ⟨865000, "Patriotes, CS des", "des Patriotes", 5575, 5575⟩,
    ⟨866000, "Val-des-Cerfs, CS du", "du Val-des-Cerfs", 4393, 4393⟩,
    ⟨867000, "Grandes-Seigneuries, CS des", "des Grandes-Seigneuries", 6065, 6065⟩,
    ⟨868000, "Vallée-des-Tisserands, CS de la", "de la Vallée-des-Tisserands", 3725, 3725⟩,
    ⟨869000, "Trois-Lacs, CS des", "des Trois-Lacs", 3374, 3374⟩,
    ⟨871000, "Riveraine, CS de la", "de la Riveraine", 1950, 1950⟩,
    ⟨872000, "Bois-Francs, CS des", "des Bois-Francs", 4044, 4044⟩,
    ⟨873000, "Chênes, CS des", "des Chênes", 2976, 2976⟩,
    ⟨881000, "Central Québec, CS", "Central Québec", 500, 500⟩,
    ⟨882000, "Eastern Shores, CS", "Eastern Shores", 570, 570⟩,
    ⟨883000, "Eastern Townships, CS", "Eastern Townships", 1655, 1655⟩,
    ⟨884000, "Riverside, CS", "Riverside", 1753, 1753⟩,
    ⟨885000, "Sir-Wilfrid-Laurier, CS", "Sir Wilfrid Laurier", 3085, 3085⟩,
    ⟨886000, "Western Québec, CS", "Western Québec", 2269, 2269⟩,
    ⟨887000, "English-Montréal, CS", "English Montreal", 33350, 33350⟩,
    ⟨888000, "Lester-B.-Pearson, CS", "Lester B. Pearson", 13236, 13236⟩,
    ⟨889000, "New Frontiers, CS", "New Frontiers", 905, 905⟩ ]

def adultEducationTenthsOfFTE (language : ArchiveLanguage) (code : Nat) : Option Nat :=
  (archivedAdultEducationRows.find? fun row => row.boardCode == code).map fun row =>
    match language with
    | .french => row.frenchTenthsOfFTE
    | .english => row.englishTenthsOfFTE

/-- Unrounded section 1(6) weighted count, preserving the selected archive reading. -/
def weightedAdultEducationCount (language : ArchiveLanguage) (code : Nat) : Option Rat :=
  (adultEducationTenthsOfFTE language code).map fun tenths =>
    240 * mkRat (Int.ofNat tenths) 1000

end QuebecLaw.PublicEducation.SchoolTaxYield2009
