import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected
import Mathlib.Data.Set.Card

def weissSpanning {n : ℕ} (G : SimpleGraph (Fin n)) : Set (SimpleGraph (Fin n)) :=
  {H | H ≤ G}

def weissConnectedSpanning {n : ℕ} (G : SimpleGraph (Fin n)) : Set (SimpleGraph (Fin n)) :=
  {H | H ≤ G ∧ H.Connected}

def weissEdges : List (Fin 7 × Fin 7) :=
  [(0,1),(1,2),(2,0),(3,4),(4,5),(5,3),(0,3),(1,4),(2,5),
     (6,0),(6,1),(6,3),(6,4)]

def weissExample : SimpleGraph (Fin 7) :=
  SimpleGraph.fromRel (fun x y => (x, y) ∈ weissEdges)

def wishpool_target_prop : Prop :=
  (weissConnectedSpanning weissExample).ncard = 4096 ∧
  (weissSpanning weissExample).ncard = 8192
