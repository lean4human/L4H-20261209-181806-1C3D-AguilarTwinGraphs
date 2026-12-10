-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Combinatorics.SpectralGraph.AguilarTwinGraph

theorem wishpool_solution : wishpool_target_prop := by
  classical
  intro n hn
  obtain ⟨G, hGraph, hMax⟩ := D5.S3.Combinatorics.SpectralGraph.Aguilar.aguilar_twin_graph_exists n hn
  change G.Connected ∧ (G.lapMatrix ℝ).charpoly.Splits ∧
    (G.lapMatrix ℝ).charpoly.roots.Nodup ∧
    AguilarTwinGraph.TwinPairFamily G ((n - 1) / 2) at hGraph
  obtain ⟨_, hSplits, hNodup, hPairs⟩ := hGraph
  exact ⟨G, hSplits, hNodup, hPairs, hMax⟩
