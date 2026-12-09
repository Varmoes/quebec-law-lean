namespace QuebecLaw.LabourStandards

inductive PersonalAbsenceReason where
  | sickness | transplantDonation | accident | domesticViolence | sexualViolence

def section79_1_personalAbsenceAllowed (_reason : PersonalAbsenceReason)
    (employmentInjury : Prop) (weeksInTwelveMonthPeriod : Nat) : Prop :=
  ¬ employmentInjury ∧ weeksInTwelveMonthPeriod ≤ 26

def section79_1_crimeRelatedAbsenceGround (seriousBodilyInjuryDuringOrDirectlyFromOffence
    unableToHoldRegularPosition employmentInjury : Prop) : Prop :=
  seriousBodilyInjuryDuringOrDirectlyFromOffence ∧ unableToHoldRegularPosition ∧ ¬ employmentInjury

/-- The dates are day indices. The ordinary absence expiry is included where applicable. -/
def section79_1_crimeRelatedAbsenceTiming (offenceDay startDay endDay : Nat)
    (ordinaryAbsenceExpiryDay : Option Nat) : Prop :=
  max offenceDay (ordinaryAbsenceExpiryDay.getD offenceDay) ≤ startDay ∧
    startDay ≤ endDay ∧ endDay ≤ offenceDay + 104 * 7

def section79_1_1_circumstantialCrimeGround
    (probableInjuryFromCriminalOffence employeeProbablyPartyToOffence
      probablyContributedByGrossFault : Prop) : Prop :=
  probableInjuryFromCriminalOffence ∧ ¬ employeeProbablyPartyToOffence ∧
    ¬ probablyContributedByGrossFault

inductive CrimeInterventionSituation where
  | lawfulArrestOrAttempt | assistingPeaceOfficerArresting
  | lawfulPreventionOrAttempt | assistingPeaceOfficerPreventingOrAttemptingPrevention

def section79_1_2_injuryContextQualifies (_situation : CrimeInterventionSituation)
    (injurySufferedInContext : Prop) : Prop :=
  injurySufferedInContext

def section79_2_absenceNoticeRequirement (notifiedEmployerAsSoonAsPossible reasonsGiven : Prop) :
    Prop :=
  notifiedEmployerAsSoonAsPossible ∧ reasonsGiven

def section79_2_employerMayRequestDocument (circumstancesWarrant : Prop)
    (amongFirstThreeShortPeriodsInTwelveMonths : Prop) (consecutiveDays : Nat) : Prop :=
  circumstancesWarrant ∧ ¬ (amongFirstThreeShortPeriodsInTwelveMonths ∧ consecutiveDays ≤ 3)

def section79_2_partialOrIntermittentReturnPermitted
    (absenceUnderSecondParagraphOf79_1 employerConsents : Prop) : Prop :=
  absenceUnderSecondParagraphOf79_1 ∧ employerConsents

def section79_3_planParticipationProtection (contributionsRegularlyPaid participationUnaffected
    employerPaysUsualPart : Prop) : Prop :=
  employerPaysUsualPart ∧ (contributionsRegularlyPaid → participationUnaffected)

def section79_3_otherAdvantagesDeterminedByRegulation
    (governmentDeterminesByRegulation : Prop) : Prop :=
  governmentDeterminesByRegulation

def section79_4_returnRequirements (formerPositionStillExists reinstatedWithEquivalentBenefitsAndWages
    recognizesRightsAndPrivilegesAsIfAtWorkWhenPositionCeased : Prop) : Prop :=
  (formerPositionStillExists → reinstatedWithEquivalentBenefitsAndWages) ∧
    (¬ formerPositionStillExists → recognizesRightsAndPrivilegesAsIfAtWorkWhenPositionCeased)

def section79_4_preservesDisciplinaryActionForSufficientCause
    (consequencesOfCoveredEventsOrRepeatedAbsences goodAndSufficientCause : Prop) : Prop :=
  consequencesOfCoveredEventsOrRepeatedAbsences ∧ goodAndSufficientCause

def section79_5_returnRightsPreserved (counterfactualDismissalOrLayoff
    sameReturnRightsAsAffectedEmployees : Prop) : Prop :=
  counterfactualDismissalOrLayoff → sameReturnRightsAsAffectedEmployees

