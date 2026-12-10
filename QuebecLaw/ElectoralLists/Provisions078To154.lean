import Std

namespace QuebecLaw.ElectoralLists.Provisions078To154

/-- Historical applicability is independently established for the event and legal text. -/
structure Applicability where
  verifiedTextForEvent : Prop
  beforeReplacementOrVerifiedSaving : Prop

def Applicability.verified (a : Applicability) : Prop :=
  a.verifiedTextForEvent ∧ a.beforeReplacementOrVerifiedSaving

/-- Section 75. Second-revision printing from preceding annual enumeration with applicable changes. -/
def urbanSecondRevisionPrint (a : Applicability) (electionInstituted requiresSecondRevision printedFromLastEnumeration incorporatedApplicableRevisionChanges : Prop) : Prop :=
  a.verified ∧ (electionInstituted ∧ requiresSecondRevision → printedFromLastEnumeration ∧ incorporatedApplicableRevisionChanges)

/-- Section 77. Free copies to municipalities and school boards within fifteen days of receipt. -/
def sendPrintedLists (a : Applicability) (daysAfterReceipt : Nat) (localRecipient subdivisionInTerritory copySent free : Prop) : Prop :=
  a.verified ∧ (localRecipient ∧ subdivisionInTerritory → daysAfterReceipt ≤ 15 ∧ copySent ∧ free)

/-- Section 78. Recipient sends a dated signed receipt. -/
def urbanListReceipt (a : Applicability) (receivedUnder77 dated signed sentToReturningOfficer : Prop) : Prop :=
  a.verified ∧ (receivedUnder77 → dated ∧ signed ∧ sentToReturningOfficer)

/-- Section 79. Age omitted from list printed after annual enumeration. -/
def urbanPrintedListAge (a : Applicability) (ageIncluded : Prop) : Prop :=
  a.verified ∧ (¬ ageIncluded)

/-- Section 80. Twenty copies per eligible recipient and to director general. -/
def urbanListCopies (a : Applicability) (copiesPerEligibleRecipient copiesToDirector : Nat) : Prop :=
  a.verified ∧ (copiesPerEligibleRecipient = 20 ∧ copiesToDirector = 20)

/-- Section 81. Certified copy retained for public examination in office. -/
def certifiedUrbanOfficeCopy (a : Applicability) (underSection74 certified retainedForExamination : Prop) : Prop :=
  a.verified ∧ (underSection74 → certified ∧ retainedForExamination)

/-- Section 83. Daily hours of 08:00–22:00 during specified filing days. -/
def urbanApplicationOfficeHours (a : Applicability) (openTime closeTime : Nat) : Prop :=
  a.verified ∧ (openTime = 480 ∧ closeTime = 1320)

/-- Section 84. Three-member urban revision board. -/
def urbanBoardComposition (a : Applicability) (members : Nat) (urbanLists : Prop) : Prop :=
  a.verified ∧ (urbanLists ∧ members = 3)

/-- Section 85. Director general appoints third revisor when first two miss three-day deadline. -/
def urbanThirdRevisorFallback (a : Applicability) (threeDayPeriodExpired thirdAppointedByFirstTwo : Prop) : Prop :=
  a.verified ∧ (threeDayPeriodExpired ∧ ¬ thirdAppointedByFirstTwo)

/-- Section 86. Minimum qualifications and covered disqualifications, including candidates in preceding ten years. -/
def urbanRevisorEligibility (a : Applicability) (ofAge qualifiedElector recentCandidate senator legislativeCouncillor : Prop) : Prop :=
  a.verified ∧ (ofAge ∧ qualifiedElector ∧ ¬ recentCandidate ∧ ¬ senator ∧ ¬ legislativeCouncillor)

/-- Section 87. Conspicuous immediate notice of appointments in office. -/
def postAppointments (a : Applicability) (conspicuous postedForthwith inReturningOffice : Prop) : Prop :=
  a.verified ∧ (conspicuous ∧ postedForthwith ∧ inReturningOffice)

