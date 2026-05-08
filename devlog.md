May 8th, 2026, 12:40pm
====================
I was afflicted with three finals in one day + crippling depression so we're starting work on this exceptionally late. I'm going to spend this first session re-familiarizing myself with prolog syntax and trying to build up a framework for the project.

I think it's going to be easiest to start with the predicate that assigns employees to work stations. I can use negation as failure to implement the workstation/shift constraints.

Honestly, this entire project seems like it's mostly going to be using findall to group things together and then negation as failure to enforce constraints.
I can use findall to get a list of employees, assign them to workstations recursively, and then use findall to get all the assignments as a list and use that to build a shift.
