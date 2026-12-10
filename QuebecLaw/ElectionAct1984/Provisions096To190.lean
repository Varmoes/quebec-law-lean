import Std

namespace QuebecLaw.ElectionAct1984.Provisions096To190

/-- Historical applicability is independently established for the event and legal text. -/
structure Applicability where
  verifiedTextForEvent : Prop
  beforeReplacementOrVerifiedSaving : Prop

def Applicability.verified (a : Applicability) : Prop :=
  a.verifiedTextForEvent ∧ a.beforeReplacementOrVerifiedSaving

/-- Section 91.1. Deliver certified local lists to municipal clerk or secretary-treasurer free of charge. -/
def municipalElectoralListDelivery (a : Applicability) (municipalityOverlaps suppliedCertifiedRelevantLists suppliedFree : Prop) : Prop :=
  a.verified ∧ (municipalityOverlaps → suppliedCertifiedRelevantLists ∧ suppliedFree)

/-- Section 92. Transmit certified lists to eligible district sheriff for listed municipalities. -/
def sheriffElectoralListDelivery (a : Applicability) (districtOverlaps municipalityOnJurorsActList certifiedListTransmitted : Prop) : Prop :=
  a.verified ∧ (districtOverlaps ∧ municipalityOnJurorsActList → certifiedListTransmitted)

/-- Section 93. Ordinary printing route using last annual enumeration. -/
def printLastAnnualEnumeration (a : Applicability) (electionInstituted noElectionPeriodEnumeration annualEnumerationPrinted : Prop) : Prop :=
  a.verified ∧ (electionInstituted ∧ noElectionPeriodEnumeration → annualEnumerationPrinted)

/-- Section 94. Exclude age and occupation or profession from the printed list. -/
def printedListOmissions (a : Applicability) (includesAge includesOccupationOrProfession : Prop) : Prop :=
  a.verified ∧ (¬ includesAge ∧ ¬ includesOccupationOrProfession)

/-- Section 95. Send twenty copies per candidate immediately after printing. -/
def copiesToCandidate (a : Applicability) (copies : Nat) (immediate : Prop) : Prop :=
  a.verified ∧ (copies = 20 ∧ immediate)

/-- Section 96. Deliver printed subdivision list to each dwelling by twenty-second day before polling. -/
def listAtDwelling (a : Applicability) (daysBeforePoll : Nat) (printedSubdivisionListDelivered : Prop) : Prop :=
  a.verified ∧ (22 ≤ daysBeforePoll ∧ printedSubdivisionListDelivered)

/-- Section 97. Building owner or administrator must allow list distribution. -/
def allowDistribution (a : Applicability) (ownerOrAdministrator multipleDwelling allowedDistribution : Prop) : Prop :=
  a.verified ∧ (ownerOrAdministrator ∧ multipleDwelling → allowedDistribution)

/-- Section 98. Notice of electoral list revision in a newspaper circulating locally with places and hours. -/
def revisionNotice (a : Applicability) (localNewspaper providesFilingPlaces providesOpeningHours : Prop) : Prop :=
  a.verified ∧ (localNewspaper ∧ providesFilingPlaces ∧ providesOpeningHours)

/-- Section 99. Urban office count determined by chief electoral officer. -/
def numberOfFilingOffices (a : Applicability) (established required : Nat) : Prop :=
  a.verified ∧ (established = required)

/-- Section 100. Opening 10 a.m. and closing 10 p.m. on prescribed days. -/
def filingOfficeDailyHours (a : Applicability) (opens closes : Nat) : Prop :=
  a.verified ∧ (opens = 600 ∧ closes = 1320)

/-- Section 101. Appoint competent persons in number deemed necessary. -/
def filingOfficeAppointments (a : Applicability) (appointed consideredNecessary : Nat) (competent : Prop) : Prop :=
  a.verified ∧ (appointed = consideredNecessary ∧ competent)

