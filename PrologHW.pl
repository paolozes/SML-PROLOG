/* 1. Socrates syllogism*/
man(socrates).
mortal(X) :- man(X).
% ?- mortal(socrates).
% ?- mortal(plato).
% ?- mortal(X).

/* 2. Propositional logic program*/
e.
f.
b.
c :- a, b.
a :- e, f.
% ?- c.
% ?- a.
% ?- e, f.

/* 3. Grandparent relation (royal family)*/
parent(edward7, george5).
parent(victoria, edward7).
parent(alexandra, george5).
parent(george6, elizabeth2).
parent(george5, george6).
grandparent(X,Y) :- parent(X,Z), parent(Z,Y).
% ?- grandparent(victoria, george5).
% ?- grandparent(victoria, X).
% ?- grandparent(X, elizabeth2).

/* 4. Likes*/
likes(john,mary).
likes(mary,sue).
likes(mary,tom).
% ?- likes(mary,X).
% ?- likes(john,mary).
% ?- likes(X,mary).

/* 5. Explicit definition 1: f(x) = if x=0 then 1 else 5*/
f(0,1).
f(X,5) :- X>0.
% ?- f(0,X).
% ?- f(3,X).
% ?- f(0,5).

/* 6. Explicit definition 2: g(x) = 2*x*/
g(X,Y) :- Y is 2*X.
% ?- g(4,Y).
% ?- g(0,Y).
% ?- g(-3,Y).

/* 7. Who talks with who*/
speaks(allen,russian).
speaks(bob,english).
speaks(mary,russian).
speaks(mary,english).
talkswith(Person1,Person2) :- speaks(Person1,L),
    speaks(Person2,L), Person1 \= Person2.
% ?- talkswith(bob,allen).
% ?- talkswith(Who,allen).
% ?- talkswith(mary,X).

/* 8. Factorial*/
factorial(0,1).
factorial(N,Result) :- N>0, M is N-1,
    factorial(M,SubResult), Result is N*SubResult.
% ?- factorial(4,X).
% ?- factorial(0,X).
% ?- factorial(6,X).

/* 9. Fibonacci*/
fib(0,1).
fib(1,1).
fib(N,R) :- N>1, N1 is N-1, N2 is N-2, fib(N1,R1),
    fib(N2,R2), R is R1+R2.
% ?- fib(0,R).
% ?- fib(5,R).
% ?- fib(10,R).

/* 10. Member of a list*/
member1(X,[X|_]).
member1(X,[_|Y]) :- member1(X,Y).
% ?- member1(b,[a,b,c]).
% ?- member1(d,[a,b,c]).
% ?- member1(X,[1,2,3]).

/* 11. Append two lists*/
append1([],X,X).
append1([H|T],Y,[H|Z]) :- append1(T,Y,Z).
% ?- append1([english,russian],[spanish],L).
% ?- append1([],[a],L).
% ?- append1(X,Y,[1,2]).

/* 12. Cut: f(x) = if x=0 then 1 else 5*/
f2(0,1) :- !.
f2(_,5).
% ?- f2(0,X).
% ?- f2(7,X).
% ?- f2(1,X).

/* 13. Bubble sort*/
bsort(L,S) :- append(U,[A,B|V],L), B<A, !,
    append(U,[B,A|V],M), bsort(M,S).
bsort(L,L).
% ?- bsort([5,2,3,1],Ans).
% ?- bsort([3,1,2],S).
% ?- bsort([],S).

/* 14. Comparison operators (exercise 10)*/
% ?- 12 is 2*6.       true:  is evaluates the right side, then compares
% ?- 14 = 2*7.        false: = unifies terms, never evaluates
% ?- 14 == 2*7.       false: == checks the terms are identical, no evaluation
% ?- 14 =:= 2*7.      true:  =:= evaluates both sides, compares numbers
% ?- 2+3 =:= 3+2.     true:  both sides evaluate to 5
% ?- 2+3 == 3+2.      false: different terms, even with the same value
% ?- 12 \= 12.        false: \= means "cannot unify", and 12 unifies with 12
% ?- 14 =\= 2*6.      true:  =\= evaluates both sides, 14 is not 12
% ?- 7-2 =\= 9-2.     true:  5 is not 7
% ?- 14 \== 2*7.      true:  \== means "not identical terms"

/* 15. Perimeter of a rectangle*/
perimeterrectangle(L,W,P) :- P is 2*(L+W).
% ?- perimeterrectangle(3,4,P).
% ?- perimeterrectangle(5,5,P).
% ?- perimeterrectangle(2.5,1,P).

/* 16. Area of a rectangle*/
arearectangle(L,W,A) :- A is L*W.
% ?- arearectangle(3,4,A).
% ?- arearectangle(5,5,A).
% ?- arearectangle(2.5,2,A).

