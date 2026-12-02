% QUESTÃO 10
ultimo([X | []], U) :- U=X, !.
ultimo([_ | L], U) :-
    ultimo(L, U).

% QUESTÃO 11
max([X | []], M) :- M=X.
max([H | L], M) :- max(L, M1), (H>M1 -> M=H ; M=M1). 
% compara o maximo da cauda com o head. se o head é maior, então ele é o máximo

% QUESTÃO 12
anexa([], L2, L2).
anexa([X | L1], L2, [X| NL]) :- anexa(L1, L2, NL).