/-- Section 102. Certified urban electoral lists available for electors at office. -/
def certifiedListsAtOffice (a : Applicability) (allUrbanSubdivisionLists certified availableToElectors : Prop) : Prop :=
  a.verified ∧ (allUrbanSubdivisionLists ∧ certified ∧ availableToElectors)

/-- Section 103. Selected assistance, form and oath responsibilities. -/
def filingOfficeOath (a : Applicability) (receivedApplicant administeredOath completedPrescribedForm : Prop) : Prop :=
  a.verified ∧ (receivedApplicant ∧ administeredOath ∧ completedPrescribedForm)

/-- Section 104. Forward day’s duly completed applications after office closure. -/
def dailyApplicationForwarding (a : Applicability) (dulyCompletedToday officeClosed forwardedToReturningOfficer : Prop) : Prop :=
  a.verified ∧ (dulyCompletedToday ∧ officeClosed → forwardedToReturningOfficer)

/-- Section 105. Voting qualification on polling day supports registration. -/
def registrationEligible (a : Applicability) (qualifiedOnPollingDay : Prop) : Prop :=
  a.verified ∧ (qualifiedOnPollingDay)

/-- Section 106. Common filing routes for omitted qualified elector or listed unqualified person. -/
def personalListRevisionApplication (a : Applicability) (qualified omittedAtWritDomicile listed : Prop) : Prop :=
  a.verified ∧ ((qualified ∧ omittedAtWritDomicile) ∨ (¬ qualified ∧ listed))

/-- Section 107. Accompany new entry application with striking request for old enumeration list. -/
def moveAfterEnumeration (a : Applicability) (entryApplicationAfterMove previousEnumerationListing accompaniedByStrikingApplication : Prop) : Prop :=
  a.verified ∧ (entryApplicationAfterMove ∧ previousEnumerationListing → accompaniedByStrikingApplication)

/-- Section 108. Accompany residence-based entry with striking application outside by-election. -/
def section60ResidenceApplication (a : Applicability) (workerStudentOrHospitalized appliesUnderSection60 byElection strikingAppliedFor : Prop) : Prop :=
  a.verified ∧ (workerStudentOrHospitalized ∧ appliesUnderSection60 ∧ ¬ byElection → strikingAppliedFor)

/-- Section 108.1. Qualifying relative or spouse may file specified applications. -/
def filingBySpouseOrRelative (a : Applicability) (listedSectionApplication spouse relative qualifiedToVote : Prop) : Prop :=
  a.verified ∧ (listedSectionApplication ∧ (spouse ∨ relative) ∧ qualifiedToVote)

/-- Section 109. Elector may file striking request for person wrongly on same subdivision list. -/
def challengeSameSubdivision (a : Applicability) (electorRegisteredInSubdivision personListedThere notEntitledThere : Prop) : Prop :=
  a.verified ∧ (electorRegisteredInSubdivision ∧ personListedThere ∧ notEntitledThere)

/-- Section 110. Elector, spouse or relative may apply to correct name or designation. -/
def correctionApplicant (a : Applicability) (nameOrDesignationError isElector spouse relative : Prop) : Prop :=
  a.verified ∧ (nameOrDesignationError ∧ (isElector ∨ spouse ∨ relative))

/-- Section 111. Sworn prescribed form by statutory Saturday. -/
def swornFilingDeadline (a : Applicability) (sworn prescribedForm byThirdWeekSaturday : Prop) : Prop :=
  a.verified ∧ (sworn ∧ prescribedForm ∧ byThirdWeekSaturday)

/-- Section 112. Same-day transmission for specified interdivision striking requests. -/
def interdivisionStrikingTransmission (a : Applicability) (anotherDivision requestUnder107Or108 sentSameDay : Prop) : Prop :=
  a.verified ∧ (anotherDivision ∧ requestUnder107Or108 → sentSameDay)

