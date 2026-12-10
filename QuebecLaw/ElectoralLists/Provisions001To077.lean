namespace QuebecLaw.ElectoralLists.Provisions001To077

/-- Verify the applicable edition and the provision’s application to the facts. -/
structure Context where
  eventDate : Nat
  historicalEditionVerified : Prop
  provisionApplicableAtEvent : String → Prop
  postReplacementSavingVerified : String → Prop

def Context.sectionApplies (c : Context) (provision : String) : Prop :=
  c.historicalEditionVerified ∧ c.provisionApplicableAtEvent provision ∧
    (c.eventDate < 19850313 ∨ c.postReplacementSavingVerified provision)

/-- Section 2. Selected urban polling-subdivision definition and express rural exceptions. -/
def ordinaryUrbanPollingSubdivision (c : Context) (municipalCensusPopulation : Nat) (subdivisionWhollyOrPartlyInMunicipality urbanDesignationOnRecommendation specialRuralClassification : Prop) : Prop :=
  c.sectionApplies "2" ∧
    (subdivisionWhollyOrPartlyInMunicipality ∧ (2000 < municipalCensusPopulation ∨ urbanDesignationOnRecommendation) ∧ ¬ specialRuralClassification)

/-- Section 4. Annual enumeration period begins second Monday after Labour Day and ends on forwarding revision abstracts. -/
def annualEnumerationPeriod (c : Context) (startsSecondMondayAfterLabourDay endsOnForwardingSpecifiedRevisionAbstracts : Prop) : Prop :=
  c.sectionApplies "4" ∧
    (startsSecondMondayAfterLabourDay ∧ endsOnForwardingSpecifiedRevisionAbstracts)

/-- Section 5. Preparation period runs from first enumeration day through revision end. -/
def electoralListPreparationPeriod (c : Context) (startsFirstDayOfEnumeration endsWithRevision : Prop) : Prop :=
  c.sectionApplies "5" ∧
    (startsFirstDayOfEnumeration ∧ endsWithRevision)

/-- Section 7. Schedule One numbered form or same-meaning substitute. -/
def numberedFormSufficiency (c : Context) (numberedScheduleOneFormForCase equivalentMeaning : Prop) : Prop :=
  c.sectionApplies "7" ∧
    (numberedScheduleOneFormForCase ∨ equivalentMeaning)

/-- Section 50. Annual appointments with two urban enumerators or one rural and prescribed timing. -/
def annualEnumeratorAppointment (c : Context) (weekTwoThursday appointedByReturningOfficer urbanSubdivision properRecommendationsOrFallback correctForm : Prop) (enumerators : Nat) : Prop :=
  c.sectionApplies "50" ∧
    (weekTwoThursday ∧ appointedByReturningOfficer ∧ properRecommendationsOrFallback ∧ correctForm ∧ ((urbanSubdivision ∧ enumerators = 2) ∨ (¬ urbanSubdivision ∧ enumerators = 1)))

/-- Section 51. Enumerator domiciled in the appointing electoral division. -/
def enumeratorDomicile (c : Context) (domiciledInDivisionOfAppointment : Prop) : Prop :=
  c.sectionApplies "51" ∧
    (domiciledInDivisionOfAppointment)

/-- Section 52. Written appointment notice and urban enumerator partner particulars. -/
def enumeratorAppointmentNotice (c : Context) (appointmentNotifiedInWriting urbanSubdivision otherEnumeratorNameAndAddressSent : Prop) : Prop :=
  c.sectionApplies "52" ∧
    (appointmentNotifiedInWriting ∧ (urbanSubdivision → otherEnumeratorNameAndAddressSent))

/-- Section 53. Oath on form 6 urban or form 28 rural, before duties, with duplicate sent. -/
def priorEnumeratorOath (c : Context) (urbanSubdivision : Bool) (formNumber : Nat) (beforeDuties sworn duplicateForwarded : Prop) : Prop :=
  c.sectionApplies "53" ∧
    (formNumber = (if urbanSubdivision then 6 else 28) ∧ beforeDuties ∧ sworn ∧ duplicateForwarded)

