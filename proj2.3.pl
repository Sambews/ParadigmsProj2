shifts([morning, evening, night]).

plan(plan(Morning, Evening, Night)) :- 
	findall(E, employee(E), Employees),
	shifts(Shifts),

	build_all_options(Employees, Shifts, Options),
	assign_employees(Employees, Options, [], Assignments),
	build_plan(Assignments, Morning, Evening, Night).

build_all_options([], _, []).

build_all_options([E|Es], Shifts, [E-Choices|Rest]) :-
	findall(
		S-WS,
		(
			member(S, Shifts),
			\+ avoid_shift(E, S),
			workstation(WS, _, _),
			\+ avoid_workstation(E, WS),
			\+ workstation_idle(WS, S)
		),
		Choices
	),
	Choices \= [],
	build_all_options(Es, Shifts, Rest).

assign_employees([], _, Assignments, Assignments).

assign_employees([E|Es], Options, Acc, Assignments) :-
	select(E-Choices, Options, RemainingOptions),

	choose_valid_choice(E, Choices, Options, Choice),

	Choice = S-WS,

	assign_employees(Es, RemainingOptions, [assign(E, S, WS)|Acc], Assignments).


choose_valid_choice(E, Choices, Options, S-WS) :-
	member(S-WS, Choices),
	workstation(WS, Min, Max),
	possible_capacity_ok(WS, S, Options).


possible_capacity_ok(WS, _, Options) :-
	workstation(WS, Min, Max),

	findall(
		E,
		(
			member(E-Choices, Options),
			member(_-WS, Choices)
		),
		Candidates
	),
	length(Candidates, L),
	L >= Min,
	L =< Max.

build_plan(Assignments, Morning, Evening, Night) :-
	build_shift(morning, Assignments, Morning),
	build_shift(evening, Assignments, Evening),
	build_shift(night, Assignments, Night).

build_shift(Shift, Assignments, ShiftPlan) :-
	findall(
		WS,
		member(assign(_, Shift, WS), Assignments),
		WS0
	),
	sort(WS0, WSs),
	build_shift_ws(WSs, Shift, Assignments, ShiftPlan).

build_shift_ws([], _, _, []).

build_shift_ws([WS|WSs], Shift, Assignments, [workstation(WS, Employees)|Rest]) :-
	findall(
		E,
		member(assign(E, Shift, WS), Assignments),
		Employees
	),
	Employees \= [],

	workstation(WS, Min, Max),
	length(Employees, L),
	L >= Min,
	L =< Max,

	build_shift_ws(WSs, Shift, Assignments, Rest).