/-- Section 113. Urban board count and assignments set by chief electoral officer. -/
def urbanRevisionBoards (a : Applicability) (actual specified : Nat) (assignedAsSpecified : Prop) : Prop :=
  a.verified ∧ (actual = specified ∧ assignedAsSpecified)

/-- Section 114. Three revisors constitute ordinary board. -/
def boardSize (a : Applicability) (revisors : Nat) : Prop :=
  a.verified ∧ (revisors = 3)

/-- Section 115. Elector in division or adjacent division, excluding senators and candidates in preceding ten years. -/
def eligibleRevisor (a : Applicability) (electorHere electorAdjoining recentFederalOrProvincialCandidate senator : Prop) : Prop :=
  a.verified ∧ ((electorHere ∨ electorAdjoining) ∧ ¬ recentFederalOrProvincialCandidate ∧ ¬ senator)

/-- Section 116. Appointment of two revisors by prescribed Tuesday under applicable cross-references. -/
def appointTwoRevisors (a : Applicability) (appointed : Nat) (byFourthWeekTuesday underSections65To67 : Prop) : Prop :=
  a.verified ∧ (appointed = 2 ∧ byFourthWeekTuesday ∧ underSections65To67)

/-- Section 117. Fallback appointment when recommendation missing, late or unqualified. -/
def fallbackRevisorAppointment (a : Applicability) (recommendationReceived byFourthWeekMonday nomineeQualified : Prop) : Prop :=
  a.verified ∧ (¬ (recommendationReceived ∧ byFourthWeekMonday ∧ nomineeQualified))

/-- Section 118. Chief electoral officer appoints upon expiration of first two revisors’ opportunity. -/
def thirdRevisorFallback (a : Applicability) (elapsedDays : Nat) (appointedByTwo : Prop) : Prop :=
  a.verified ∧ (3 ≤ elapsedDays ∧ ¬ appointedByTwo)

/-- Section 119. Post board lists and send to specified recipients. -/
def publishRevisorList (a : Applicability) (postedOfficialOffice sentChiefOfficer sentEachCandidate sentPartyAuthorities : Prop) : Prop :=
  a.verified ∧ (postedOfficialOffice ∧ sentChiefOfficer ∧ sentEachCandidate ∧ sentPartyAuthorities)

/-- Section 120. Ordinary appointments of secretary and two investigating assistants. -/
def revisionAssistants (a : Applicability) (investigatingAssistants : Nat) (secretaryAppointed : Prop) : Prop :=
  a.verified ∧ (investigatingAssistants = 2 ∧ secretaryAppointed)

/-- Section 121. Selected revision secretary functions. -/
def revisionSecretaryDuties (a : Applicability) (decisionsRecorded noticesPrepared changesStatementsCompleted : Prop) : Prop :=
  a.verified ∧ (decisionsRecorded ∧ noticesPrepared ∧ changesStatementsCompleted)

/-- Section 122. Serve notices and gather requested relevant information. -/
def investigatingAssistantDuties (a : Applicability) (servedRequiredNotices boardRequestedInformation gatheredRelevantInformation : Prop) : Prop :=
  a.verified ∧ (servedRequiredNotices ∧ (boardRequestedInformation → gatheredRelevantInformation))

/-- Section 123. Investigating assistants must work jointly. -/
def investigatorsWorkTogether (a : Applicability) (conductedWork workedJointly : Prop) : Prop :=
  a.verified ∧ (conductedWork → workedJointly)

/-- Section 124. Selected documents due at latest day before board begins work. -/
def preRevisionMaterials (a : Applicability) (byDayBefore revisionDirections certifiedAssignedList : Prop) : Prop :=
  a.verified ∧ (byDayBefore ∧ revisionDirections ∧ certifiedAssignedList)

