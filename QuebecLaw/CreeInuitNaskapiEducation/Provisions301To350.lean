import QuebecLaw.CreeInuitNaskapiEducation.Provisions001To050

namespace QuebecLaw.CreeInuitNaskapiEducation.Provisions301To350

open QuebecLaw.CreeInuitNaskapiEducation.Provisions001To050 (Context)

/-- Section 258. Distance exemption where no free school transport, with age-specific three-kilometre threshold and general five-kilometre threshold. -/
def distanceAttendanceExemption (c : Context) (ageYears shortestRoadMetres : Nat) (nearestEligibleSchool noFreeTransport : Prop) : Prop :=
  c.sectionApplies "258" ∧
    (nearestEligibleSchool ∧ noFreeTransport ∧ ((ageYears < 10 ∧ 3000 < shortestRoadMetres) ∨ 5000 < shortestRoadMetres))

/-- Section 259. Written work-related application, reasoned certificate and six-week school-year ceiling. -/
def temporaryAttendanceRelease (c : Context) (writtenRequestByAuthorizedPerson qualifyingWork certificateStatesReasons : Prop) (totalWeeksThisSchoolYear : Nat) : Prop :=
  c.sectionApplies "259" ∧
    (writtenRequestByAuthorizedPerson ∧ qualifyingWork ∧ certificateStatesReasons ∧ totalWeeksThisSchoolYear ≤ 6)

/-- Section 260. Archived employment prohibition during public school hours for covered children. -/
def historicSchoolHoursEmploymentProhibition (c : Context) (publicSchoolHours beforeEndOfAgeFifteenSchoolYear releasedUnder259 : Prop) : Prop :=
  c.sectionApplies "260" ∧
    (publicSchoolHours ∧ beforeEndOfAgeFifteenSchoolYear ∧ ¬ releasedUnder259)

/-- Section 261. Parent, tutor or guardian ensures required daily attendance. -/
def ensureRequiredAttendance (c : Context) (responsibleAdult childSubject eachSchoolDayAttendanceEnsured : Prop) : Prop :=
  c.sectionApplies "261" ∧
    (responsibleAdult ∧ childSubject → eachSchoolDayAttendanceEnsured)

/-- Section 262. Board must take necessary measures to secure attendance division compliance. -/
def boardAttendanceEnforcementDuty (c : Context) (coveredMunicipality necessaryComplianceMeasures : Prop) : Prop :=
  c.sectionApplies "262" ∧
    (coveredMunicipality → necessaryComplianceMeasures)

/-- Section 272. Investigation obligation for attendance offences known or reported to board. -/
def boardInvestigatesKnownAttendanceOffence (c : Context) (knownOrReportedCase investigated : Prop) : Prop :=
  c.sectionApplies "272" ∧
    (knownOrReportedCase → investigated)

/-- Section 273. Persuasion followed by special notice to responsible adult when unsuccessful. -/
def attendanceSpecialNotice (c : Context) (childAbsentDespiteDuty persuasionAttempted persuasionFailed specialNoticeGiven : Prop) : Prop :=
  c.sectionApplies "273" ∧
    (childAbsentDespiteDuty → persuasionAttempted ∧ (persuasionFailed → specialNoticeGiven))

/-- Section 274. Archived maximum $20 per continuing day after notice for covered adult. -/
def historicAttendanceFineLimit (c : Context) (receivedSection273Notice failedDailyAttendance qualifyingResponsibleAdult : Prop) (daysOffenceContinued assessedFineDollars : Nat) : Prop :=
  c.sectionApplies "274" ∧
    (receivedSection273Notice ∧ failedDailyAttendance ∧ qualifyingResponsibleAdult ∧ 0 < daysOffenceContinued ∧ assessedFineDollars ≤ 20 * daysOffenceContinued)

/-- Section 275. Board prosecution authority under Code of Penal Procedure art. 10. -/
def boardMayInstituteAttendanceProceedings (c : Context) (offenceUnder274 penalProcedureArticle10Satisfied : Prop) : Prop :=
  c.sectionApplies "275" ∧
    (offenceUnder274 ∧ penalProcedureArticle10Satisfied)

