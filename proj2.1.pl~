shift(morning).
shift(evening).
shift(night).

plan(plan(Morning, Evening, Night)) :-
	findall(E, employee(E), Employees),
	assign_all(Employees, [], Assignments),
	build_schedule(morning, Assignments, Morning),
	build_schedule(evening, Assignments, Evening),
	build_schedule(night, Assignments, Night).

assign_all([], Acc, Acc).

assign_all([E|Rest], Acc, Final) :-
	shift(Shift),
	workstation(WS, _, Max),
	
	\+ workstation_idle(WS, Shift),
	\+ avoid_shift(E, Shift),
	\+ avoid_workstation(E, WS),
	
	safe_add(assign(E, Shift, WS), Acc, WS, Shift, Max, NewAcc),

	assign_all(Rest, NewAcc, Final).

safe_add(Assign, Acc, WS, Shift, Max, [Assign|Acc]) :- 
	count_workers(Shift, WS, Acc, Count),
	Count < Max.

count_workers(Shift, WS, Assignments, Count) :-
	findall(
		E,
		member(assign(E, Shift, WS), Assignments),
		L
	),
	length(L, Count).

build_schedule(Shift, Assignments, Schedule) :-
	findall(
		workstation(WS, Employees),
		valid_ws(Shift, WS, Assignments, Employees),
		Schedule
	).

valid_ws(Shift, WS, Assignments, Employees) :-
	workstation(WS, Min, Max),
	\+ workstation_idle(WS, Shift),
	findall(
		E,
		member(assign(E, Shift, WS), Assignments),
		Employees
	),

	Employees \= [],
	length(Employees, Count),
	Count >= Min,
	Count =< Max.