/-- Section 125. Returning officer forwards relevant applications to board upon receipt. -/
def routeRevisionApplication (a : Applicability) (concernsBoard handledByFilingOffice onReceiptSentToBoard : Prop) : Prop :=
  a.verified ∧ (concernsBoard ∧ handledByFilingOffice → onReceiptSentToBoard)

/-- Section 126. Board must extend urban hours when prescribed hours insufficient. -/
def additionalUrbanSittings (a : Applicability) (ordinaryHoursInsufficient tookNecessaryAdditionalTime : Prop) : Prop :=
  a.verified ∧ (ordinaryHoursInsufficient → tookNecessaryAdditionalTime)

/-- Section 127. Source of recommendation for chair. -/
def boardChairRecommendation (a : Applicability) (firstPlaceAuthorizedParty electedIndependentMember : Prop) : Prop :=
  a.verified ∧ (firstPlaceAuthorizedParty ∨ electedIndependentMember)

/-- Section 128. At least two revisors needed for quorum. -/
def revisorQuorum (a : Applicability) (present : Nat) : Prop :=
  a.verified ∧ (2 ≤ present)

/-- Section 129. Chair or, if absent, vice-chair has tie-breaking vote. -/
def castingVote (a : Applicability) (tied chairPresent castByChair castByViceChair : Prop) : Prop :=
  a.verified ∧ (tied ∧ ((chairPresent ∧ castByChair) ∨ (¬ chairPresent ∧ castByViceChair)))

/-- Section 130. Selected preliminary list verification. -/
def initialReviewOfLists (a : Applicability) (checkedAssignedSubdivisions checkedIdentifiers checkedCounts : Prop) : Prop :=
  a.verified ∧ (checkedAssignedSubdivisions ∧ checkedIdentifiers ∧ checkedCounts)

/-- Section 131. Review applications, enumerator reports and sworn depositions. -/
def reviewApplicationsAndReports (a : Applicability) (reviewedApplications reviewedDoubtfulEntries acceptedSwornDepositions : Prop) : Prop :=
  a.verified ∧ (reviewedApplications ∧ reviewedDoubtfulEntries ∧ acceptedSwornDepositions)

/-- Section 132. Board or duly authorized revisor may inquire into entitlement. -/
def inquiryAuthority (a : Applicability) (board authorizedRevisor verifiesListEntitlement : Prop) : Prop :=
  a.verified ∧ ((board ∨ authorizedRevisor) ∧ verifiesListEntitlement)

/-- Section 133. Municipal assessment and collection rolls available free. -/
def freeMunicipalRollAccess (a : Applicability) (municipalCorporation currentRolls freeAccess : Prop) : Prop :=
  a.verified ∧ (municipalCorporation ∧ currentRolls → freeAccess)

/-- Section 134. Prior special notice of one clear day in prescribed form. -/
def priorStrikingNotice (a : Applicability) (clearDays : Nat) (beforeConsideration prescribedForm : Prop) : Prop :=
  a.verified ∧ (1 ≤ clearDays ∧ beforeConsideration ∧ prescribedForm)

/-- Section 135. Transfer entry to appropriate list within board jurisdiction. -/
def moveEntryWithinJurisdiction (a : Applicability) (entitledOtherList boardJurisdiction newlyEntered struckOriginal : Prop) : Prop :=
  a.verified ∧ (entitledOtherList ∧ boardJurisdiction → newlyEntered ∧ struckOriginal)

/-- Section 136. Strike after inquiry and applicable notice. -/
def ownInitiativeStriking (a : Applicability) (inquiryDeterminedNotEntitled priorSection134Notice struck : Prop) : Prop :=
  a.verified ∧ (inquiryDeterminedNotEntitled ∧ priorSection134Notice → struck)

/-- Section 137. Board may correct name or designation on its own initiative after inquiry. -/
def ownInitiativeCorrection (a : Applicability) (inquiry nameOrDesignationErroneous : Prop) : Prop :=
  a.verified ∧ (inquiry ∧ nameOrDesignationErroneous)

