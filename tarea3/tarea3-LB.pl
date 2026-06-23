BASE DE CONOCIMIENTO (30 estudiantes)

estudiante(ana, prolog, 6.5).
estudiante(luis, prolog, 3.5).
estudiante(maria, java, 5.8).
estudiante(carlos, java, 4.2).
estudiante(pedro, python, 6.0).
estudiante(sofia, python, 3.9).
estudiante(diego, algoritmos, 5.0).
estudiante(valentina, algoritmos, 6.8).
estudiante(juan, bases_datos, 3.2).
estudiante(camila, bases_datos, 5.5).
estudiante(martin, prolog, 4.7).
estudiante(fernanda, java, 6.9).
estudiante(ignacio, python, 2.8).
estudiante(paula, algoritmos, 5.9).
estudiante(andres, bases_datos, 4.0).
estudiante(laura, prolog, 7.0).
estudiante(sebastian, java, 3.7).
estudiante(daniela, python, 5.2).
estudiante(rodrigo, algoritmos, 6.1).
estudiante(nicolas, bases_datos, 4.8).
estudiante(javiera, prolog, 3.0).
estudiante(matias, java, 5.6).
estudiante(soledad, python, 6.4).
estudiante(felipe, algoritmos, 3.6).
estudiante(karla, bases_datos, 5.0).
estudiante(claudio, prolog, 4.5).
estudiante(antonella, java, 6.7).
estudiante(tomas, python, 2.5).
estudiante(emilia, algoritmos, 5.3).
estudiante(gabriel, bases_datos, 4.1).

 REGLAS DE ESTADO Y PERTENENCIA
pertenece(Nombre, Curso) :-
    estudiante(Nombre, Curso, _).

aprobado(Nombre) :-
    estudiante(Nombre, _, Nota),
    Nota >= 4.0.

reprobado(Nombre) :-
    estudiante(Nombre, _, Nota),
    Nota < 4.0.

CONSULTA DE ESTUDIANTE

mostrar_estado_estudiante :-
    write('Ingrese nombre del estudiante: '),
    read(Nombre),
    ( estudiante(Nombre, Curso, Nota) ->
        write('Curso: '), write(Curso), nl,
        write('Nota: '), write(Nota), nl,
        estado(Nota)
    ;
        write('Estudiante no encontrado en el sistema.'), nl
    ).

estado(Nota) :-
    Nota >= 4.0,
    write('Estado: Aprobado'), nl.

estado(Nota) :-
    Nota < 4.0,
    write('Estado: Reprobado'), nl.

CALCULADORA BÁSICA Y ACADÉMICA
calculadora :-
    write('Ingrese primer numero: '), read(A),
    write('Ingrese segundo numero: '), read(B),
    write('Operacion (+,-,*,/): '), read(Op),
    ( calcular(Op,A,B,R) ->
        write('Resultado: '), write(R), nl
    ;
        true % Si la division falla, el error ya se muestra en la regla
    ).

calcular(+,A,B,R) :- R is A+B.
calcular(-,A,B,R) :- R is A-B.
calcular(*,A,B,R) :- R is A*B.

 Proteccion contra division por cero
calcular(/,A,B,R) :-
    B =\= 0,
    R is A/B.
calcular(/,_,0,_) :-
    write('Error: No se puede dividir por cero.'), nl,
    fail.

 Calculadora para nota final de asignatura
calculadora_academica :-
    write('Ingrese nota de presentacion al examen: '), read(P),
    write('Ingrese nota de examen: '), read(E),
    Final is (P * 0.70) + (E * 0.30),
    write('La nota final ponderada es: '), write(Final), nl.
 MENU INTERACTIVO
menu :-
    repeat,
    nl,
    write('--- CENTRO DE APOYO ACADEMICO ---'), nl,
    write('1. Consultar estado de estudiante'), nl,
    write('2. Calculadora basica'), nl,
    write('3. Calculadora de nota final'), nl,
    write('4. Verificar si estudiante aprobo'), nl,
    write('5. Verificar si estudiante reprobo'), nl,
    write('6. Salir'), nl,
    write('Seleccione una opcion: '),
    read(Opcion),
    opcion(Opcion),
    Opcion = 6.

opcion(1) :- mostrar_estado_estudiante.

opcion(2) :- calculadora.

opcion(3) :- calculadora_academica.

opcion(4) :-
    write('Nombre del estudiante: '), read(Nombre),
    ( aprobado(Nombre) -> 
        write('El estudiante esta Aprobado.'), nl 
    ;   
        write('El estudiante NO esta aprobado o no existe.'), nl 
    ).

opcion(5) :-
    write('Nombre del estudiante: '), read(Nombre),
    ( reprobado(Nombre) -> 
        write('El estudiante esta Reprobado.'), nl 
    ;   
        write('El estudiante NO esta reprobado o no existe.'), nl 
    ).

opcion(6) :- write('Saliendo del sistema...'), nl.

opcion(_) :- write('Opcion invalida, intente de nuevo.'), nl.