/-- Section 88. Pre-service Form 15 oath and duplicate to director general within five days. -/
def revisorOath (a : Applicability) (daysAfterAppointment : Nat) (tookForm15BeforeActing duplicateSentOrDelivered : Prop) : Prop :=
  a.verified ∧ (tookForm15BeforeActing ∧ duplicateSentOrDelivered ∧ daysAfterAppointment ≤ 5)

/-- Section 89. Chair and vice-chair chosen from board at first meeting. -/
def boardOfficerElection (a : Applicability) (firstMeeting chairChosenFromRevisors viceChairChosenFromRevisors : Prop) : Prop :=
  a.verified ∧ (firstMeeting ∧ chairChosenFromRevisors ∧ viceChairChosenFromRevisors)

/-- Section 90. Two revisors suffice for quorum. -/
def urbanQuorum (a : Applicability) (revisorsPresent : Nat) : Prop :=
  a.verified ∧ (2 ≤ revisorsPresent)

/-- Section 91. Chair’s casting vote on a tie. -/
def urbanCastingVote (a : Applicability) (tie chairCasts : Prop) : Prop :=
  a.verified ∧ (tie ∧ chairCasts)

/-- Section 92. Director general’s authorization needed for multiple secretaries. -/
def additionalSecretaries (a : Applicability) (boardInDivision directorGeneralAuthorized : Prop) : Prop :=
  a.verified ∧ (boardInDivision ∧ directorGeneralAuthorized)

/-- Section 93. Authority to inquire into entitlement to be entered. -/
def urbanInquiry (a : Applicability) (board dulyAuthorizedRevisor determinesListEntitlement : Prop) : Prop :=
  a.verified ∧ ((board ∨ dulyAuthorizedRevisor) ∧ determinesListEntitlement)

/-- Section 94. Access duty of municipal roll custodian for eligible requesters. -/
def accessToMunicipalRolls (a : Applicability) (custodian inUrbanMunicipality authorizedRequester accessGiven : Prop) : Prop :=
  a.verified ∧ (custodian ∧ inUrbanMunicipality ∧ authorizedRequester → accessGiven)

/-- Section 95. Board examines and corrects lists in assigned territory. -/
def urbanListReview (a : Applicability) (withinAssignedTerritory examined corrected : Prop) : Prop :=
  a.verified ∧ (withinAssignedTerritory → examined ∧ corrected)

/-- Section 96. Additional necessary revision time in same week. Replaced subsection excluded. -/
def additionalUrbanRevisionHours (a : Applicability) (scheduledHoursInsufficient additionalTimeTaken duringSameWeek : Prop) : Prop :=
  a.verified ∧ (scheduledHoursInsufficient → additionalTimeTaken ∧ duringSameWeek)

/-- Section 96.1. No second revision where election is ordered during annual enumeration for poll afterward. -/
def noSecondUrbanRevision (a : Applicability) (institutedDuringAnnualEnumeration pollingAfterEnumeration : Prop) : Prop :=
  a.verified ∧ (institutedDuringAnnualEnumeration ∧ pollingAfterEnumeration)

/-- Section 97. Personal correction of entry or striking status by written sworn prescribed application. -/
def urbanPersonalEntryOrStriking (a : Applicability) (qualified listed writing sworn correctForm : Prop) : Prop :=
  a.verified ∧ (((qualified ∧ ¬ listed) ∨ (¬ qualified ∧ listed)) ∧ writing ∧ sworn ∧ correctForm)

/-- Section 98. Form 23 prior special notice of one clear day. -/
def urbanPriorStrikingNotice (a : Applicability) (clearDays : Nat) (form23 servedBeforeConsideration : Prop) : Prop :=
  a.verified ∧ (1 ≤ clearDays ∧ form23 ∧ servedBeforeConsideration)

/-- Section 99. Board strikes after qualification inquiry and applicable notice. -/
def urbanStrikeOwnMotion (a : Applicability) (inquiryUnder93And94 foundUnqualified compliedWith98 removedName : Prop) : Prop :=
  a.verified ∧ (inquiryUnder93And94 ∧ foundUnqualified ∧ compliedWith98 → removedName)

/-- Section 100. Written sworn Form 24 application to correct own entry. -/
def urbanPersonalCorrection (a : Applicability) (nameOrDesignationError written sworn form24 : Prop) : Prop :=
  a.verified ∧ (nameOrDesignationError ∧ written ∧ sworn ∧ form24)