/-- Section 138. Person bears evidentiary burden on their Canadian citizenship. -/
def citizenshipBurden (a : Applicability) (citizenshipInIssue burdenOnPerson : Prop) : Prop :=
  a.verified ∧ (citizenshipInIssue → burdenOnPerson)

/-- Section 139. Prescribed abstract of each change when board completes work. -/
def abstractOfChanges (a : Applicability) (revisionComplete prescribedForm eachChangeRecorded : Prop) : Prop :=
  a.verified ∧ (revisionComplete → prescribedForm ∧ eachChangeRecorded)

/-- Section 140. Certify pre- and post-revision totals and categories of changes. -/
def certifiedRevisionCounts (a : Applicability) (preRevisionCount changesCounts postRevisionCount : Prop) : Prop :=
  a.verified ∧ (preRevisionCount ∧ changesCounts ∧ postRevisionCount)

/-- Section 141. Certify enough abstracts to enable five per candidate. -/
def sufficientCertifiedAbstracts (a : Applicability) (copiesPerCandidate : Nat) : Prop :=
  a.verified ∧ (5 ≤ copiesPerCandidate)

/-- Section 142. Remit abstracts, certified copies and revised list by specified Saturday. -/
def remitRevisionResults (a : Applicability) (bySecondWeekSaturday sentAbstracts certifiedCopies revisedList : Prop) : Prop :=
  a.verified ∧ (bySecondWeekSaturday ∧ sentAbstracts ∧ certifiedCopies ∧ revisedList)

/-- Section 143. Immediately transmit five certified copies to each candidate. -/
def abstractCopiesToCandidate (a : Applicability) (copies : Nat) (certified immediatelyTransmitted : Prop) : Prop :=
  a.verified ∧ (copies = 5 ∧ certified ∧ immediatelyTransmitted)

/-- Section 143.1. Send certified abstracts to clerk or secretary-treasurer free of charge. -/
def municipalAbstractDelivery (a : Applicability) (municipalityOverlaps certifiedRelevantAbstracts free : Prop) : Prop :=
  a.verified ∧ (municipalityOverlaps → certifiedRelevantAbstracts ∧ free)

/-- Section 144. Returning officer may make, certify and distribute additional copies without charge. -/
def makeAdditionalAbstractCopies (a : Applicability) (insufficient certified free recipientEntitled : Prop) : Prop :=
  a.verified ∧ (insufficient ∧ certified ∧ free ∧ recipientEntitled)

/-- Section 145. Three-revisor multi-subdivision rural board sits in municipality. -/
def ruralMultiSubdivisionBoard (a : Applicability) (subdivisions revisors : Nat) (rural inMunicipality : Prop) : Prop :=
  a.verified ∧ (rural ∧ 1 < subdivisions ∧ revisors = 3 ∧ inMunicipality)

/-- Section 146. Imported whole-number labels with verified necessary changes. -/
def ruralMultiSubdivisionImportedRules (a : Applicability) (sectionNumber : Nat) (verifiedNecessaryAdaptation : Prop) : Prop :=
  a.verified ∧ (((115 ≤ sectionNumber ∧ sectionNumber ≤ 119) ∨ sectionNumber = 124 ∨ (127 ≤ sectionNumber ∧ sectionNumber ≤ 144)) ∧ verifiedNecessaryAdaptation)

/-- Section 147. Extend rural board sitting hours when scheduled hours insufficient. -/
def additionalRuralBoardSittings (a : Applicability) (ordinaryHoursInsufficient tookNecessaryAdditionalTime : Prop) : Prop :=
  a.verified ∧ (ordinaryHoursInsufficient → tookNecessaryAdditionalTime)

/-- Section 148. Applications go to rural board under sections 106–112. -/
def ruralBoardApplication (a : Applicability) (entryStrikingOrCorrection filedWithBoard compliesWithImportedRules : Prop) : Prop :=
  a.verified ∧ (entryStrikingOrCorrection ∧ filedWithBoard ∧ compliesWithImportedRules)