/* 17. Perimeter of a circle*/
perimetercircle(R,P) :- P is 2*pi*R.
% ?- perimetercircle(1,P).
% ?- perimetercircle(5,P).
% ?- perimetercircle(0,P).

/* 18. Area of a disk*/
areadisk(R,A) :- A is pi*R^2.
% ?- areadisk(1,A).
% ?- areadisk(2,A).
% ?- areadisk(10,A).

/* 19. Math operations (ln is written log in Prolog)*/
mathops(X,Sqrt,Sin,Cos,Tan,Ln,Exp) :-
    Sqrt is sqrt(X), Sin is sin(X), Cos is cos(X),
    Tan is tan(X), Ln is log(X), Exp is exp(X).
% ?- mathops(1,Sqrt,Sin,Cos,Tan,Ln,Exp).
% ?- mathops(4,Sqrt,Sin,Cos,Tan,Ln,Exp).
% ?- mathops(pi,Sqrt,Sin,Cos,Tan,Ln,Exp).

/* 20. Radians to degrees*/
degrees(Rad,Deg) :- Deg is Rad*180/pi.
% ?- degrees(pi,D).
% ?- degrees(pi/2,D).
% ?- degrees(1,D).

/* 21. Celsius to Fahrenheit*/
degreesToFahrenheit(C,F) :- F is C*9/5+32.
% ?- degreesToFahrenheit(0,F).
% ?- degreesToFahrenheit(100,F).
% ?- degreesToFahrenheit(-40,F).

/* 22. Brother*/
father(john,paul).
father(jim,andrew).
father(john,bill).
father(adam,john).
father(adam,jim).
brother(X,Y) :- father(F,X), father(F,Y), X \= Y.
% ?- brother(paul,bill).
% ?- brother(paul,andrew).
% ?- brother(john,X).

/* 23. Cousin*/
cousin(X,Y) :- father(FX,X), father(FY,Y), brother(FX,FY).
% ?- cousin(paul,andrew).
% ?- cousin(paul,bill).
% ?- cousin(andrew,X).

/* 24. Grandson*/
grandson(X,Y) :- father(F,X), father(Y,F).
% ?- grandson(paul,adam).
% ?- grandson(paul,john).
% ?- grandson(X,adam).

/* 25. Descendent*/
descendent(X,Y) :- father(Y,X).
descendent(X,Y) :- father(Z,X), descendent(Z,Y).
% ?- descendent(paul,john).
% ?- descendent(paul,adam).
% ?- descendent(X,adam).

/* 26. f(x) = 1 if x = 1, 5 otherwise*/
f3(1,1).
f3(X,5) :- X =\= 1.
% ?- f3(1,Y).
% ?- f3(7,Y).
% ?- f3(0,Y).

/* 27. Sum of the first N integers without recursion*/
sumN(N,S) :- S is N*(N+1)//2.
% ?- sumN(10,S).
% ?- sumN(0,S).
% ?- sumN(100,S).

/* 28. Sum of the first N integers with recursion*/
sumNrec(0,0).
sumNrec(N,S) :- N>0, M is N-1, sumNrec(M,S1), S is S1+N.
% ?- sumNrec(10,S).
% ?- sumNrec(0,S).
% ?- sumNrec(100,S).

/* 29. Double all elements of a list*/
doubleAll([],[]).
doubleAll([H|T],[H2|T2]) :- H2 is 2*H, doubleAll(T,T2).
% ?- doubleAll([1,2,3],L).
% ?- doubleAll([],L).
% ?- doubleAll([-1,5],L).

/* 30. Length of a list*/
length1([],0).
length1([_|T],N) :- length1(T,M), N is M+1.
% ?- length1([a,b,c],N).
% ?- length1([],N).
% ?- length1([[1,2],[3]],N).

/* 31. Reverse a list*/
reverse1([],[]).
reverse1([H|T],R) :- reverse1(T,RT), append1(RT,[H],R).
% ?- reverse1([1,2,3],R).
% ?- reverse1([],R).
% ?- reverse1([a],R).

/* 32. Sort a list and remove duplicates*/
sort1([],[]).
sort1([H|T],S) :- sort1(T,ST), insert1(H,ST,S).
insert1(X,[],[X]).
insert1(X,[X|T],[X|T]) :- !.
insert1(X,[Y|T],[X,Y|T]) :- X @< Y, !.
insert1(X,[Y|T],[Y|R]) :- insert1(X,T,R).
% ?- sort1([5,2,3,1],S).
% ?- sort1([3,1,3,2,1],S).
% ?- sort1([b,a,c],S).
