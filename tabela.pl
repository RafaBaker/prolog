% Tabela contendo: nome, sexo, idade, altura e peso
info(ana, f, 23, 1.55, 56.0).
info(bia, f, 19, 1.71, 61.3).
info(ivo, m, 22, 1.80, 70.5).
info(lia, f, 17, 1.85, 57.3).
info(eva, f, 28, 1.75, 68.7).
info(ary, m, 25, 1.72, 68.9).

% ======Consultas======

% a) mulheres com mais de 20 anos
% info(X, S, I, _,_), S=f, I>20.

% b) mais de 1.70 e menos de 65kg
% info(X, _, _, A,P), A>1.70, P<65.

% c) casais em que o homem é mais alto que a mulher
% info(X, S1, _, A1,_), info(Y, S2, _, A2,_), S1=m, S2=f, A1>A2.


