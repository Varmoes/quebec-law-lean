namespace QuebecLaw.MunicipalTransitAuthorities.Schedules

/-- Under R-3, s. 9, revised S-30.1 repeals chapter C-70 as in force
    April 1, 2000 when revised S-30.1 comes into force. -/
def predecessorChapterRepealed
    (matchesApril2000PredecessorVersion revisedChapterCommenced : Prop) : Prop :=
  matchesApril2000PredecessorVersion ∧ revisedChapterCommenced

end QuebecLaw.MunicipalTransitAuthorities.Schedules