/-- Section 101. Specified identity, occupation, age and address particulars for applicant and subject. -/
def urbanApplicationParticulars (a : Applicability) (applicantParticulars subjectParticulars : Prop) : Prop :=
  a.verified ∧ (applicantParticulars ∧ subjectParticulars)

/-- Section 102. Board first verifies preparation and draws up minute. -/
def urbanListInitialAudit (a : Applicability) (regularityVerified minutePrepared : Prop) : Prop :=
  a.verified ∧ (regularityVerified ∧ minutePrepared)

/-- Section 103. Transfer entry within board territory upon striking application. -/
def urbanTransferEntry (a : Applicability) (strikingApplication eligibleOtherList inBoardsJurisdiction addedOtherList struckOriginal : Prop) : Prop :=
  a.verified ∧ (strikingApplication ∧ eligibleOtherList ∧ inBoardsJurisdiction → addedOtherList ∧ struckOriginal)

/-- Section 104. Person bears burden on Canadian citizenship question. -/
def citizenshipBurden (a : Applicability) (citizenshipDisputed burdenOnPerson : Prop) : Prop :=
  a.verified ∧ (citizenshipDisputed → burdenOnPerson)

/-- Section 105. Send two abstracts and revised list without delay. -/
def urbanAbstractDelivery (a : Applicability) (copies : Nat) (revisionComplete abstractsSentPromptly revisedListSent : Prop) : Prop :=
  a.verified ∧ (revisionComplete → copies = 2 ∧ abstractsSentPromptly ∧ revisedListSent)

/-- Section 106. Director general forwards complete returning officer directory. -/
def returningOfficersAddressList (a : Applicability) (complete names addresses forwardedToAll : Prop) : Prop :=
  a.verified ∧ (complete ∧ names ∧ addresses ∧ forwardedToAll)

/-- Section 107. Subject to section 133, use certified original plus change abstract. -/
def urbanElectionListDocuments (a : Applicability) (originalCertified changeAbstract section133Verified : Prop) : Prop :=
  a.verified ∧ (originalCertified ∧ changeAbstract ∧ section133Verified)

/-- Section 108. Send enumerators’ section 63 reports to board for covered Montréal or Québec territory. -/
def sendMetroReports (a : Applicability) (inSpecifiedTerritory section63ReportsTransmitted : Prop) : Prop :=
  a.verified ∧ (inSpecifiedTerritory → section63ReportsTransmitted)

/-- Section 109. Start and end of ordinary rural annual enumeration. -/
def ruralAnnualEnumeration (a : Applicability) (beganAtNineFourthMondayAfterLabourDay completedByThursday : Prop) : Prop :=
  a.verified ∧ (beganAtNineFourthMondayAfterLabourDay ∧ completedByThursday)

/-- Section 110. Sworn enumeration of required particulars of residents qualified by end of revision. -/
def ruralEnumerationInformation (a : Applicability) (sworn assignedSubdivision qualifiedAtRevisionEnd statutoryParticularsCollected : Prop) : Prop :=
  a.verified ∧ (sworn ∧ assignedSubdivision ∧ qualifiedAtRevisionEnd ∧ statutoryParticularsCollected)

/-- Section 111. Separate electoral list for each rural polling subdivision. -/
def separateRuralList (a : Applicability) (ruralSubdivision separateList : Prop) : Prop :=
  a.verified ∧ (ruralSubdivision → separateList)

/-- Section 112. Enroll every person found qualified on information gathered. -/
def enumeratedElectorEntry (a : Applicability) (informationShowsQualified included : Prop) : Prop :=
  a.verified ∧ (informationShowsQualified → included)

/-- Section 113. Forfeiture of remuneration for culpable omission or wrong entry. -/
def enumeratorRemunerationForfeiture (a : Applicability) (voluntarily withoutReasonableExcuse wrongOmission wrongEntry : Prop) : Prop :=
  a.verified ∧ (voluntarily ∧ withoutReasonableExcuse ∧ (wrongOmission ∨ wrongEntry))

