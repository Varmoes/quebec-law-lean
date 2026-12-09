import QuebecLaw.CourtsOfJustice.SuperiorCourtSittingsAndOfficers

namespace QuebecLaw.CourtsOfJustice.SuperiorCourtSittingsAndOfficers

example : alternateVenueByOrder True True True True := by simp [alternateVenueByOrder]

example : ¬ alternateVenueByOrder True True True False := by simp [alternateVenueByOrder]

example : ¬ termDay True True := by simp [termDay]

example : ordinarySittingVenue False True := by simp [ordinarySittingVenue]

example : ¬ islandsDeputySheriffAppointment True False := by simp [islandsDeputySheriffAppointment]

example : ¬ islandsDeputySheriffCriminalPower True False True True := by
  simp [islandsDeputySheriffCriminalPower]

end QuebecLaw.CourtsOfJustice.SuperiorCourtSittingsAndOfficers
