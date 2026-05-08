shift(morning).
shift(evening).
shift(night).
	
assign_all([], []).

assign_all([E|Rest], [assign(E, Shift, WS)|Assignments]) :-
	shift(Shift),
	workstation(WS, _, Max),

	\+ workstation_idle(WS, Shift),
	\+ avoid_workstation(E, WS),
	\+ avoid_shift(E, Shift),

	assign_all(Rest, Assignments),
	count_workers(Shift, WS,
		[assign(E, Shift, WS)|Assignments],
		Count),
	Count =< Max.

build_shift_schedule(Shift, Assignments, Schedule) :-
	findall(
		workstation(WS, Employees),
		valid_workstation_schedule(Shift, WS, Assignments, Employees),
		Schedule
	),
	Schedule \= [].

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
	build_shift_schedule(night, Assignments, Night),
	all_employees_scheduled(Employees, [Morning, Evening, Night]).

all_employees_scheduled(ExpectedEmployees, Shifts) :-
	findall(
		E,
		(
			member(ShiftSchedule, Shifts),
			member(workstation(_,Employees), ShiftSchedule),
			member(E,Employees)
		),
		ScheduledEmployees
	),
	sort(ExpectedEmployees, SortedExpected),
	sort(ScheduledEmployees, SortedScheduled),

	SortedExpected = SortedScheduled.

count_workers(Shift, WS, Assignments, Count) :-
	findall(
		E,
		member(assign(E, Shift, WS), Assignments),
		Employees
	),
	length(Employees, Count).