/-- Section 149. Ordinary rural single-subdivision route with two revisors. -/
def singleSubdivisionRevision (a : Applicability) (revisors : Nat) (rural singleSubdivision withinSubdivision : Prop) : Prop :=
  a.verified ∧ (rural ∧ singleSubdivision ∧ withinSubdivision ∧ revisors = 2)

/-- Section 150. Imported whole-number labels for consistent provisions, adapted as required. -/
def singleSubdivisionImportedRules (a : Applicability) (sectionNumber : Nat) (appliesWithChanges inconsistent : Prop) : Prop :=
  a.verified ∧ (((115 ≤ sectionNumber ∧ sectionNumber ≤ 117) ∨ sectionNumber = 119 ∨ sectionNumber = 124 ∨ (130 ≤ sectionNumber ∧ sectionNumber ≤ 134) ∨ (136 ≤ sectionNumber ∧ sectionNumber ≤ 144)) ∧ appliesWithChanges ∧ ¬ inconsistent)

/-- Section 151. Extend two-revisor sitting hours when scheduled hours insufficient. -/
def additionalTwoRevisorSittings (a : Applicability) (ordinaryHoursInsufficient tookNecessaryAdditionalTime : Prop) : Prop :=
  a.verified ∧ (ordinaryHoursInsufficient → tookNecessaryAdditionalTime)

/-- Section 152. Apply to revisors under sections 106–112. -/
def applyToTwoRevisors (a : Applicability) (entryStrikingOrCorrection filedWithRevisors compliesWithImportedRules : Prop) : Prop :=
  a.verified ∧ (entryStrikingOrCorrection ∧ filedWithRevisors ∧ compliesWithImportedRules)

/-- Section 153. Remaining revisor may act alone if other absent or neglects to act. -/
def oneRevisorMayAct (a : Applicability) (otherAbsent otherNeglects : Prop) : Prop :=
  a.verified ∧ (otherAbsent ∨ otherNeglects)

/-- Section 154. Returning officer immediately decides dispute referred by two revisors. -/
def resolveRevisorDisagreement (a : Applicability) (disagreement referred returningOfficerImmediatelyDecided : Prop) : Prop :=
  a.verified ∧ (disagreement → referred ∧ returningOfficerImmediatelyDecided)

/-- Section 155. Only duly prepared and revised list is official, effective after revision. -/
def officialListAfterRevision (a : Applicability) (preparedUnderTitle revisedUnderTitle : Prop) : Prop :=
  a.verified ∧ (preparedUnderTitle ∧ revisedUnderTitle)

/-- Section 156. Order addressed to chief electoral officer fixing date and identifying divisions. -/
def orderInstitutesElection (a : Applicability) (addressedToChiefOfficer fixesDate identifiesDivisions : Prop) : Prop :=
  a.verified ∧ (addressedToChiefOfficer ∧ fixesDate ∧ identifiesDivisions)

/-- Section 157. Same polling date across divisions in general election. -/
def commonGeneralElectionDate (a : Applicability) (dateA dateB : Nat) (generalElection : Prop) : Prop :=
  a.verified ∧ (generalElection → dateA = dateB)

/-- Section 158. Existing by-election order becomes null upon general-election order. -/
def generalWritNullifiesByElection (a : Applicability) (generalElectionOrderIssued byElectionOrderExists : Prop) : Prop :=
  a.verified ∧ (generalElectionOrderIssued ∧ byElectionOrderExists)

/-- Section 159. Sixth Monday ordinarily. Seventh or eighth in verified statutory period depending on order weekday. -/
def scheduledMonday (a : Applicability) (ordinal : Nat) (summerRule earlyWeekOrder : Prop) : Prop :=
  a.verified ∧ ((¬ summerRule ∧ ordinal = 6) ∨ (summerRule ∧ earlyWeekOrder ∧ ordinal = 7) ∨ (summerRule ∧ ¬ earlyWeekOrder ∧ ordinal = 8))

