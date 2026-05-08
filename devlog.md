May 8th, 2026, 12:40pm
====================
I was afflicted with three finals in one day + crippling depression so we're starting work on this exceptionally late. I'm going to spend this first session re-familiarizing myself with prolog syntax and trying to build up a framework for the project.

I think it's going to be easiest to start with the predicate that assigns employees to work stations. I can use negation as failure to implement the workstation/shift constraints.

Honestly, this entire project seems like it's mostly going to be using findall to group things together and then negation as failure to enforce constraints.
I can use findall to get a list of employees, assign them to workstations recursively, and then use findall to get all the assignments as a list and use that to build a shift.

It does look like I'm going to need a lot more helper functions than originally anticipated. I didn't super understand the intricacies of findall, and so
the way my code is set up I need a helper predicate to make sure all employees show up at least once.

Something about the way I've implemented this is causing it to run forever. I think findall is just brute forcing things, and I'm not adding restrictions
until the very end, so I need to figure out a way to prune earlier so it doesn't have to check as much.

Ok it looks like this approach just won't work because of run time, so instead of just generating all the assignments and then validating different combinations until I find something that works, I need to validate as I'm building the schedules directly. 
