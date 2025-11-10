from operator import itemgetter

def job_sequencing(jobs):
    jobs.sort(key=itemgetter(2), reverse=True)

    max_deadline = max(job[1] for job in jobs)
    time_slots = [-1] * max_deadline
    total_profit = 0
    scheduled_jobs = []

    for job in jobs:
        slot = job[1] - 1  
        while slot >= 0:
            if time_slots[slot] == -1:
                time_slots[slot] = job[0]
                scheduled_jobs.append(job[0])
                total_profit += job[2]
                break
            slot -= 1

    print("Scheduled Jobs:", scheduled_jobs)
    print("Total Profit:", total_profit)


jobs = [
    ('J1', 2, 20),
    ('J2', 1, 10),
    ('J3', 2, 40),
    ('J4', 1, 30)
]

job_sequencing(jobs)