/-- Section 160. Immediately establish accessible official office in division upon receipt of order. -/
def establishOfficialOffice (a : Applicability) (orderCopyReceived openedImmediately accessible inDivision : Prop) : Prop :=
  a.verified ∧ (orderCopyReceived → openedImmediately ∧ accessible ∧ inDivision)

/-- Section 161. Chief electoral officer publishes calendar using applicable Schedule B or C. -/
def publishElectionCalendar (a : Applicability) (published fitsApplicableSchedule : Prop) : Prop :=
  a.verified ∧ (published ∧ fitsApplicableSchedule)

/-- Section 162. Send advance poll notice and manual by twenty-second day before polling. -/
def advancePollingNotice (a : Applicability) (daysBeforePolling : Nat) (notice sentChiefOfficerManual : Prop) : Prop :=
  a.verified ∧ (22 ≤ daysBeforePolling ∧ notice ∧ sentChiefOfficerManual)

/-- Section 163. Send each dwelling reminder by second day before polling. -/
def ordinaryPollingReminder (a : Applicability) (daysBeforePolling : Nat) (reminderSent : Prop) : Prop :=
  a.verified ∧ (2 ≤ daysBeforePolling ∧ reminderSent)

/-- Section 164. Baseline entitlement of elector to be elected, subject to disqualifications. -/
def baselineCandidacy (a : Applicability) (elector : Prop) : Prop :=
  a.verified ∧ (elector)

/-- Section 165. Selected office-based disqualifications. -/
def officeDisqualification (a : Applicability) (judge officialAgentDuringElection federalParliamentMember : Prop) : Prop :=
  a.verified ∧ (judge ∨ officialAgentDuringElection ∨ federalParliamentMember)

/-- Section 166. No simultaneous candidacy in multiple divisions. -/
def oneSimultaneousCandidacy (a : Applicability) (divisions : Nat) : Prop :=
  a.verified ∧ (divisions ≤ 1)

/-- Section 167. Covered former officials must have left office at least three months before election order. -/
def formerElectoralOfficerCandidacy (a : Applicability) (monthsSinceOffice : Nat) (formerlyCoveredOffice : Prop) : Prop :=
  a.verified ∧ (formerlyCoveredOffice → 3 ≤ monthsSinceOffice)

/-- Section 168. File at official office by 2 p.m. on sixteenth day before polling. -/
def nominationDeadline (a : Applicability) (daysBeforePolling minutesAfterMidnight : Nat) (officialOffice : Prop) : Prop :=
  a.verified ∧ (officialOffice ∧ (16 < daysBeforePolling ∨ (daysBeforePolling = 16 ∧ minutesAfterMidnight ≤ 840)))

/-- Section 169. Prospective candidate may designate mandatary. -/
def candidacyMandatary (a : Applicability) (seekingCandidacy designated : Prop) : Prop :=
  a.verified ∧ (seekingCandidacy ∧ designated)

/-- Section 170. Nomination on prescribed form signed by prospective candidate. -/
def formAndSignature (a : Applicability) (prescribedNominationForm signedByApplicant : Prop) : Prop :=
  a.verified ∧ (prescribedNominationForm ∧ signedByApplicant)

/-- Section 171. Ordinary name may be used if commonly known and offered in good faith. -/
def ordinaryCandidateName (a : Applicability) (nameCommonlyKnown actingInGoodFaith : Prop) : Prop :=
  a.verified ∧ (nameCommonlyKnown ∧ actingInGoodFaith)

/-- Section 172. Prescribed photograph signed by two local electors who know candidate. -/
def nominationPhotoAttestation (a : Applicability) (signingElectors : Nat) (prescribedPhoto localElectors knowApplicant : Prop) : Prop :=
  a.verified ∧ (prescribedPhoto ∧ signingElectors = 2 ∧ localElectors ∧ knowApplicant)

