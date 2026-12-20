---- MODULE Contract ----
\* sync: 40c78cf6a3f6d17903dd496b1c414f15d1c4242f
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@40c78cf
\* anchor accepted: verification/model.k:5@40c78cf
\* anchor post: verification/model.k:5@40c78cf
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {6,7,8,11,12,16}
Observed == {6,7,8,11,12,16}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@40c78cf
Evaluate == /\ sample = 0
            /\ \E i \in 1..Cases :
                /\ sample' = i
                /\ accepted' = (i \in Observed)
                /\ post' = (i \in PostOK)
\* anchor Done: model-only — terminal observation
Done == /\ sample > 0
        /\ UNCHANGED vars
Next == Evaluate \/ Done
ContractHolds == (sample = 0) \/ ((accepted = (sample \in Expected)) /\ post)
====