def section79_6_noAdditionalBenefitArisesSolelyFromLeave (wouldHaveHadBenefitIfAtWork
    benefitsClaimedUnderDivision : Prop) : Prop :=
  benefitsClaimedUnderDivision → wouldHaveHadBenefitIfAtWork

inductive FamilyAbsenceListedRelation where
  | employeeSpouse | listedFamilyOfEmployeeOrSpouse
  | spouseOfListedFamilyMember | childOfListedFamilyMember | spouseOfChildOfListedFamilyMember
  | fosterFamilyForEmployeeOrSpouse | fosterChildOfEmployeeOrSpouse
  | tutorOrPersonUnderTutorship | curatorOrPersonUnderCuratorship
  | incapableAppointerOfEmployeeOrSpouseAsMandatary | careBeneficiaryGivingRightToStatutoryBenefits

def section79_6_1_relativeUnderSections79_7Through79_8_1
    (_relation : FamilyAbsenceListedRelation) : Prop :=
  True

def section79_7_annualFamilyAbsenceAllowed (careHealthOrEducationObligationForChildOrSpousesChild
    healthOfRelative healthOfPersonCaredFor caregiverStatusProfessionallyAttested : Prop)
    (daysInYear : Nat) : Prop :=
  daysInYear ≤ 10 ∧ (careHealthOrEducationObligationForChildOrSpousesChild ∨ healthOfRelative ∨
    (healthOfPersonCaredFor ∧ caregiverStatusProfessionallyAttested))

def section79_7_dayMayBeDivided (employerConsents : Prop) : Prop :=
  employerConsents

def section79_7_employerMayRequestDocument (circumstancesWarrant documentIsMedicalCertificate :
    Prop) : Prop :=
  circumstancesWarrant ∧ ¬ documentIsMedicalCertificate

def section79_7_notificationAndMitigation (notifiesAsSoonAsPossible reasonableStepsToLimitLeave :
    Prop) : Prop :=
  notifiesAsSoonAsPossible ∧ reasonableStepsToLimitLeave

def section79_7_firstTwoDaysRemunerated (firstTwoQualifyingDays
    threeMonthsUninterruptedService : Prop) : Prop :=
  firstTwoQualifyingDays ∧ threeMonthsUninterruptedService

def section79_8_seriousIllnessOrAccidentAbsence
    (mustStayWithPerson seriousIllnessOrAccident relative caregiverStatusProfessionallyAttested : Prop)
    (personIsMinor : Bool) (weeksInTwelveMonths : Nat) : Prop :=
  mustStayWithPerson ∧ seriousIllnessOrAccident ∧ (relative ∨ caregiverStatusProfessionallyAttested) ∧
    weeksInTwelveMonths ≤ (if personIsMinor then 36 else 16)

def section79_8_minorChildSeriousPotentiallyFatalIllnessExtension
    (employeesMinorChild seriousPotentiallyFatalIllness medicallyCertified : Prop)
    (weeksAfterStart : Nat) : Prop :=
  employeesMinorChild ∧ seriousPotentiallyFatalIllness ∧ medicallyCertified ∧ weeksAfterStart ≤ 104

def section79_8_1_seriousPotentiallyFatalIllnessAbsence (mustStayWithPerson
    relativeOtherThanEmployeesMinorChild caregiverStatusProfessionallyAttested
    seriousPotentiallyFatalIllness medicallyCertified : Prop) (weeksInTwelveMonths : Nat) : Prop :=
  mustStayWithPerson ∧ (relativeOtherThanEmployeesMinorChild ∨ caregiverStatusProfessionallyAttested) ∧
    seriousPotentiallyFatalIllness ∧ medicallyCertified ∧ weeksInTwelveMonths ≤ 27

def section79_9_childCrimeInjuryExtension (mustStayWithEmployeesMinorChild
    seriousBodilyInjuryDuringOrDirectlyFromOffence unableToCarryOnUsualActivities : Prop)
    (weeksAfterStart : Nat) : Prop :=
  mustStayWithEmployeesMinorChild ∧ seriousBodilyInjuryDuringOrDirectlyFromOffence ∧
    unableToCarryOnUsualActivities ∧ weeksAfterStart ≤ 104