/-- Section 114. Enter person only on subdivision list for domicile. -/
def listForDomicile (a : Applicability) (listed atDomicileSubdivision : Prop) : Prop :=
  a.verified ∧ (listed → atDomicileSubdivision)

/-- Section 115. Form 11 order by street or cadastral number. -/
def ruralListOrder (a : Applicability) (form11 housesNumbered streetNumberOrder cadastralOrder : Prop) : Prop :=
  a.verified ∧ (form11 ∧ (housesNumbered → streetNumberOrder) ∧ (¬ housesNumbered → cadastralOrder))

/-- Section 117. Finish roster and certify by sworn Form 29 by Saturday. Replaced subsection excluded. -/
def ruralListCertification (a : Applicability) (byEnumerationSaturday oathForm29 rosterCompleted : Prop) : Prop :=
  a.verified ∧ (byEnumerationSaturday ∧ oathForm29 ∧ rosterCompleted)

/-- Section 118. Second-revision rural printing using prior enumeration and relevant changes. -/
def ruralSecondRevisionPrint (a : Applicability) (electionInstituted requiresSecondRevision printedFromLastEnumeration changesIncluded : Prop) : Prop :=
  a.verified ∧ (electionInstituted ∧ requiresSecondRevision → printedFromLastEnumeration ∧ changesIncluded)

/-- Section 120. Free transmission to eligible municipalities or school boards within fifteen days. -/
def ruralLocalListDelivery (a : Applicability) (daysAfterReceipt : Nat) (eligibleMunicipalityOrSchoolBoard deliveredWithoutCharge : Prop) : Prop :=
  a.verified ∧ (eligibleMunicipalityOrSchoolBoard → deliveredWithoutCharge ∧ daysAfterReceipt ≤ 15)

/-- Section 121. Recipient sends dated signed receipt. -/
def ruralListReceipt (a : Applicability) (receivedUnder120 receiptDated receiptSigned receiptSent : Prop) : Prop :=
  a.verified ∧ (receivedUnder120 → receiptDated ∧ receiptSigned ∧ receiptSent)

/-- Section 122. Selected prerequisites for signed approval by returning officer. -/
def approveUnsignedOrUnswornList (a : Applicability) (unsigned unsworn examined legallyConforming reasonToExpectLateReturnFromCommunications : Prop) : Prop :=
  a.verified ∧ ((unsigned ∨ unsworn) ∧ examined ∧ legallyConforming ∧ reasonToExpectLateReturnFromCommunications)

/-- Section 123. Permission and compliant process for copied or mimeographed rural lists. -/
def authorizeRuralListCopies (a : Applicability) (directorGeneralPermits certifiedConformingProcess : Prop) : Prop :=
  a.verified ∧ (directorGeneralPermits ∧ certifiedConformingProcess)

/-- Section 124. Twenty copies per eligible recipient and to director general. -/
def ruralListCopies (a : Applicability) (copiesPerEligibleRecipient copiesToDirector : Nat) : Prop :=
  a.verified ∧ (copiesPerEligibleRecipient = 20 ∧ copiesToDirector = 20)

/-- Section 125. Certified copy kept for examination in office. -/
def certifiedRuralOfficeCopy (a : Applicability) (underSection117 certified retainedForExamination : Prop) : Prop :=
  a.verified ∧ (underSection117 → certified ∧ retainedForExamination)

/-- Section 126. One revisor may act alone if other absent or neglects to act. -/
def loneRuralRevisor (a : Applicability) (otherAbsent otherNeglects : Prop) : Prop :=
  a.verified ∧ (otherAbsent ∨ otherNeglects)

/-- Section 126.1. No second revision if election ordered during enumeration and poll fixed after. -/
def noSecondRuralRevision (a : Applicability) (institutedDuringAnnualEnumeration pollingAfterEnumeration : Prop) : Prop :=
  a.verified ∧ (institutedDuringAnnualEnumeration ∧ pollingAfterEnumeration)

/-- Section 127. Rural personal entry or striking application can be oral or written and must be sworn. -/
def ruralPersonalEntryOrStriking (a : Applicability) (qualified listed written oral sworn : Prop) : Prop :=
  a.verified ∧ (((qualified ∧ ¬ listed) ∨ (¬ qualified ∧ listed)) ∧ (written ∨ oral) ∧ sworn)

