import QuebecLaw.QuebecRightsAndPrerogatives.Preamble

namespace QuebecLaw.QuebecRightsAndPrerogatives.Preamble

example : archivedRecitals.length = 15 := rfl

example : preambleRecites .indigenousNationsAndAutonomy True :=
  ⟨True.intro, by decide⟩

example : preambleRecites .secessionReferenceAdvisoryOpinion True :=
  ⟨True.intro, by decide⟩

example : ¬ preambleRecites .pastReferendums False :=
  fun h => h.1

end QuebecLaw.QuebecRightsAndPrerogatives.Preamble