/-- Section 54. Required enumerator law, instructions, books and forms. -/
def enumeratorReferenceMaterials (c : Context) (fullActAndApprovedInstructions relevantExtract necessaryBooksAndBlankForms : Prop) : Prop :=
  c.sectionApplies "54" ∧
    ((fullActAndApprovedInstructions ∨ relevantExtract) ∧ necessaryBooksAndBlankForms)

/-- Section 55. Badge visibly displayed throughout enumeration. -/
def enumeratorBadgeDuty (c : Context) (duringEnumeration visibleDesignatedBadge : Prop) : Prop :=
  c.sectionApplies "55" ∧
    (duringEnumeration → visibleDesignatedBadge)

/-- Section 56. Returning officer list with required particulars and prompt transmission. -/
def enumeratorRegisterAndDelivery (c : Context) (returningOfficerListPrepared particularsIncluded sentForthwithToRequiredRecipients : Prop) : Prop :=
  c.sectionApplies "56" ∧
    (returningOfficerListPrepared ∧ particularsIncluded ∧ sentForthwithToRequiredRecipients)

/-- Section 57. Mandatory appointment when enumerator dies or cannot act. -/
def unableEnumeratorReplacement (c : Context) (diedOrUnable returningOfficerAppointedReplacement : Prop) : Prop :=
  c.sectionApplies "57" ∧
    (diedOrUnable → returningOfficerAppointedReplacement)

/-- Section 58. Urban enumerators work together and refer disagreements. -/
def jointUrbanEnumeration (c : Context) (worksJointly disagreement referredAndResolvedPromptly : Prop) : Prop :=
  c.sectionApplies "58" ∧
    (worksJointly ∧ (disagreement → referredAndResolvedPromptly))

/-- Section 59. Distinct urban calendar for annual and election-period enumeration. -/
def urbanEnumerationCalendar (c : Context) (electionPeriod ordinaryFromFourthMondayAtNineByThursday electionFromFifthWeekTuesdayAtNineByFriday : Prop) : Prop :=
  c.sectionApplies "59" ∧
    ((electionPeriod ∧ electionFromFifthWeekTuesdayAtNineByFriday) ∨ (¬ electionPeriod ∧ ordinaryFromFourthMondayAtNineByThursday))

/-- Section 60. Joint sworn enumeration, revision-end eligibility and entry at visited domicile. -/
def urbanElectorEntry (c : Context) (jointSwornVisit qualifiedAtRevisionEnd domiciledInVisitedDwelling entryMadeThere : Prop) : Prop :=
  c.sectionApplies "60" ∧
    (jointSwornVisit ∧ qualifiedAtRevisionEnd ∧ domiciledInVisitedDwelling ∧ entryMadeThere)

/-- Section 61. Two visit windows and card after unanswered first visit. -/
def urbanHouseholdVisitTimes (c : Context) (firstMinute secondMinute : Nat) (allQualifiedEnteredFirst noAnswerFirst leftRequiredCard : Prop) : Prop :=
  c.sectionApplies "61" ∧
    (540 ≤ firstMinute ∧ firstMinute ≤ 1080 ∧ (allQualifiedEnteredFirst ∨ (1140 ≤ secondMinute ∧ secondMinute ≤ 1320)) ∧ (noAnswerFirst → leftRequiredCard))

/-- Section 62. Personal observation before entry absent serious impediment. -/
def seePresentElectorBeforeEntry (c : Context) (presentElector seriousImpediment sawPersonallyBeforeEntry : Prop) : Prop :=
  c.sectionApplies "62" ∧
    (presentElector ∧ ¬ seriousImpediment → sawPersonallyBeforeEntry)

/-- Section 63. Optional doubt report in form 7 with sealed delivery. -/
def reportDoubtAboutEnteredElector (c : Context) (seriousDoubt afterEntering formSevenReport sealedTransmissionToRevisors : Prop) : Prop :=
  c.sectionApplies "63" ∧
    (seriousDoubt ∧ afterEntering ∧ formSevenReport ∧ sealedTransmissionToRevisors)

/-- Section 64. Signed form 8 left at registered elector’s domicile. -/
def leaveUrbanRegistrationCertificate (c : Context) (electorEntered formEightLeftAtDomicile signedByEnumerators : Prop) : Prop :=
  c.sectionApplies "64" ∧
    (electorEntered → formEightLeftAtDomicile ∧ signedByEnumerators)