/-- Section 128. Ordinary Form 33 notice twelve hours before consideration. -/
def ordinaryRuralStrikingNotice (a : Applicability) (hours : Nat) (writtenForm33 messengerOrDelivery : Prop) : Prop :=
  a.verified ∧ (12 ≤ hours ∧ writtenForm33 ∧ messengerOrDelivery)

/-- Section 129. Own correction application can be written or oral under oath. -/
def ruralPersonalCorrection (a : Applicability) (nameOrDesignationError oral written sworn : Prop) : Prop :=
  a.verified ∧ (nameOrDesignationError ∧ (oral ∨ written) ∧ sworn)

/-- Section 130. Source list varies for ordinary versus second revision. -/
def ruralRevisionSource (a : Applicability) (secondRevision originalKeptByEnumerator suppliedByReturningOfficer : Prop) : Prop :=
  a.verified ∧ ((secondRevision → suppliedByReturningOfficer) ∧ (¬ secondRevision → originalKeptByEnumerator))

/-- Section 131. Use original certified or approved list plus change abstract, subject to section 133. -/
def ruralElectionListDocuments (a : Applicability) (enumeratorCertified officerApproved changeAbstract section133Verified : Prop) : Prop :=
  a.verified ∧ ((enumeratorCertified ∨ officerApproved) ∧ changeAbstract ∧ section133Verified)

/-- Section 132. Authorization route for alternate transmission for remote rural subdivision. -/
def remoteSubdivisionAlternateTransmission (a : Applicability) (enumeratedDuringElection remoteRural communicationsThreatenTimelyDelivery directorGeneralAuthorized : Prop) : Prop :=
  a.verified ∧ (enumeratedDuringElection ∧ remoteRural ∧ communicationsThreatenTimelyDelivery ∧ directorGeneralAuthorized)

/-- Section 133. List prepared and revised under Act exclusively official after revision. -/
def officialElectoralList (a : Applicability) (preparedUnderAct revisedUnderAct : Prop) : Prop :=
  a.verified ∧ (preparedUnderAct ∧ revisedUnderAct)

/-- Section 134. Continuing to act after receiving specified notice. -/
def continuingOfficerOffence (a : Applicability) (electionOfficer receivedStatutorySuspensionOrDismissalNotice continuedDuties : Prop) : Prop :=
  a.verified ∧ (electionOfficer ∧ receivedStatutorySuspensionOrDismissalNotice ∧ continuedDuties)

/-- Section 135. Acting as election officer without qualification under sections 22 and 23. -/
def unqualifiedOfficerOffence (a : Applicability) (actsAsElectionOfficer qualifiedUnder22And23 : Prop) : Prop :=
  a.verified ∧ (actsAsElectionOfficer ∧ ¬ qualifiedUnder22And23)

/-- Section 136. Selected offences for knowing inaccurate enrollment. Repealed subparagraph excluded. -/
def knowingListInaccuracy (a : Applicability) (preparingList knowinglyAddedIneligible knowinglyOmittedEligible : Prop) : Prop :=
  a.verified ∧ (preparingList ∧ (knowinglyAddedIneligible ∨ knowinglyOmittedEligible))

/-- Section 137. Residual liability where statutory duty not performed and no other punishment under Act. -/
def residualEnumerationOffence (a : Applicability) (requiredStatutoryAct omittedNeglectedOrRefused otherwisePunishableUnderAct : Prop) : Prop :=
  a.verified ∧ (requiredStatutoryAct ∧ omittedNeglectedOrRefused ∧ ¬ otherwisePunishableUnderAct)

/-- Section 138. Officer’s knowing entry or omission in furnished certified copy or extract. -/
def knowingCertifiedExtractOffence (a : Applicability) (officerResponsible furnishedCertifiedCopyOrExtract knowingImproperEntryOrOmission : Prop) : Prop :=
  a.verified ∧ (officerResponsible ∧ furnishedCertifiedCopyOrExtract ∧ knowingImproperEntryOrOmission)

end QuebecLaw.ElectoralLists.Provisions078To154