/-- Section 276. Archived evidentiary presumption for apparent age in attendance proceedings. -/
def historicApparentAgePresumption (c : Context) (attendanceDivisionProsecution : Prop) (apparentAge presumedAge : Nat) : Prop :=
  c.sectionApplies "276" ∧
    (attendanceDivisionProsecution ∧ presumedAge = apparentAge)

/-- Section 277. No absence proceedings on holiday of child's religion or congregation. -/
def religiousHolidayAttendanceNoProsecution (c : Context) (absenceFromSchool religiousHolidayOfChildsCongregation : Prop) : Prop :=
  c.sectionApplies "277" ∧
    (absenceFromSchool ∧ religiousHolidayOfChildsCongregation)

/-- Section 278. Teacher and school principal reporting chain. -/
def reportAbsenceThroughSchool (c : Context) (pupilAbsent teacherInformedPrincipalOrPersonInCharge reportToBoard : Prop) : Prop :=
  c.sectionApplies "278" ∧
    (pupilAbsent → teacherInformedPrincipalOrPersonInCharge ∧ reportToBoard)

/-- Section 280. Board local fund allocation of qualifying fines. -/
def finePaidToBoardLocalFund (c : Context) (prosecutingSchoolBoard attorneyGeneralOrDPCPProceeded : Prop) : Prop :=
  c.sectionApplies "280" ∧
    (prosecutingSchoolBoard ∧ ¬ attorneyGeneralOrDPCPProceeded)

/-- Section 281. School public notice insertion in newspaper or newspapers distributed in board territory. -/
def publishSchoolNoticeInNewspapers (c : Context) (insertedOnceInEach newspapersDistributedInBoardTerritory : Prop) : Prop :=
  c.sectionApplies "281" ∧
    (insertedOnceInEach ∧ newspapersDistributedInBoardTerritory)

/-- Section 282. Board resolution sets language and limits bilingual insertion in one-language newspaper. -/
def publicNoticeLanguage (c : Context) (languageDirectedByBoardResolution bilingualInsertion monolingualNewspaper : Prop) : Prop :=
  c.sectionApplies "282" ∧
    (languageDirectedByBoardResolution ∧ ¬ (bilingualInsertion ∧ monolingualNewspaper))

/-- Section 283. Seven clear days for ordinary public notices. -/
def ordinaryClearNoticeDays (c : Context) (clearDays : Nat) : Prop :=
  c.sectionApplies "283" ∧
    (7 ≤ clearDays)

/-- Section 284. Time starts at the latest of the newspapers’ first insertion dates. -/
def publicNoticeTimeFromLatestFirstInsertion (c : Context) (firstInsertionDates : List Nat) (timeStart : Nat) : Prop :=
  c.sectionApplies "284" ∧
    (firstInsertionDates ≠ [] ∧ timeStart = firstInsertionDates.foldl max 0)

/-- Section 285. Ordinary public notice effect on nonresident owners and ratepayers. -/
def publicNoticeBindsNonresident (c : Context) (nonresidentOwnerOrRatepayer otherwiseProvided : Prop) : Prop :=
  c.sectionApplies "285" ∧
    (nonresidentOwnerOrRatepayer ∧ ¬ otherwiseProvided)

/-- Section 286. Written notice and default language of English or French speaker. -/
def specialNoticeWritingAndLanguage (c : Context) (written recipientSpeaksEnglishOrFrench inRecipientLanguage : Prop) : Prop :=
  c.sectionApplies "286" ∧
    (written ∧ (recipientSpeaksEnglishOrFrench → inRecipientLanguage))

/-- Section 287. Special notice in either language where recipient speaks both or neither. -/
def eitherLanguageSpecialNotice (c : Context) (recipientSpeaksNeitherOrBoth noticeInEnglishOrFrench : Prop) : Prop :=
  c.sectionApplies "287" ∧
    (recipientSpeaksNeitherOrBoth ∧ noticeInEnglishOrFrench)

