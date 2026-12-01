% país(Nome, Área, População)
país(brasil, 9, 130).
país(china, 12, 1800).
país(eua, 9, 230).
país(índia, 3, 450).

densidade(X, D) :- país(X,A,P), D is P/A.

populoso(P1, P2) :- densidade(P1,X), densidade(P2,Y), X>Y.