def section79_10_childDisappearanceAbsence (employeesMinorChildDisappeared : Prop)
    (weeks : Nat) : Prop :=
  employeesMinorChildDisappeared ∧ weeks ≤ 104

def section79_10_endWhenChildFound (ordinaryEndDay : Nat) (childFoundOnDay : Option Nat) : Nat :=
  match childFoundOnDay with
  | none => ordinaryEndDay
  | some foundDay => min ordinaryEndDay (foundDay + 11)

def section79_10_1_childDeathAbsence (employeesMinorChildDied : Prop) (weeks : Nat) : Prop :=
  employeesMinorChildDied ∧ weeks ≤ 104

inductive Section79_11Relative where
  | spouse | adultChild | parent

def section79_11_coveredDeathAbsence (_relation : Section79_11Relative) (diedBySuicide : Prop)
    (weeks : Nat) : Prop :=
  diedBySuicide ∧ weeks ≤ 104

def section79_12_crimeRelatedDeathAbsence (employeesSpouseOrAdultChildDied
    deathDuringOrDirectlyFromCriminalOffence : Prop) (weeks : Nat) : Prop :=
  employeesSpouseOrAdultChildDied ∧ deathDuringOrDirectlyFromCriminalOffence ∧ weeks ≤ 104

inductive CircumstantialFamilyAbsenceGround where
  | minorChildCrimeInjury | minorChildDisappearance | coveredSuicideDeath | spouseOrAdultChildCrimeDeath

def section79_13_circumstantialRule (applicableInjuryDeathOrDangerProbable
    employeeProbablyPartyOrGrosslyAtFault deceasedProbablyPartyOrGrosslyAtFault : Prop) :
    CircumstantialFamilyAbsenceGround → Prop
  | .spouseOrAdultChildCrimeDeath =>
    applicableInjuryDeathOrDangerProbable ∧ ¬ employeeProbablyPartyOrGrosslyAtFault ∧
      ¬ deceasedProbablyPartyOrGrosslyAtFault
  | _ => applicableInjuryDeathOrDangerProbable ∧ ¬ employeeProbablyPartyOrGrosslyAtFault

def section79_14_crimeInterventionSupportsFamilyLeave
    (coveredInjuryOrDeathUnder79_9Or79_12 : Prop) (_situation : CrimeInterventionSituation)
    (occurredInSituation : Prop) : Prop :=
  coveredInjuryOrDeathUnder79_9Or79_12 ∧ occurredInSituation

def section79_15_eventBasedAbsenceTiming (eventDay startDay endDay : Nat) : Prop :=
  eventDay ≤ startDay ∧ startDay ≤ endDay ∧ endDay ≤ eventDay + 104 * 7

def section79_15_partialOrIntermittentReturnPermitted (coveredEventBasedAbsence employerConsents :
    Prop) : Prop :=
  coveredEventBasedAbsence ∧ employerConsents

def section79_15_sameChildNewEventCombinedCap (newQualifyingEventInFirst104WeeksForSameChild : Prop)
    (firstEventDay commonLastAbsenceDay : Nat) : Prop :=
  newQualifyingEventInFirst104WeeksForSameChild → commonLastAbsenceDay ≤ firstEventDay + 104 * 7

inductive AdaptedFamilyAbsenceProtection where
  | firstAndThirdParagraphs79_2 | firstParagraph79_3 | section79_4 | section79_5 | section79_6

def section79_16_familyAbsenceProtectionsApply
    (_protection : AdaptedFamilyAbsenceProtection) (absenceUnderSections79_8Through79_12 : Prop) :
    Prop :=
  absenceUnderSections79_8Through79_12

def section79_16_remunerationAppliesToPersonalAbsence (absenceUnder79_1
    meetsSection79_7FifthParagraphRequirements : Prop) : Prop :=
  absenceUnder79_1 ∧ meetsSection79_7FifthParagraphRequirements

def section79_16_combinedRemunerationCap (daysAlreadyPaidForEitherBasisInYear : Nat) : Prop :=
  daysAlreadyPaidForEitherBasisInYear < 2

end QuebecLaw.LabourStandards
