-- trureturing-ref: 5f1bb01d92f79c036c93b564d2a7931573620ef4
import Target
import D5.S0.Certificates.Games.CrimRectairSquareBoundaryRefutation

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  change ¬ D5.S0.Certificates.Games.CrimRectairSquareBoundaryRefutation.claim
  exact D5.S0.Certificates.Games.CrimRectairSquareBoundaryRefutation.result
