animal(leao, mamifero, carnivoro). 
animal(vaca, mamifero, herbivoro). 
animal(aguia, ave, carnivoro). 
animal(pardal, ave, onivoro). 
animal(sapo, anfibio, carnivoro).
animal(coelho, mamifero, herbivoro).

come_carne(X) :- animal(X, _, carnivoro).
come_carne(X) :- animal(X, _, onivoro).

mesma_classe(X,Y) :- animal(X, C1, _), animal(Y, C2, _), C1=C2, X\=Y.

% AVES QUE COMEM CARNE
% animal(X, ave, _), come_carne(X). 

% MAMÍFEROS QUE SÃO HERBÍVOROS
% animal(X, mamifero, herbivoro).

% TODOS OS PARES
% mesma_classe(X,Y).


% QUESTÃO 17

maior(X,Y,X) :- X>Y, !.
maior(X,Y,Y) :- X=<Y, !.

par(X) :- X mod 2 =:= 0.
impar(X) :- X mod 2 =:= 1.

% QUESTÃO 18
pertence(X, [X | _]).
pertence(X, [ _ | L]) :- pertence(X, L).

% diferença pro member: não retorna falso no final.

%  QUESTÃO 19
tamanho([], 0).
tamanho([_ | L], N) :- tamanho(L, N1), N is 1+N1.

% QUESTÃO 20
dobros([],[]).
% dobros([X], [R]) :- R is X*2.
dobros([X|L], [D|R]) :- D is X*2, dobros(L, R).

% QUESTÃO 21

fat(0, 1) :- !.
fat(1, 1) :- !.
fat(N, F) :- Antecessor is N-1, fat(Antecessor, F1), F is N*F1.

fat_ac(N, F) :- fat_ac(N, 1, F).
fat_ac(0, A, A).
fat_ac(N, A, F) :- N > 0, A1 is A*N, M is N-1, fat_ac(M,A1,F).

% QUESTÃO 22


:- dynamic fibm_aux/2.

fib(0, 0) :- !.
fib(1, 1) :- !.
fib(N, F) :- 
    Antecessor is N-1, 
    Antecessor2 is Antecessor-1,
    fib(Antecessor, F1),
    fib(Antecessor2, F2),
    F is F1+F2.

fibm(N, F) :- fibm_aux(N, F), !.
fibm(N, F) :- N < 2, !, F=N.
fibm(N, F) :-
    A is N-1,
    B is N-2, 
    fibm(A, FA), fibm(B, FB),
    F is FA+FB,
    assertz(fibm_aux(N, F)).


% QUESTÃO 23

remove(X, [X | L], L).
remove(X, [H | L], [H|R]) :- remove(X, L, R).