/-- Section 288. Alternative lawful notification modes under the archived text. -/
def ordinarySpecialNoticeMethods (c : Context) (leftPersonally leftWithReasonablePersonAtDomicileOrWork copySentToAddress : Prop) : Prop :=
  c.sectionApplies "288" ∧
    (leftPersonally ∨ leftWithReasonablePersonAtDomicileOrWork ∨ copySentToAddress)

/-- Section 289. Local agent or registered-mail route for absent owner or ratepayer. -/
def absentOwnerNotice (c : Context) (localAgent agentNotified registeredMailToAbsentOwner : Prop) : Prop :=
  c.sectionApplies "289" ∧
    ((localAgent ∧ agentNotified) ∨ (¬ localAgent ∧ registeredMailToAbsentOwner))

/-- Section 290. No notice duty to unrepresented absent ratepayer without filed address. -/
def noticeNotRequiredForAbsentRatepayer (c : Context) (absentRatepayer noAgent noWrittenAddressFiled : Prop) : Prop :=
  c.sectionApplies "290" ∧
    (absentRatepayer ∧ noAgent ∧ noWrittenAddressFiled)

/-- Section 291. General and narrower workplace service windows and exceptions. -/
def specialNoticeTime (c : Context) (minutesAfterMidnight : Nat) (atWork workingDay notSaturdayDec26Jan2 : Prop) : Prop :=
  c.sectionApplies "291" ∧
    ((¬ atWork ∧ 420 ≤ minutesAfterMidnight ∧ minutesAfterMidnight ≤ 1140) ∨ (atWork ∧ workingDay ∧ notSaturdayDec26Jan2 ∧ 540 ≤ minutesAfterMidnight ∧ minutesAfterMidnight ≤ 960))

/-- Section 292. Affixing copy to a suitable door when closed or no reasonable person is present. -/
def affixSpecialNotice (c : Context) (requiredAtDomicileOrWork doorsClosed noReasonablePerson noticeAffixedToDoor : Prop) : Prop :=
  c.sectionApplies "292" ∧
    (requiredAtDomicileOrWork ∧ (doorsClosed ∨ noReasonablePerson) → noticeAffixedToDoor)

/-- Section 293. Fifteen-day publication duty and waiting period before covered resolution takes effect. -/
def coveredResolutionPublication (c : Context) (coveredResolution publishedUnderPublicNoticeRules : Prop) (daysAfterAdoption daysUntilEffectAfterPublication : Nat) : Prop :=
  c.sectionApplies "293" ∧
    (coveredResolution → publishedUnderPublicNoticeRules ∧ daysAfterAdoption ≤ 15 ∧ 15 ≤ daysUntilEffectAfterPublication)

/-- Section 294. Historical legal personality for municipal dissentient schools. -/
def historicDissentientBoardLegalPerson (c : Context) (commissionersOfDissentientBoard dissentientSchoolsOfMunicipality : Prop) : Prop :=
  c.sectionApplies "294" ∧
    (commissionersOfDissentientBoard ∧ dissentientSchoolsOfMunicipality)

/-- Section 295. Exclusive archived authority for dissentient inhabitant taxes. -/
def historicDissentientTaxAuthority (c : Context) (commissionersOfDissentientBoard taxesOnDissentientInhabitants : Prop) : Prop :=
  c.sectionApplies "295" ∧
    (commissionersOfDissentientBoard ∧ taxesOnDissentientInhabitants)

/-- Section 296. Joint school for adjoining municipalities unable to sustain separate schools. -/
def jointSchoolArrangement (c : Context) (adjacentMunicipalities unableToSupportSeparateSchools jointAccessibleSchool : Prop) : Prop :=
  c.sectionApplies "296" ∧
    (adjacentMunicipalities ∧ unableToSupportSeparateSchools ∧ jointAccessibleSchool)

/-- Section 297. Archived document access rights for dissentient board commissioners. -/
def historicDissentientBoardDocumentAccess (c : Context) (commissionersOfDissentientBoard relevantDocumentInBoardOrSecretaryTreasurerHands : Prop) : Prop :=
  c.sectionApplies "297" ∧
    (commissionersOfDissentientBoard ∧ relevantDocumentInBoardOrSecretaryTreasurerHands)

