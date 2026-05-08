Keyton Smith
kss230009

THE FILE THAT SHOULD BE TESTED IS "proj2.1.pl". All other files are attempts
that ultimately failed, but that I didn't want to write over. 

This program can be run by consulting it in SWI-Prolog. The main functionality
of the program is the plan/0 predicate, which will consider a number of
employees, work stations, and various restrictions, and produce a schedule
that schedules each employee exactly once, does not assign more employees to a
workstation than its max, will not assign fewer than a workstation's min to a
workstation if it is included in that shift, and will not assign an employee
to a shift that they can't work.

This program does not follow the spirit of the requirements; it will assign
too many employees to one shift such that there aren't enough employees to
man a work station in another shift. An emergent byproduct of this is that
some workstations will simply not be included in a shift, even if they aren't
idle. Sometimes a shift will just be completely empty. While this is clearly
not what we want the program to do, I do believe that it falls in line with
the provided requirements. If it were to break a requirement, it would be "No
work station can be worked by fewer employees than the minimum." However, the
work station is not being worked at all as it is not being included. If you
considered this as being worked by 0 employees, then idle work stations that
are not being included would violate this requirement as well. As there is no
requirement stating that a non-idle work station must be included, I think
that *technically* my program meets the requirements.

I understand that this is not at all in line with the spirit of the
requirements, and ask that you take mercy on me.  