/-- Section 65. Personal, family and sworn property-management routes for urban hotel or lodging-house entry. -/
def hotelOrLodgingHouseRegistration (c : Context) (requestedAtDomicile electorRequests unableDueToAbsenceOrIllness eligibleCoresidentFamilyRequests electorAbsent noCoresidentFamily managerSwornFormNine : Prop) : Prop :=
  c.sectionApplies "65" ∧
    (requestedAtDomicile ∧ (electorRequests ∨ (unableDueToAbsenceOrIllness ∧ eligibleCoresidentFamilyRequests) ∨ (electorAbsent ∧ noCoresidentFamily ∧ managerSwornFormNine)))

/-- Section 66. Special sections 67–69 apply in urban subdivisions of Montréal island and Québec City. -/
def specialUrbanEnumerationArea (c : Context) (urbanSubdivision montrealIslandOrQuebecCity : Prop) : Prop :=
  c.sectionApplies "66" ∧
    (urbanSubdivision ∧ montrealIslandOrQuebecCity)

/-- Section 67. Written sworn form 9 where serious impediment prevents personal observation. -/
def swornApplicationWhenNotSeen (c : Context) (seriousImpedimentPreventsPersonalObservation oralExceptionUnder68 writtenSwornFormNine : Prop) : Prop :=
  c.sectionApplies "67" ∧
    (seriousImpedimentPreventsPersonalObservation ∧ ¬ oralExceptionUnder68 → writtenSwornFormNine)

/-- Section 68. Oral exception for qualifying persons with one-domestic restriction. -/
def specialOralUrbanApplication (c : Context) (householderOrRelativeRoute residentDomesticRoute entersResidentDomestic : Prop) (domesticsEnteredByThisOralRequest : Nat) : Prop :=
  c.sectionApplies "68" ∧
    ((householderOrRelativeRoute ∨ residentDomesticRoute) ∧
      (entersResidentDomestic → domesticsEnteredByThisOralRequest ≤ 1))

/-- Section 69. Enumerator may administer section 67 oath. -/
def enumeratorAdministersSection67Oath (c : Context) (enumerator statutorySection67Oath : Prop) : Prop :=
  c.sectionApplies "69" ∧
    (enumerator ∧ statutorySection67Oath)

/-- Section 70. Separate urban lists include every certificate recipient. -/
def urbanSubdivisionListFromCertificates (c : Context) (separateListForEachUrbanSubdivision everyCertificateRecipientEntered : Prop) : Prop :=
  c.sectionApplies "70" ∧
    (separateListForEachUrbanSubdivision ∧ everyCertificateRecipientEntered)

/-- Section 71. Enumerator remuneration forfeiture for covered omissions or improper entries. -/
def forfeitEnumeratorRemuneration (c : Context) (wilfulWithoutReasonableExcuse omitsEntitledPerson entersIneligiblePerson : Prop) : Prop :=
  c.sectionApplies "71" ∧
    (wilfulWithoutReasonableExcuse ∧ (omitsEntitledPerson ∨ entersIneligiblePerson))

/-- Section 72. Elector entered only in domicile subdivision. -/
def listLimitedToDomicileSubdivision (c : Context) (listedInDomicileSubdivision : Prop) : Prop :=
  c.sectionApplies "72" ∧
    (listedInDomicileSubdivision)

/-- Section 73. Urban form 11, numeric order, prescribed particulars and age omission from posted copy. -/
def urbanListFormAndPostedAgeOmission (c : Context) (formEleven prescribedNumericNotAlphabeticOrder requiredHeadingAndDetails ageOmittedFromPostedCopy : Prop) : Prop :=
  c.sectionApplies "73" ∧
    (formEleven ∧ prescribedNumericNotAlphabeticOrder ∧ requiredHeadingAndDetails ∧ ageOmittedFromPostedCopy)

/-- Section 74. Complete, jointly certify and remit urban list by enumeration-week Saturday. -/
def completeAndCertifyUrbanList (c : Context) (byEnumerationWeekSaturday listCompleted jointFormTwelveOath sentToReturningOfficer : Prop) : Prop :=
  c.sectionApplies "74" ∧
    (byEnumerationWeekSaturday ∧ listCompleted ∧ jointFormTwelveOath ∧ sentToReturningOfficer)

end QuebecLaw.ElectoralLists.Provisions001To077
