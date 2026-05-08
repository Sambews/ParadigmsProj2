shift(morning).
shift(evening).
shift(night).

available(WS, Shift) :-
	workstation(WS, _, _),
	\+ workstation_idle(WS, Shift).

shift_min_capacity(Shift, MinCapacity) :-
	findall(
		Min,
		(available(Shift, WS), workstation(WS, Min, _)),
		Mins
	),
	sum_list(Mins, MinCapacity).

shift_max_capacity(Shift, MaxCapacity) :-
	findall(
		Max,
		(available(Shift, WS), workstation(WS, _, Max)),
		Maxs
	),
	sum_list(Maxs, MaxCapacity).

assign_shifts([], []).

assign_shifts([E|Rest], [shiftAssign(E, Shift)|Assignments]) :-
	shift(Shift),
	\+ avoid_shift(E, Shift),
	assign_shifts(Rest, Assignments).

validate_shift_load(Assignments) :-
	findall(E, member(shiftAssign(E, morning), Assignments), M),
	findall(E, member(shiftAssign(E, evening), Assignments), Evn),
	findall(E, member(shiftAssign(E, night), Assignments), N),

	length(M, MCount),
	length(Evn, EvnCount),
	length(N, NCount),
	shift_min_capacity(morning, MMin),
	shift_max_capacity(morning, MMax),
	shift_min_capacity(evening, EvnMin),
	shift_max_capacity(evening, EvnMax),
	shift_min_capacity(night, NMin),
	shift_max_capacity(night, NMax),
	MCount >= MMin,
	MCount =< MMax,
	EvnCount >= EvnMin,
	EvnCount =< EvnMax,
	NCount >= NMin,
	NCount =< NMax.

assign_workstations([], []).

assign_workstations([shiftAssign(E, Shift)|Rest], [assign(E, Shift, WS)|Remaining]) :-
	workstation(WS, _, _),
	\+ workstation_idle(WS, Shift),
	\+ avoid_workstation(E, WS),
	assign_workstations(Rest, Remaining).

validate_workstations(Assignments) :-
	forall(
		workstation(WS, Min, Max),
		forall(
			shift(Shift),
			(findall(
				E,
				member(assign(E, Shift, WS), Assignments),
				L
			),
			length(L, Count),
			Count >= Min,
			Count =< Max
		)
	)
).

build_schedule(Shift, Assignments, Schedule) :-
	findall(
		workstation(WS, Employees),
		findall(
			E,
			member(assign(E, Shift, WS), Assignments),
			Employees
		),
		Schedule
	).
		
		

plan(plan(Morning, Evening, Night)) :-
	findall(E, employee(E), Employees),
	assign_shifts(Employees, ShiftAssignments),
	validate_shift_load(ShiftAssignments),

	assign_workstations(ShiftAssignments, WSAssignments),
	validate_workstations(WSAssignments),

	build_schedule(morning, WSAssignments, Morning),
	build_schedule(evening, WSAssignments, Evening),
	build_schedule(night, WSAssignments, Night).



