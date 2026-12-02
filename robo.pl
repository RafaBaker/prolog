:- dynamic pos/2.
:- dynamic pegou/1.

pos(robo, garagem).
pos(tv, sala).

ande(D) :- pos(robo, D), !.
ande(D) :- 
    retract(pos(robo, Antigo)), 
    asserta(pos(robo, D)),
    format('anda de ~w até ~w\n', [Antigo, D]).

pegue(Obj) :- pegou(Obj), format('o robo já pegou ~w\n', Obj), !.

pegue(Obj) :- 
    pos(robo, PosRobo), 
    pos(Obj, PosObj), 
    PosRobo=PosObj, 
    format('pega ~w\n', Obj),
    asserta(pegou(Obj)),
    retract(pos(Obj, _)),
    asserta(pos(Obj, mao)),
    !.

pegue(Obj) :-
    pos(Obj, Pos),
    ande(Pos),
    pegue(Obj).

solte(Obj) :-
    pegou(Obj),
    retract(pegou(Obj)),
    pos(robo, Pos),
    retract(pos(Obj, mao)),
    asserta(pos(Obj, Pos)),
    format('solta ~w\n', Obj),
    !.