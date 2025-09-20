:- ['enfermedades.pl'].
:- ['pacientes.pl'].
:- ['reglas.pl'].

menu :-
    writeln('---Bienvenido al sistema de diagnóstico médico---'),
    writeln('Seleccione una opción:'),
    writeln('1. Mostrar posible diagnóstico de un paciente'),
    wtrieln('2. Buscar pacientes con una enfermedad específica'),
    wtrieln('3. Mostrar todos los pacientes y sus síntomas'),
    writeln('4. Salir'),
    read(Opcion),
    ejecutar(Opcion).

ejecutar(1) :-
    writeln('Ingrese el nombre del paciente:'),
    read(Paciente),
    diagnostico_posible(Paciente, Diagnostico),
    writeln('Posible diagnóstico:'),
    writeln(Diagnostico).

ejecutar(2) :-
    writeln('Ingrese la enfermedad a buscar:'),
    read(Enfermedad),
    pacientes_con_enfermedad(Enfermedad, Pacientes),
    writeln('Pacientes con la enfermedad '), writeln(Enfermedad),
    writeln(Pacientes).

ejecutar(3) :-
    writeln('A continuación todos los pacientes y sus síntomas:'),
    findall((P, S), paciente(P, S), Pacientes),
    mostrar_pacientes(Pacientes).

ejecutar(4) :-
    writeln('Saliendo del sistema. ¡Hasta luego!').