/-- Section 298. Archived two-month reassessment option and procedure. -/
def historicNewAssessment (c : Context) (noCollectionRoll assessmentUnsuitable withinTwoMonthsOfElectionOrAppointment compliesWith354Following : Prop) : Prop :=
  c.sectionApplies "298" ∧
    ((noCollectionRoll ∨ assessmentUnsuitable) ∧ withinTwoMonthsOfElectionOrAppointment ∧ compliesWith354Following)

/-- Section 299. Historical appointment duty for dissentient board. -/
def historicDissentientSecretaryAppointment (c : Context) (dissentientBoard secretaryTreasurerAppointed : Prop) : Prop :=
  c.sectionApplies "299" ∧
    (dissentientBoard → secretaryTreasurerAppointed)

/-- Section 300. Thirty-day appointment deadline in newly formed municipality. -/
def newMunicipalitySecretaryAppointment (c : Context) (newMunicipality secretaryTreasurerAppointed : Prop) (daysFromBoardElectionOrAppointment : Nat) : Prop :=
  c.sectionApplies "300" ∧
    (newMunicipality → secretaryTreasurerAppointed ∧ daysFromBoardElectionOrAppointment ≤ 30)

/-- Section 301. Faithful-discharge oath before acting. -/
def secretaryTreasurerOath (c : Context) (actsAsSecretaryTreasurer priorFaithfulDischargeOath : Prop) : Prop :=
  c.sectionApplies "301" ∧
    (actsAsSecretaryTreasurer → priorFaithfulDischargeOath)

/-- Section 302. Office at meeting place or site designated by resolution, subject to prohibited premises. -/
def secretaryTreasurerOfficeLocation (c : Context) (meetingPlace alternativeFixedByResolution prohibitedPremises : Prop) : Prop :=
  c.sectionApplies "302" ∧
    ((meetingPlace ∨ alternativeFixedByResolution) ∧ ¬ prohibitedPremises)

/-- Section 303. Office public days and hours fixed by board resolution. -/
def secretaryTreasurerOfficeHours (c : Context) (boardResolution setsDaysAndHoursPublicAccess : Prop) : Prop :=
  c.sectionApplies "303" ∧
    (boardResolution ∧ setsDaysAndHoursPublicAccess)

/-- Section 304. Assistant appointment and supervision with remuneration fixed by resolution. -/
def assistantSecretaryTreasurer (c : Context) (boardAppointed remunerationFixedByResolution underSecretarySupervision : Prop) : Prop :=
  c.sectionApplies "304" ∧
    (boardAppointed ∧ remunerationFixedByResolution ∧ underSecretarySupervision)

/-- Section 305. Incompatibility of secretary or assistant with board membership or board-employed teaching. -/
def secretaryTreasurerIncompatibility (c : Context) (servesAsSecretaryOrAssistant boardMember boardEmployedTeacher : Prop) : Prop :=
  c.sectionApplies "305" ∧
    (servesAsSecretaryOrAssistant → ¬ boardMember ∧ ¬ boardEmployedTeacher)

/-- Section 306. Pledge or insurance within thirty days and applicable $2,000 or $5,000 security floor. -/
def secretaryTreasurerSecurity (c : Context) (territoryWhollyMunicipalCode : Bool) (pledgeOrInsurance : Prop) (amountDollars daysAfterAppointment : Nat) : Prop :=
  c.sectionApplies "306" ∧
    (pledgeOrInsurance ∧ daysAfterAppointment ≤ 30 ∧ (if territoryWhollyMunicipalCode then 2000 else 5000) ≤ amountDollars)

/-- Section 307. Pledge deposited as money or approved bonds for required amount. -/
def secretaryTreasurerPledgeSecurity (c : Context) (moneyOrApprovedBonds boardAmountRequired depositedAtDesignatedOffice : Prop) : Prop :=
  c.sectionApplies "307" ∧
    (moneyOrApprovedBonds ∧ boardAmountRequired ∧ depositedAtDesignatedOffice)

end QuebecLaw.CreeInuitNaskapiEducation.Provisions301To350
