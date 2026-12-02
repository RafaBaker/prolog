:- dynamic lampada/1.

lampada(acessa).

liga :- lampada(acessa), !.
liga :- retract(lampada(_)), asserta(lampada(acessa)).

desliga :- lampada(apagada), !.
desliga :- retract(lampada(_)), asserta(lampada(apagada)).