/-- Section 173. Sixty local elector signatures with addresses and authorized collector. -/
def nominationSignatureMinimum (a : Applicability) (validSignaturesWithAddresses : Nat) (collectedByCandidateOrMandatary : Prop) : Prop :=
  a.verified ∧ (60 ≤ validSignaturesWithAddresses ∧ collectedByCandidateOrMandatary)

/-- Section 174. Collector’s sworn knowledge, presence and elector-status assertions. -/
def collectorSwornStatement (a : Applicability) (sworn knowsSigners signedInPresence believesTheyAreLocalElectors : Prop) : Prop :=
  a.verified ∧ (sworn ∧ knowsSigners ∧ signedInPresence ∧ believesTheyAreLocalElectors)

/-- Section 175. Form itself states penalties for the specified invalid support. -/
def nominationPenaltyNotice (a : Applicability) (warningForNonElector warningForNonDomiciliary warningForSigningForAnother : Prop) : Prop :=
  a.verified ∧ (warningForNonElector ∧ warningForNonDomiciliary ∧ warningForSigningForAnother)

/-- Section 176. Receive complete application immediately and issue receipt. -/
def receiveCompleteNomination (a : Applicability) (completed requiredDocumentsAttached receivedImmediately receiptIssued : Prop) : Prop :=
  a.verified ∧ (completed ∧ requiredDocumentsAttached → receivedImmediately ∧ receiptIssued)

/-- Section 177. Elector may inspect received nomination at official office. -/
def inspectionAtOffice (a : Applicability) (elector receivedNomination officialOffice : Prop) : Prop :=
  a.verified ∧ (elector ∧ receivedNomination ∧ officialOffice)

/-- Section 178. Sole nomination after close results in election and immediate notice. -/
def soleCandidateReturned (a : Applicability) (papers : Nat) (filingPeriodEnded returnedElected notifiedChiefOfficer : Prop) : Prop :=
  a.verified ∧ (papers = 1 ∧ filingPeriodEnded → returnedElected ∧ notifiedChiefOfficer)

/-- Section 179. Written request for unpaid candidate or prospective candidate leave after election instituted. -/
def candidateUnpaidLeave (a : Applicability) (candidate intendsCandidacy writtenRequest afterOrder : Prop) : Prop :=
  a.verified ∧ ((candidate ∨ intendsCandidacy) ∧ writtenRequest ∧ afterOrder)

/-- Section 180. Written request for official-agent unpaid leave once nomination received. -/
def agentUnpaidLeave (a : Applicability) (officialAgent writtenRequest paperAlreadyReceived : Prop) : Prop :=
  a.verified ∧ (officialAgent ∧ writtenRequest ∧ paperAlreadyReceived)

/-- Section 181. Part-time requester specifies proposed days and hours. -/
def partTimeLeaveSchedule (a : Applicability) (partTimeRequested daysSpecified hoursSpecified : Prop) : Prop :=
  a.verified ∧ (partTimeRequested → daysSpecified ∧ hoursSpecified)

/-- Section 182. No adverse employment action because of leave, and continuity of service. -/
def leaveJobProtection (a : Applicability) (adverseActionBecauseOfLeave interruptedContinuousService : Prop) : Prop :=
  a.verified ∧ (¬ adverseActionBecauseOfLeave ∧ ¬ interruptedContinuousService)

/-- Section 183. Labour commissioner route for statutory contravention outside collective agreement. -/
def labourCommissionerRoute (a : Applicability) (contravenes179Or180Or182 coveredByCollectiveAgreement : Prop) : Prop :=
  a.verified ∧ (contravenes179Or180Or182 ∧ ¬ coveredByCollectiveAgreement)

end QuebecLaw.ElectionAct1984.Provisions096To190
