shift(morning).
shift(evening).
shift(night).
	
assign_all([], []).

assign_all([E|Rest], [assign(E, Shift, WS)|Assignments]) :-
	shift(Shift),
	workstation(WS, _, _),

	\+ workstation_idle(WS, Shift),
	\+ avoid_workstation(E, WS),
	\+ avoid_shift(E, Shift),

	assign_all(Rest, Assignments).

build_shift_schedule(Shift, Assignments, Schedule) :-
	findall(
		workstation(WS, Employees),
		valid_workstation_schedule(Shift, WS, Assignments, Employees),
		Schedule
	).

valid_workstation_schedule(Shift, WS, Assignments, Employees) :-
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

plan(plan(Morning, Evening, Night)) :-
	findall(E, employee(E), Employees),
	assign_all(Employees, Assignments),
	build_shift_schedule(morning, Assignments, Morning),
	build_shift_schedule(evening, Assignments, Evening),
	build_shift_schedule(night, Assignments, Night).
